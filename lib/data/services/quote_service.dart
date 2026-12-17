part of "../data.dart";

class UQuoteService {
  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({
    required UQuoteCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Quote/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UQuoteRequestResponse>>?, UEmptyResponse?, String?)> read({
    required UQuoteReadParams p,
    Function(UResponse<List<UQuoteRequestResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Quote/Read", p.toMap(), _Api.list(UQuoteRequestResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> update({
    required UQuoteUpdateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Quote/Update", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);
}
