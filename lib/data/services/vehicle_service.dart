part of "../data.dart";

class UVehicleService {
  Future<(UResponse<String>?, UEmptyResponse?, String?)> create({
    required UVehicleCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UVehicleResponse>>?, UEmptyResponse?, String?)> read({
    required UVehicleReadParams p,
    Function(UResponse<List<UVehicleResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Read", p.toMap(), _Api.list(UVehicleResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> delete({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> update({
    required UVehicleUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createRecord({
    required UVehicleRecordCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Record/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UVehicleRecordResponse>>?, UEmptyResponse?, String?)> readRecords({
    required UVehicleRecordReadParams p,
    Function(UResponse<List<UVehicleRecordResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Record/Read", p.toMap(), _Api.list(UVehicleRecordResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateRecord({
    required UVehicleRecordUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Record/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteRecord({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Record/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> saveInspection({
    required UInspectionSaveParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Inspection/Save", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UInspectionReportResponse>>?, UEmptyResponse?, String?)> readInspections({
    required UInspectionReadParams p,
    Function(UResponse<List<UInspectionReportResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Inspection/Read", p.toMap(), _Api.list(UInspectionReportResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<UAccidentReportResponse>?, UEmptyResponse?, String?)> createAccident({
    required UAccidentCreateParams p,
    Function(UResponse<UAccidentReportResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Accident/Create", p.toMap(), _Api.one(UAccidentReportResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UAccidentReportResponse>>?, UEmptyResponse?, String?)> readAccidents({
    required UAccidentReadParams p,
    Function(UResponse<List<UAccidentReportResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Accident/Read", p.toMap(), _Api.list(UAccidentReportResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> updateAccident({
    required UAccidentUpdateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/vehicle/Accident/Update", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);
}
