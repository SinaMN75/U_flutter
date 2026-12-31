import "dart:developer" as developer;

import "package:u/utilities.dart";

/// How UHttpClient encodes a Map body: json or formData (x-www-form-urlencoded).
enum URequestBodyType { json, formData }

/// Why no response came: noNetwork (Wi-Fi, mobile data and cable are all off), timeout, hostNotFound, connectionFailed, secureConnectionFailed, unexpected.
enum UHttpExceptionType { noNetwork, timeout, hostNotFound, connectionFailed, secureConnectionFailed, unexpected }

/// Result of UHttpClient.send: exactly one of response (body), error (body) or exception (message) is set.
class UHttpClientResponse {
  /// Response body on 2xx.
  final String? response;

  /// Response body on non-2xx.
  final String? error;

  /// Message when no response came (offline, timeout, crash).
  final String? exception;

  /// Why no response came, set together with [exception].
  final UHttpExceptionType? exceptionType;

  /// True when [response] is the last saved copy, served because the network failed ([UHttpClient.send]'s `cacheFallback`).
  final bool fromCache;

  /// Result of a request.
  UHttpClientResponse({this.response, this.error, this.exception, this.exceptionType, this.fromCache = false});

  /// True on 2xx.
  bool get isSuccessful => response != null;

  /// True when the server answered with an error status.
  bool get isError => error != null;

  /// True when no response came.
  bool get isException => exception != null;
}

/// HTTP with retries, offline/cache, upload/download progress, and automatic token refresh on expired tokens. `UHttpClient.send(method: "GET", endpoint: "$base/users", onSuccess: …, onError: …, onException: …)`
abstract class UHttpClient {
  static final Client _client = Client();

  /// Runs once when the session can no longer be refreshed, e.g. go to login. `UHttpClient.onAuthFailed = () async => UNavigator.offAll(LoginPage())`
  static Future<void> Function()? onAuthFailed;

