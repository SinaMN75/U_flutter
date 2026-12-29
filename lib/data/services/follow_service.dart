part of "../data.dart";

class UFollowService {
  /// Follows a store, a product, or a listing, or saves a search, and returns the id of the follow.
  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({
    required UFollowParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({
    required UFollowParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  /// Turns the notifications of a follow on or off, or changes a saved search.
  Future<(UEmptyResponse?, UEmptyResponse?, String?)> update({
    required UFollowParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UFollowResponse>>?, UEmptyResponse?, String?)> read({
    required UFollowReadParams p,
    Function(UResponse<List<UFollowResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Read", p.toMap(), _Api.list(UFollowResponse.fromMap), _Api.empty, onOk, onError, onException);
}
