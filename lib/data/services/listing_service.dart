part of "../data.dart";

class UListingService {
  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({
    required UListingCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UListingResponse>>?, UEmptyResponse?, String?)> read({
    required UListingReadParams p,
    Function(UResponse<List<UListingResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Read", p.toMap(), _Api.list(UListingResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> update({
    required UListingUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<UListingInsightsResponse>?, UEmptyResponse?, String?)> insights({
    required UListingInsightsParams p,
    Function(UResponse<UListingInsightsResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Insights", p.toMap(), _Api.one(UListingInsightsResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<UListingSummaryResponse>?, UEmptyResponse?, String?)> summary({
    required UListingSummaryParams p,
    Function(UResponse<UListingSummaryResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Summary", p.toMap(), _Api.one(UListingSummaryResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> offerCreate({
    required UOfferCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Offer/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UOfferResponse>>?, UEmptyResponse?, String?)> offerRead({
    required UOfferReadParams p,
    Function(UResponse<List<UOfferResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Offer/Read", p.toMap(), _Api.list(UOfferResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> offerUpdate({
    required UOfferUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Offer/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> jobApplicationCreate({
    required UJobApplicationCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/JobApplication/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UJobApplicationResponse>>?, UEmptyResponse?, String?)> jobApplicationRead({
    required UJobApplicationReadParams p,
    Function(UResponse<List<UJobApplicationResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/JobApplication/Read", p.toMap(), _Api.list(UJobApplicationResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> jobApplicationUpdate({
    required UJobApplicationUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/JobApplication/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createAuction({
    required UAuctionCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Auction/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UAuctionResponse>>?, UEmptyResponse?, String?)> readAuctions({
    required UAuctionReadParams p,
    Function(UResponse<List<UAuctionResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Auction/Read", p.toMap(), _Api.list(UAuctionResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateAuction({
    required UAuctionUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Listing/Auction/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);
}
