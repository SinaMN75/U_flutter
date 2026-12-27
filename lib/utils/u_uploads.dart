import "package:u/utilities.dart";

/// Uploads picked files, and reads private files of the server with the token of the signed-in user.
abstract class UUploads {
  /// Uploads [files] and gives back the ids of those that arrived. A [private] file is seen only by the people of what it is
  /// attached to; [kind] says what the file is, like a document; [title] names each one; [userId] files it under a user.
  static Future<List<String>> all(List<UFileData> files, {bool private = false, TagMedia? kind, String Function(int index)? title, String? userId, bool quiet = false}) async {
    final List<String> ids = <String>[];
    for (final (int i, UFileData f) in files.indexed) {
      final (UResponse<String>? ok, UEmptyResponse? _, String? _) = await UServices.media.create(
        p: UMediaCreateParams(file: f, tag1: private ? TagMedia.private.number : (kind ?? TagMedia.image).number, tag2: private ? kind?.number : null, title: title?.call(i), userId: userId),
        onOk: null,
        onError: (UEmptyResponse e) => quiet ? null : UToast.error(message: e.message),
        onException: (String e) => quiet ? null : UToast.error(message: e),
      );
      if (ok?.result != null) ids.add(ok!.result!);
    }
    return ids;
  }

  /// The headers a private file needs; the token is sent only to our own server. `UNetworkImage.headersFor = UUploads.headers`
  static Map<String, String>? headers(String url) {
    final String? token = ULocalStorage.getToken();
    final Uri? file = Uri.tryParse(url);
    final Uri server = Uri.parse(U.baseUrl);
    return token == null || file == null || file.host != server.host || file.port != server.port ? null : <String, String>{"Authorization": "Bearer $token"};
  }

  /// Opens a file of a message, a deal or an application; it is read with the token first, as a browser cannot open a private one.
  static Future<void> open(String url) async {
    if (headers(url) == null) {
      await ULaunch.external(url);
      return;
    }
    ULoading.show();
    try {
      final Uint8List bytes = await UNetworkImage.fetch(url);
      final String? path = await UFile.export(bytes, fileName: Uri.parse(url).pathSegments.last);
      ULoading.dismiss();
      if (!kIsWeb && path != null) await UFile.open(path);
    } catch (_) {
      ULoading.dismiss();
      UToast.error(message: U.s.somethingWentWrong);
    }
  }
}