  /// Sends a request: retries network failures 3×, refreshes an expired token once, [offline]/[cacheDuration] cache the body, [cacheFallback] answers from the last saved body when the network fails, [onProgress] reports 0-100.
  static Future<UHttpClientResponse> send({
    required String method,
    required String endpoint,
    required Function(Response) onSuccess,
    required Function(Response) onError,
    required Function(String) onException,
    Map<String, String>? headers,
    Map<String, dynamic>? queryParams,
    dynamic body,
    URequestBodyType bodyType = URequestBodyType.json,
    String? noNetworkMessage,
    String? unexpectedErrorMessage,
    bool offline = false,
    Duration? cacheDuration,
    bool cacheFallback = false,
    int retryAmount = 3,
    Duration timeout = const Duration(seconds: 30),
    void Function(int percent)? onProgress,
    bool isRetryAfterRefresh = false,
  }) async {
    int lastPercent = -1;
    void report(num percent) {
      if (onProgress == null) return;
      final int p = percent.clamp(0, 100).toInt();
      if (p <= lastPercent) return;
      lastPercent = p;
      onProgress(p);
    }

    final bool isTokenIssuingEndpoint = UAuth.isTokenIssuingEndpoint(endpoint);

    final Uri uri = _buildUri(endpoint, queryParams);
    final bool cacheEnabled = offline || cacheDuration != null || cacheFallback;
    final String cacheKey = cacheEnabled ? _cacheKey(method, uri, body) : "";

    Future<UHttpClientResponse?> fallback() async {
      if (!cacheFallback) return null;
      final String? cachedData = await _readCache(cacheKey);
      if (cachedData == null) return null;
      onSuccess(_cachedResponse(cachedData, method, uri));
      return UHttpClientResponse(response: cachedData, fromCache: true);
    }

    if (!offline && UNetwork.isOffline && !await _hasNetwork()) {
      final UHttpClientResponse? cached = await fallback();
      if (cached != null) return cached;
      final String message = _exceptionMessage(UHttpExceptionType.noNetwork, noNetworkMessage, unexpectedErrorMessage);
      onException(message);
      return UHttpClientResponse(exception: message, exceptionType: UHttpExceptionType.noNetwork);
    }

    if (offline) {
      final String? cachedData = await _readCache(cacheKey);
      if (cachedData != null) {
        final Response response = _cachedResponse(cachedData, method, uri);
        onSuccess(response);
        return UHttpClientResponse(response: cachedData);
      }
    }

    dynamic outgoingBody = body;
    if (!isTokenIssuingEndpoint && body is Map && body.containsKey("token")) {
      await UAuth.ensureFreshToken();
      outgoingBody = Map<String, dynamic>.from(body)..["token"] = ULocalStorage.getToken();
    }
    final int authEpoch = UAuth.epoch;

    final Response response;
    try {
      final Request request = Request(method, uri);
      if (headers != null) request.headers.addAll(headers);

      if (outgoingBody != null) {
        if (bodyType == URequestBodyType.json) {
          if (outgoingBody is Map) {
            request.body = jsonEncode(removeNullEntries(outgoingBody));
            request.headers["Content-Type"] = "application/json";
            request.headers["Locale"] = UApp.locale();
            if (U.app != null) request.headers["App"] = U.app!.number.toString();
            // An account may be open on a few devices in each app.
            if (U.app != null && isTokenIssuingEndpoint && UApp.deviceId().isNotEmpty) request.headers["Device"] = UApp.deviceId();
            request.headers["Timezone"] = UTimezone.getLocalTimezone();
          } else if (outgoingBody is String) {
            request.body = outgoingBody;
          } else if (outgoingBody is List<int>) {
            request.bodyBytes = outgoingBody;
          }
        } else if (bodyType == URequestBodyType.formData && outgoingBody is Map<String, dynamic>) {
          final Map<String, String> formFields = <String, String>{};
          outgoingBody.forEach((String key, dynamic value) {
            if (value != null) {
              formFields[key] = value.toString();
            }
          });
          request.bodyFields = formFields;
          request.headers["Content-Type"] = "application/x-www-form-urlencoded";
        }
      }

      final List<int> uploadBytes = request.bodyBytes;
      final bool hasUpload = uploadBytes.length >= 64 * 1024;
      final int uploadWeight = hasUpload ? 50 : 0;
      final int downloadBand = 100 - uploadWeight;

      final BaseRequest outgoing = !hasUpload || onProgress == null
          ? request
          : (_UProgressRequest(method, uri, uploadBytes, (int uploadPercent) => report((uploadPercent / 100 * uploadWeight).round()))
              ..headers.addAll(request.headers)
              ..contentLength = uploadBytes.length);

      final StreamedResponse streamed = await _client.send(outgoing).timeout(timeout);
      report(uploadWeight);

      final int? totalBytes = streamed.contentLength;
      final BytesBuilder receivedBuilder = BytesBuilder(copy: false);
      int receivedCount = 0;

      Timer? estimateTicker;
      if (onProgress != null && (totalBytes == null || totalBytes <= 0)) {
        const int tauMs = 7000;
        final Stopwatch sw = Stopwatch()..start();
        estimateTicker = Timer.periodic(const Duration(milliseconds: 200), (Timer _) {
          final double frac = sw.elapsedMilliseconds / (sw.elapsedMilliseconds + tauMs);
          report(uploadWeight + (frac * downloadBand).round().clamp(0, downloadBand - 1));
        });
      }

      try {
        await for (final List<int> chunk in streamed.stream.timeout(timeout)) {
          receivedBuilder.add(chunk);
          receivedCount += chunk.length;
          if (totalBytes != null && totalBytes > 0) report(uploadWeight + (receivedCount / totalBytes * downloadBand).round());
        }
      } finally {
        estimateTicker?.cancel();
      }
      report(100);

      response = _UResponse(
        receivedBuilder.takeBytes(),
        streamed.statusCode,
        request: streamed.request,
        headers: streamed.headers,
        reasonPhrase: streamed.reasonPhrase,
      );
    } catch (e, stack) {
      developer.log(e.toString(), stackTrace: stack);
      final UHttpExceptionType exceptionType = await _exceptionType(e);
      if (retryAmount > 0 && exceptionType != UHttpExceptionType.noNetwork && _isTransient(e, method)) {
        final int attempt = retryAmount < 1 ? 1 : (4 - retryAmount).clamp(1, 4);
        await Future<void>.delayed(Duration(milliseconds: 300 * attempt));
        return send(
          method: method,
          endpoint: endpoint,
          onSuccess: onSuccess,
          onError: onError,
          onException: onException,
          headers: headers,
          offline: offline,
          cacheDuration: cacheDuration,
          cacheFallback: cacheFallback,
          body: body,
          bodyType: bodyType,
          noNetworkMessage: noNetworkMessage,
          queryParams: queryParams,
          retryAmount: retryAmount - 1,
          unexpectedErrorMessage: unexpectedErrorMessage,
          timeout: timeout,
          onProgress: onProgress,
          isRetryAfterRefresh: isRetryAfterRefresh,
        );
      } else {
        if (exceptionType != UHttpExceptionType.unexpected) {
          final UHttpClientResponse? cached = await fallback();
          if (cached != null) return cached;
        }
        final String message = _exceptionMessage(exceptionType, noNetworkMessage, unexpectedErrorMessage);
        onException(message);
        return UHttpClientResponse(exception: message, exceptionType: exceptionType);
      }
    }

    if (kDebugMode) response.prettyLog(params: _describeBody(outgoingBody));

    try {
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        if (cacheEnabled) await _writeCache(cacheKey, response.body, cacheDuration);
        onSuccess(response);
        return UHttpClientResponse(response: response.body);
      } else if ((response.statusCode == TagUsc.expiredToken.number || response.statusCode == TagUsc.expiredRefreshToken.number) && !isRetryAfterRefresh && !isTokenIssuingEndpoint) {
        final bool canRetry = !UAuth.isSessionEnded && response.statusCode == TagUsc.expiredToken.number && (UAuth.epoch != authEpoch || await UAuth.refresh());
        if (canRetry) {
          return await send(
            method: method,
            endpoint: endpoint,
            onSuccess: onSuccess,
            onError: onError,
            onException: onException,
            headers: headers,
            queryParams: queryParams,
            body: body,
            bodyType: bodyType,
            noNetworkMessage: noNetworkMessage,
            unexpectedErrorMessage: unexpectedErrorMessage,
            offline: offline,
            cacheDuration: cacheDuration,
            cacheFallback: cacheFallback,
            retryAmount: retryAmount,
            timeout: timeout,
            onProgress: onProgress,
            isRetryAfterRefresh: true,
          );
        }
        if (!UAuth.canRefresh) await UAuth.handleAuthFailure();
        if (UAuth.isSessionEnded) return UHttpClientResponse(error: response.body);
        onError(response);
        return UHttpClientResponse(error: response.body);
      } else {
        onError(response);
        return UHttpClientResponse(error: response.body);
      }
    } catch (e, stack) {
      developer.log(e.toString(), stackTrace: stack);
      final String message = unexpectedErrorMessage ?? U.s.unexpectedErrorPleaseTryAgain;
      onException(message);
      return UHttpClientResponse(exception: message, exceptionType: UHttpExceptionType.unexpected);
    }
  }

  /// Multipart upload with progress (files + fields); 5 minute timeout by default. `UHttpClient.upload(endpoint: url, files: [f], onSuccess: ok, onError: err, onException: fail)`
  static Future<void> upload({
    required String endpoint,
    required List<MultipartFile> files,
    required Function(Response)? onSuccess,
    required Function(Response)? onError,
    required VoidCallback onException,
    Map<String, dynamic>? fields,
    Map<String, String>? headers,
    Map<String, dynamic>? queryParams,
    String method = "POST",
    Duration timeout = const Duration(minutes: 5),
    void Function(int percent)? onProgress,
  }) async {
    int lastPercent = -1;
    void report(int percent) {
      if (onProgress == null) return;
      final int p = percent.clamp(0, 100).toInt();
      if (p <= lastPercent) return;
      lastPercent = p;
      onProgress(p);
    }

    try {
      if (fields != null && fields.containsKey("token")) {
        await UAuth.ensureFreshToken();
        fields = Map<String, dynamic>.from(fields)..["token"] = ULocalStorage.getToken();
      }
      final MultipartRequest request = onProgress == null ? MultipartRequest(method, _buildUri(endpoint, queryParams)) : _UProgressMultipartRequest(method, _buildUri(endpoint, queryParams), report);
      request.headers.addAll(<String, String>{...?headers});
      if (fields != null) request.fields.addAll(removeNullEntries(fields)!.map((String key, dynamic value) => MapEntry<String, String>(key, value is String ? value : jsonEncode(value))));
      request.files.addAll(files);
      final Response response = await request.send().timeout(timeout).then(Response.fromStream);
      if (kDebugMode) response.prettyLog(params: _describeBody(fields));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        onSuccess?.call(response);
      } else {
        onError?.call(response);
      }
    } catch (e, stack) {
      onException();
      developer.log(e.toString(), stackTrace: stack);
    }
  }

  static const Set<String> _idempotentMethods = <String>{"GET", "HEAD", "OPTIONS", "PUT", "DELETE"};

  // A timed-out POST/PATCH may already have run on the server, so only connection failures retry it.
  static bool _isTransient(Object e, String method) {
    if (e is TimeoutException) return _idempotentMethods.contains(method.toUpperCase());
    return e is SocketException || e is ClientException || e is HttpException;
  }

  // Only Wi-Fi, mobile data, cable… being on counts; a ping fails whenever the pinged server alone is down or filtered.
  static Future<bool> _hasNetwork() async => (await UConnectivity.refresh()).isOnline;

  static Future<UHttpExceptionType> _exceptionType(Object e) async {
    if (e is! TimeoutException && e is! TlsException && e is! SocketException && e is! ClientException && e is! HttpException) return UHttpExceptionType.unexpected;
    if (!await _hasNetwork()) return UHttpExceptionType.noNetwork;
    if (e is TimeoutException) return UHttpExceptionType.timeout;
    if (e is TlsException) return UHttpExceptionType.secureConnectionFailed;
    if (e.toString().contains("Failed host lookup")) return UHttpExceptionType.hostNotFound;
    return UHttpExceptionType.connectionFailed;
  }

  static String _exceptionMessage(UHttpExceptionType type, String? noNetworkMessage, String? unexpectedErrorMessage) => switch (type) {
    UHttpExceptionType.noNetwork => noNetworkMessage ?? U.s.connectionToNetworkWasNotPossible,
    UHttpExceptionType.timeout => U.s.noResponseFromTheServer,
    UHttpExceptionType.hostNotFound => U.s.serverAddressCouldNotBeFound,
    UHttpExceptionType.connectionFailed => U.s.couldNotConnectToTheServer,
    UHttpExceptionType.secureConnectionFailed => U.s.secureConnectionToTheServerFailed,
    UHttpExceptionType.unexpected => unexpectedErrorMessage ?? U.s.unexpectedErrorPleaseTryAgain,
  };

  static String _describeBody(dynamic body) {
    if (body is List<int>) return "<${body.length} bytes>";
    try {
      return jsonEncode(body);
    } catch (_) {
      return "$body";
    }
  }

  static Uri _buildUri(String endpoint, Map<String, dynamic>? queryParams) {
    final Uri uri = Uri.parse(endpoint);

    if (queryParams != null) {
      return uri.replace(
        queryParameters: queryParams.map(
          (String key, dynamic value) => MapEntry<String, String>(key, value?.toString() ?? ""),
        ),
      );
    }
    return uri;
  }

  /// A multipart file from disk, streamed (not on web). `await UHttpClient.multipartFileFromFile("file", File(path))`
  static Future<MultipartFile> multipartFileFromFile(
    String fieldName,
    File file, {
    String? filename,
    MediaType? contentType,
  }) async {
    filename ??= file.path.fileName;
    final Stream<List<int>> stream = file.openRead();
    final int length = await file.length();
    return MultipartFile(
      fieldName,
      stream,
      length,
      filename: filename,
      contentType: contentType,
    );
  }

  /// A multipart file from bytes (works on web). `await UHttpClient.multipartFileFromUint8List("file", bytes, filename: "a.jpg")`
  static Future<MultipartFile> multipartFileFromUint8List(
    String fieldName,
    Uint8List bytes, {
    String? filename,
    MediaType? contentType,
  }) async => MultipartFile.fromBytes(fieldName, bytes, contentType: contentType, filename: filename);

  /// Copy of a JSON map/list without null values (the original is not changed).
  static T? removeNullEntries<T>(T? json) {
    final Object? cleaned = _withoutNulls(json);
    return cleaned is T ? cleaned : json;
  }

  // Returns copies, so const / unmodifiable maps and lists from the caller are never touched.
  static Object? _withoutNulls(Object? value) {
    if (value is Map<String, dynamic>) {
      return <String, dynamic>{
        for (final MapEntry<String, dynamic> e in value.entries)
          if (e.value != null) e.key: _withoutNulls(e.value),
      };
    }
    if (value is Map) {
      return <dynamic, dynamic>{
        for (final MapEntry<dynamic, dynamic> e in value.entries)
          if (e.key != null && e.value != null) e.key: _withoutNulls(e.value),
      };
    }
    if (value is List) {
      return <dynamic>[
        for (final dynamic e in value)
          if (e != null) _withoutNulls(e),
      ];
    }
    return value;
  }

  static final RegExp _nonWord = RegExp(r"[^\w]");

  static String _cacheKey(String method, Uri uri, dynamic body) {
    final dynamic keyBody = body is Map ? (Map<String, dynamic>.from(body)..remove("token")..["user"] = ULocalStorage.getUserId()) : body;
    return "cache_${method}_${uri.toString().replaceAll(_nonWord, "_")}_${keyBody == null ? "" : jsonEncode(keyBody).hashCode}";
  }

  static Future<void> _writeCache(String key, String body, Duration? cacheDuration) => UFileStorage.setString(key, body, bucket: UStorageBucket.cache, expireIn: cacheDuration);

  // From bytes with a UTF-8 charset: Response(String) encodes as Latin-1 and throws on Persian text.
  static Response _cachedResponse(String body, String method, Uri uri) =>
      Response.bytes(utf8.encode(body), 200, request: Request(method, uri), headers: <String, String>{"content-type": "application/json; charset=utf-8"});

  static Future<String?> _readCache(String key) => UFileStorage.getString(key, bucket: UStorageBucket.cache);
}

