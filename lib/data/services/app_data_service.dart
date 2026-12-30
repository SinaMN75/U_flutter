part of "../data.dart";

class UAppDataService {
  /// Saves a key and returns its new version; a device that did not read the latest version gets [TagUSC.conflict].
  Future<(UResponse<int>?, UEmptyResponse?, String?)> save({
    required UAppDataSaveParams p,
    Function(UResponse<int> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/AppData/Save", p.toMap(), _Api.raw<int>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UAppDataResponse>>?, UEmptyResponse?, String?)> read({
    required UAppDataReadParams p,
    Function(UResponse<List<UAppDataResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/AppData/Read", p.toMap(), _Api.list(UAppDataResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/AppData/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);
}
