part of "../data.dart";

class UDashboardService {
  Future<(UResponse<UOsMetricsResponse>?, UEmptyResponse?, String?)> readOsMetrics({
    Function(UResponse<UOsMetricsResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/dashboard/ReadOsMetrics", <String, dynamic>{}, _Api.one(UOsMetricsResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UApiLogResponse>>?, UEmptyResponse?, String?)> readApiLogs({
    required UApiLogReadParams p,
    Function(UResponse<List<UApiLogResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/dashboard/ReadApiLogs", p.toMap(), _Api.list(UApiLogResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<UApiLogStatsResponse>?, UEmptyResponse?, String?)> apiLogStats({
    required UApiLogStatsParams p,
    Function(UResponse<UApiLogStatsResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/dashboard/ApiLogStats", p.toMap(), _Api.one(UApiLogStatsResponse.fromMap), _Api.empty, onOk, onError, onException);

  /// The people, the income, and the open tasks of every app; only for a super or system admin.
  Future<(UResponse<UOverviewResponse>?, UEmptyResponse?, String?)> readOverview({
    required UDashboardRangeParams p,
    Function(UResponse<UOverviewResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/dashboard/ReadOverview", p.toMap(), _Api.one(UOverviewResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(List<String>?, UEmptyResponse?, String?)> readAppLogs({
    Function(List<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) async {
    (List<String>?, UEmptyResponse?, String?) result = (null, null, null);
    await UHttpClient.send(
      method: "GET",
      endpoint: "${U.baseUrl}/Log/Read?token=${Uri.encodeQueryComponent(ULocalStorage.getToken() ?? "")}",
      onSuccess: (Response r) {
        final UResponse<List<String>> ok = UResponse<List<String>>.fromJson(
          r.body,
          (dynamic i) => List<String>.from((i as List<dynamic>).map((dynamic x) => x.toString())),
        );
        final List<String> logs = ok.result ?? <String>[];
        result = (logs, null, null);
        onOk?.call(logs);
      },
      onError: (Response r) {
        final UEmptyResponse err = UEmptyResponse.fromJson(r.body);
        result = (null, err, null);
        onError?.call(err);
      },
      onException: (String e) {
        result = (null, null, e);
        onException?.call(e);
      },
    );
    return result;
  }

  Future<(bool, UEmptyResponse?, String?)> clearAppLogs({
    required VoidCallback? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) async {
    (bool, UEmptyResponse?, String?) result = (false, null, null);
    await UHttpClient.send(
      method: "DELETE",
      endpoint: "${U.baseUrl}/Log/Clear?token=${Uri.encodeQueryComponent(ULocalStorage.getToken() ?? "")}",
      onSuccess: (Response r) {
        result = (true, null, null);
        onOk?.call();
      },
      onError: (Response r) {
        final UEmptyResponse err = UEmptyResponse.fromJson(r.body);
        result = (false, err, null);
        onError?.call(err);
      },
      onException: (String e) {
        result = (false, null, e);
        onException?.call(e);
      },
    );
    return result;
  }
}