class _UResponse extends Response {
  _UResponse(super.bodyBytes, super.statusCode, {super.request, super.headers, super.reasonPhrase}) : super.bytes();

  @override
  late final String body = super.body;
}

class _UProgressRequest extends BaseRequest {
  _UProgressRequest(super.method, super.url, this._bodyBytes, this._onSendProgress);

  final List<int> _bodyBytes;
  final void Function(int percent) _onSendProgress;

  @override
  ByteStream finalize() {
    super.finalize();
    final int total = _bodyBytes.length;
    if (total == 0) {
      _onSendProgress(100);
      return ByteStream.fromBytes(_bodyBytes);
    }
    // 64KB chunks cut the number of event-loop hops (and progress calls) ~8x versus 8KB, speeding large uploads
    const int chunkSize = 64 * 1024;
    int sent = 0;
    Stream<List<int>> generate() async* {
      for (int i = 0; i < total; i += chunkSize) {
        final int end = (i + chunkSize) < total ? i + chunkSize : total;
        final List<int> chunk = _bodyBytes is Uint8List ? Uint8List.sublistView(_bodyBytes, i, end) : _bodyBytes.sublist(i, end);
        sent += chunk.length;
        _onSendProgress((sent / total * 100).round());
        yield chunk;
      }
    }

    return ByteStream(generate());
  }
}

