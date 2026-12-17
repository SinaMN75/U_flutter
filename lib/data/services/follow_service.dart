part of "../data.dart";

class UFollowService {
  Future<(UEmptyResponse?, UEmptyResponse?, String?)> follow({
    required UFollowParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Follow", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  /// Same as [follow], and returns the id of the follow, e.g. to change or delete a saved search later.
  Future<(UResponse<String>?, UEmptyResponse?, String?)> followReturningId({
    required UFollowParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Follow", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> unfollow({
    required UFollowParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/Unfollow", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  /// Turns notifications from a followed store or product on or off.
  Future<(UEmptyResponse?, UEmptyResponse?, String?)> setNotify({
    required UFollowParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/SetNotify", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UFollowResponse>>?, UEmptyResponse?, String?)> readMine({
    required UFollowReadParams p,
    Function(UResponse<List<UFollowResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/follow/ReadMine", p.toMap(), _Api.list(UFollowResponse.fromMap), _Api.empty, onOk, onError, onException);
}
