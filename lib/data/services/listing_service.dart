part of "../data.dart";

class UListingService {
  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({required UListingCreateParams p}) => _Api.call("/Listing/Create", p.toMap(), _Api.raw<String>(), _Api.empty, null, null, null);

  Future<(UResponse<List<UListingResponse>>?, UEmptyResponse?, String?)> read({required UListingReadParams p}) =>
      _Api.call("/Listing/Read", p.toMap(), _Api.list(UListingResponse.fromMap), _Api.empty, null, null, null);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> update({required UListingUpdateParams p}) => _Api.call("/Listing/Update", p.toMap(), _Api.empty, _Api.empty, null, null, null);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({required UIdParams p}) => _Api.call("/Listing/Delete", p.toMap(), _Api.empty, _Api.empty, null, null, null);
}