class _UProgressMultipartRequest extends MultipartRequest {
  _UProgressMultipartRequest(super.method, super.url, this._onSendProgress);

  final void Function(int percent) _onSendProgress;

  @override
  ByteStream finalize() {
    final ByteStream byteStream = super.finalize();
    final int total = contentLength;
    int sent = 0;
    final StreamTransformer<List<int>, List<int>> reporter = StreamTransformer<List<int>, List<int>>.fromHandlers(
      handleData: (List<int> data, EventSink<List<int>> sink) {
        sent += data.length;
        if (total > 0) _onSendProgress((sent / total * 100).clamp(0, 100).round());
        sink.add(data);
      },
    );

    return ByteStream(byteStream.transform(reporter));
  }
}

/// Status helpers on an http Response. `if (response.isSuccessful()) …`
extension HTTP on Response? {
  /// True for status 200-299.
  bool isSuccessful() => (this?.statusCode ?? 999) >= 200 && (this?.statusCode ?? 999) <= 299;

  /// True for status 500-599.
  bool isServerError() => (this?.statusCode ?? 999) >= 500 && (this?.statusCode ?? 999) <= 599;

  /// Logs method, url, status, params and body to the debug console.
  void prettyLog({String params = ""}) => developer.log(
    "${this?.request?.method} - ${this?.request?.url} - ${this?.statusCode} \nPARAMS: $params \nRESPONSE: ${this?.body}",
  );
}
