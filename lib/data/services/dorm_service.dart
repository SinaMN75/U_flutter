part of "../data.dart";

class UDormService {
  Future<(UEmptyResponse?, UEmptyResponse?, String?)> settleDormBedContract({
    required UDormBedContractSettleParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.settleDormBedContract(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> renewDormBedContract({
    required UDormBedContractRenewParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.renewDormBedContract(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> transferDormBedContract({
    required UDormBedContractTransferParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.transferDormBedContract(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> splitDormBedInvoice({
    required UDormBedInvoiceSplitParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.splitDormBedInvoice(p), onOk, onError, onException);

  Future<(UResponse<UDormDashboardResponse>?, UEmptyResponse?, String?)> readDormDashboard({
    required UDashboardRangeParams p,
    Function(UResponse<UDormDashboardResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormDashboard(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createDorm({
    required UDormCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createDorm(p), onOk, onError, onException);

  Future<(UResponse<List<UDormResponse>>?, UEmptyResponse?, String?)> readDorms({
    required UDormReadParams p,
    Function(UResponse<List<UDormResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDorms(p), onOk, onError, onException);

  Future<(UResponse<UDormResponse>?, UEmptyResponse?, String?)> readDormById({
    required UIdParams p,
    Function(UResponse<UDormResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormById(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateDorm({
    required UDormUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateDorm(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteDorm({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteDorm(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createDormRoom({
    required UDormRoomCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createDormRoom(p), onOk, onError, onException);

  Future<(UResponse<List<UDormRoomResponse>>?, UEmptyResponse?, String?)> readDormRooms({
    required UDormRoomReadParams p,
    Function(UResponse<List<UDormRoomResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormRooms(p), onOk, onError, onException);

  Future<(UResponse<UDormRoomResponse>?, UEmptyResponse?, String?)> readDormRoomById({
    required UIdParams p,
    Function(UResponse<UDormRoomResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormRoomById(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateDormRoom({
    required UDormRoomUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateDormRoom(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteDormRoom({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteDormRoom(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createDormBed({
    required UDormBedCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createDormBed(p), onOk, onError, onException);

  Future<(UResponse<List<UDormBedResponse>>?, UEmptyResponse?, String?)> readDormBeds({
    required UDormBedReadParams p,
    Function(UResponse<List<UDormBedResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormBeds(p), onOk, onError, onException);

  Future<(UResponse<UDormBedResponse>?, UEmptyResponse?, String?)> readDormBedById({
    required UIdParams p,
    Function(UResponse<UDormBedResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormBedById(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateDormBed({
    required UDormBedUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateDormBed(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteDormBed({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteDormBed(p), onOk, onError, onException);

  Future<(UResponse<String>?, UResponse<dynamic>?, String?)> createDormBedContract({
    required UDormBedContractCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createDormBedContract(p), onOk, onError, onException);

  Future<(UResponse<List<UDormBedContractResponse>>?, UResponse<dynamic>?, String?)> readDormBedContract({
    required UDormBedContractReadParams p,
    Function(UResponse<List<UDormBedContractResponse>> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormBedContract(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> updateDormBedContract({
    required UDormBedContractUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateDormBedContract(p), onOk, onError, onException);

  Future<(UResponse<dynamic>?, UResponse<dynamic>?, String?)> deleteDormBedContract({
    required UIdParams p,
    Function(UResponse<dynamic> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteDormBedContract(p), onOk, onError, onException);

  Future<(UResponse<String>?, UResponse<dynamic>?, String?)> createDormBedInvoice({
    required UDormBedInvoiceCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createDormBedInvoice(p), onOk, onError, onException);

  Future<(UResponse<List<UDormBedInvoiceResponse>>?, UResponse<dynamic>?, String?)> readDormBedInvoice({
    required UDormBedInvoiceReadParams p,
    Function(UResponse<List<UDormBedInvoiceResponse>> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readDormBedInvoice(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> updateDormBedInvoice({
    required UDormBedInvoiceUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateDormBedInvoice(p), onOk, onError, onException);

  Future<(UResponse<dynamic>?, UResponse<dynamic>?, String?)> deleteDormBedInvoice({
    required UIdParams p,
    Function(UResponse<dynamic> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteDormBedInvoice(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> payDormBedInvoice({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.payDormBedInvoice(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> setContractChecklist({
    required UDormBedContractChecklistParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.setContractChecklist(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> printContract({
    required UIdParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.printContract(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> printInvoice({
    required UIdParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.printInvoice(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createApplication({
    required UDormApplicationCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createApplication(p), onOk, onError, onException);

  Future<(UResponse<List<UDormApplicationResponse>>?, UEmptyResponse?, String?)> readApplications({
    required UDormApplicationReadParams p,
    Function(UResponse<List<UDormApplicationResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readApplications(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> reviewApplication({
    required UDormApplicationReviewParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.reviewApplication(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteApplication({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteApplication(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createRecord({
    required UDormRecordCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createRecord(p), onOk, onError, onException);

  Future<(UResponse<List<UDormRecordResponse>>?, UEmptyResponse?, String?)> readRecords({
    required UDormRecordReadParams p,
    Function(UResponse<List<UDormRecordResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readRecords(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateRecord({
    required UDormRecordUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateRecord(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteRecord({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteRecord(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createMeal({
    required UDormMealCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createMeal(p), onOk, onError, onException);

  Future<(UResponse<List<UDormMealResponse>>?, UEmptyResponse?, String?)> readMeals({
    required UDormMealReadParams p,
    Function(UResponse<List<UDormMealResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readMeals(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateMeal({
    required UDormMealUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.updateMeal(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteMeal({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.deleteMeal(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createBooking({
    required UDormBookingCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.createBooking(p), onOk, onError, onException);

  Future<(UResponse<List<UDormBookingResponse>>?, UEmptyResponse?, String?)> readBookings({
    required UDormBookingReadParams p,
    Function(UResponse<List<UDormBookingResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.readBookings(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> cancelBooking({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Dorms.cancelBooking(p), onOk, onError, onException);
}
