part of "../data.dart";

class URealEstateListingService {
  Future<(UResponse<URealEstateListingPageResponse>?, UEmptyResponse?, String?)> read({required URealEstateListingReadParams p}) =>
      _Api.call("/RealEstate/Listing/Read", p.toMap(), _Api.one(URealEstateListingPageResponse.fromMap), _Api.empty, null, null, null);

  Future<(UResponse<URealEstateListingDetailResponse>?, UEmptyResponse?, String?)> readById({required UIdParams p}) =>
      _Api.call("/RealEstate/Listing/ReadById", p.toMap(), _Api.one(URealEstateListingDetailResponse.fromMap), _Api.empty, null, null, null);
}
