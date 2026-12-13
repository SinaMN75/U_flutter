part of "../data.dart";

class UPropertyService {
  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({required UPropertyCreateParams p}) => _Api.call("/Property/Create", p.toMap(), _Api.raw<String>(), _Api.empty, null, null, null);

  Future<(UResponse<List<UPropertyResponse>>?, UEmptyResponse?, String?)> read({required UPropertyReadParams p}) =>
      _Api.call("/Property/Read", p.toMap(), _Api.list(UPropertyResponse.fromMap), _Api.empty, null, null, null);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> update({required UPropertyUpdateParams p}) => _Api.call("/Property/Update", p.toMap(), _Api.empty, _Api.empty, null, null, null);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({required UIdParams p}) => _Api.call("/Property/Delete", p.toMap(), _Api.empty, _Api.empty, null, null, null);
}
