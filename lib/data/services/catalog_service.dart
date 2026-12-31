part of "../data.dart";

/// The content of the apps: courses, lessons, questions, workouts. Apps use [UCatalog], which also keeps it for the time without the internet; the rest is for the admin panel.
class UCatalogService {
  Future<(UResponse<UCatalogOutlineResponse>?, UEmptyResponse?, String?)> outline({
    required UCatalogOutlineParams p,
    Function(UResponse<UCatalogOutlineResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Outline", p.toMap(), _Api.one(UCatalogOutlineResponse.fromMap), _Api.empty, onOk, onError, onException);

  /// Everything under a branch; [TagUSC.forbidden] when the user has not bought it.
  Future<(UResponse<UCatalogBranchResponse>?, UEmptyResponse?, String?)> branch({
    required UIdParams p,
    Function(UResponse<UCatalogBranchResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Branch", p.toMap(), _Api.one(UCatalogBranchResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UCatalogTypeResponse>>?, UEmptyResponse?, String?)> readTypes({
    required TagApp app,
    Function(UResponse<List<UCatalogTypeResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/ReadTypes", <String, dynamic>{"app": app.number}, _Api.list(UCatalogTypeResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> saveType({
    required UCatalogTypeSaveParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/SaveType", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteType({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/DeleteType", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UCatalogItemResponse>>?, UEmptyResponse?, String?)> read({
    required UCatalogReadParams p,
    Function(UResponse<List<UCatalogItemResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Read", p.toMap(), _Api.list(UCatalogItemResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({
    required UCatalogItemCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> update({
    required UCatalogItemUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  /// Shows items to users with their latest changes; returns how many changed.
  Future<(UResponse<int>?, UEmptyResponse?, String?)> publish({
    required List<String> ids,
    bool withChildren = false,
    Function(UResponse<int> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Publish", <String, dynamic>{"ids": ids, "withChildren": withChildren}, _Api.raw<int>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<int>?, UEmptyResponse?, String?)> hide({
    required List<String> ids,
    Function(UResponse<int> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Hide", <String, dynamic>{"ids": ids}, _Api.raw<int>(), _Api.empty, onOk, onError, onException);

  /// Orders the items of a parent; one that was somewhere else moves there.
  Future<(UEmptyResponse?, UEmptyResponse?, String?)> setOrder({
    required List<String> ids,
    String? parentId,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/SetOrder", <String, dynamic>{"ids": ids, "parentId": parentId}, _Api.empty, _Api.empty, onOk, onError, onException);

  /// Deletes an item and everything under it.
  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  /// Adds and changes many items at once, all or none.
  Future<(UResponse<UCatalogImportResponse>?, UEmptyResponse?, String?)> import({
    required UCatalogImportParams p,
    Function(UResponse<UCatalogImportResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Catalog/Import", p.toMap(), _Api.one(UCatalogImportResponse.fromMap), _Api.empty, onOk, onError, onException);
}
