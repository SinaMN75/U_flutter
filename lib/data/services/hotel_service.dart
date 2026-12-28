part of "../data.dart";

class UHotelService {
  Future<(UResponse<UHotelDashboardResponse>?, UEmptyResponse?, String?)> readHotelDashboard({
    required UDashboardRangeParams p,
    Function(UResponse<UHotelDashboardResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelDashboard(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createHotel({
    required UHotelCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.createHotel(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelResponse>>?, UEmptyResponse?, String?)> readHotels({
    required UHotelReadParams p,
    Function(UResponse<List<UHotelResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotels(p), onOk, onError, onException);

  Future<(UResponse<UHotelResponse>?, UEmptyResponse?, String?)> readHotelById({
    required UIdParams p,
    Function(UResponse<UHotelResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelById(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateHotel({
    required UHotelUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.updateHotel(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteHotel({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.deleteHotel(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createHotelRoom({
    required UHotelRoomCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.createHotelRoom(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelRoomResponse>>?, UEmptyResponse?, String?)> readHotelRooms({
    required UHotelRoomReadParams p,
    Function(UResponse<List<UHotelRoomResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelRooms(p), onOk, onError, onException);

  Future<(UResponse<UHotelRoomResponse>?, UEmptyResponse?, String?)> readHotelRoomById({
    required UIdParams p,
    Function(UResponse<UHotelRoomResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelRoomById(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateHotelRoom({
    required UHotelRoomUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.updateHotelRoom(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteHotelRoom({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.deleteHotelRoom(p), onOk, onError, onException);

  Future<(UResponse<String>?, UResponse<dynamic>?, String?)> createHotelReservation({
    required UHotelReservationCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.createHotelReservation(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelReservationResponse>>?, UResponse<dynamic>?, String?)> readHotelReservations({
    required UHotelReservationReadParams p,
    Function(UResponse<List<UHotelReservationResponse>> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelReservations(p), onOk, onError, onException);

  Future<(UResponse<UHotelReservationResponse>?, UResponse<dynamic>?, String?)> readHotelReservationById({
    required UIdParams p,
    Function(UResponse<UHotelReservationResponse> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelReservationById(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> updateHotelReservation({
    required UHotelReservationUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.updateHotelReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> deleteHotelReservation({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.deleteHotelReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> confirmHotelReservation({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.confirmHotelReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> checkInHotelReservation({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.checkInHotelReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> checkOutHotelReservation({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.checkOutHotelReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> cancelHotelReservation({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.cancelHotelReservation(p), onOk, onError, onException);

  Future<(UResponse<String>?, UResponse<dynamic>?, String?)> createHotelInvoice({
    required UHotelInvoiceCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.createHotelInvoice(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelInvoiceResponse>>?, UResponse<dynamic>?, String?)> readHotelInvoices({
    required UHotelInvoiceReadParams p,
    Function(UResponse<List<UHotelInvoiceResponse>> r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelInvoices(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UResponse<dynamic>?, String?)> payHotelInvoice({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UResponse<dynamic> e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.payHotelInvoice(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelRoomAvailabilityResponse>>?, UEmptyResponse?, String?)> readHotelRoomAvailability({
    required UHotelRoomAvailabilityParams p,
    Function(UResponse<List<UHotelRoomAvailabilityResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readHotelRoomAvailability(p), onOk, onError, onException);

  Future<(UResponse<UHotelReservationResponse>?, UEmptyResponse?, String?)> bookHotelReservation({
    required UHotelReservationBookParams p,
    Function(UResponse<UHotelReservationResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.bookHotelReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> cancelHotelReservationByUser({
    required UHotelReservationCancelParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.cancelHotelReservationByUser(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createRate({
    required UHotelRateCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.createRate(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelRateResponse>>?, UEmptyResponse?, String?)> readRates({
    required UHotelRateReadParams p,
    Function(UResponse<List<UHotelRateResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readRates(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateRate({
    required UHotelRateUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.updateRate(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteRate({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.deleteRate(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelCalendarDay>>?, UEmptyResponse?, String?)> readRoomCalendar({
    required UHotelRoomCalendarParams p,
    Function(UResponse<List<UHotelCalendarDay>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readRoomCalendar(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> setHousekeeping({
    required UHotelHousekeepingParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.setHousekeeping(p), onOk, onError, onException);

  Future<(UResponse<List<dynamic>>?, UEmptyResponse?, String?)> createReservationGroup({
    required UHotelReservationGroupParams p,
    Function(UResponse<List<dynamic>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.createReservationGroup(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> extendReservation({
    required UHotelReservationExtendParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.extendReservation(p), onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> changeReservationRoom({
    required UHotelReservationChangeRoomParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.changeReservationRoom(p), onOk, onError, onException);

  Future<(UResponse<List<UHotelGuestExportItem>>?, UEmptyResponse?, String?)> exportGuests({
    required UHotelGuestExportParams p,
    Function(UResponse<List<UHotelGuestExportItem>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.exportGuests(p), onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> printReservation({
    required UIdParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.printReservation(p), onOk, onError, onException);

  Future<(UResponse<UHotelNightAuditResponse>?, UEmptyResponse?, String?)> readNightAudit({
    required UHotelNightAuditParams p,
    Function(UResponse<UHotelNightAuditResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.readNightAudit(p), onOk, onError, onException);

  Future<(UResponse<UHotelNightAuditResponse>?, UEmptyResponse?, String?)> closeNightAudit({
    required UHotelNightAuditParams p,
    Function(UResponse<UHotelNightAuditResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Lodging.run(() => _Lodging.closeNightAudit(p), onOk, onError, onException);
}
