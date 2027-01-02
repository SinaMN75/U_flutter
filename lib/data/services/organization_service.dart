part of "../data.dart";

class UOrganizationService {
  Future<(UResponse<String>?, UEmptyResponse?, String?)> createOrganization({
    required UOrganizationCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UOrganizationResponse>>?, UEmptyResponse?, String?)> readOrganizations({
    required UOrganizationReadParams p,
    Function(UResponse<List<UOrganizationResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Read", p.toMap(), _Api.list(UOrganizationResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateOrganization({
    required UOrganizationUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createShift({
    required UStaffShiftCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Shift/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UStaffShiftResponse>>?, UEmptyResponse?, String?)> readShifts({
    required UStaffShiftReadParams p,
    Function(UResponse<List<UStaffShiftResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Shift/Read", p.toMap(), _Api.list(UStaffShiftResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateShift({
    required UStaffShiftUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Shift/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteShift({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Shift/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createTask({
    required UStaffTaskCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Task/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UStaffTaskResponse>>?, UEmptyResponse?, String?)> readTasks({
    required UStaffTaskReadParams p,
    Function(UResponse<List<UStaffTaskResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Task/Read", p.toMap(), _Api.list(UStaffTaskResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateTask({
    required UStaffTaskUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Task/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteTask({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Task/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> setCustomer({
    required UOrganizationCustomerSetParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Customer/Set", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UOrganizationCustomerResponse>>?, UEmptyResponse?, String?)> readCustomers({
    required UOrganizationCustomerReadParams p,
    Function(UResponse<List<UOrganizationCustomerResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Customer/Read", p.toMap(), _Api.list(UOrganizationCustomerResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteCustomer({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Customer/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<UActivityLogResponse>>?, UEmptyResponse?, String?)> readActivityLogs({
    required UActivityLogReadParams p,
    Function(UResponse<List<UActivityLogResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/ActivityLog/Read", p.toMap(), _Api.list(UActivityLogResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<List<USubscriptionPlanResponse>>?, UEmptyResponse?, String?)> readPlans({
    required USubscriptionPlanReadParams p,
    Function(UResponse<List<USubscriptionPlanResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Plan/Read", p.toMap(), _Api.list(USubscriptionPlanResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createPlan({
    required USubscriptionPlanCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Plan/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updatePlan({
    required USubscriptionPlanUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Plan/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deletePlan({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Plan/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<String>?, UEmptyResponse?, String?)> createDiscount({
    required USubscriptionDiscountCreateParams p,
    Function(UResponse<String> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Discount/Create", p.toMap(), _Api.raw<String>(), _Api.empty, onOk, onError, onException);

  /// The promotions and codes, for a manager.
  Future<(UResponse<List<USubscriptionDiscountResponse>>?, UEmptyResponse?, String?)> readDiscounts({
    required USubscriptionDiscountReadParams p,
    Function(UResponse<List<USubscriptionDiscountResponse>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Discount/Read", p.toMap(), _Api.list(USubscriptionDiscountResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> updateDiscount({
    required USubscriptionDiscountUpdateParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Discount/Update", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> deleteDiscount({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Discount/Delete", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> grantSubscription({
    required USubscriptionGrantParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Grant", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> cancelSubscription({
    required USubscriptionCancelParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Cancel", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UResponse<USubscriptionQuoteResponse>?, UEmptyResponse?, String?)> quoteSubscription({
    required USubscriptionQuoteParams p,
    Function(UResponse<USubscriptionQuoteResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Quote", p.toMap(), _Api.one(USubscriptionQuoteResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<USubscriptionBuyResponse>?, UEmptyResponse?, String?)> buySubscription({
    required USubscriptionBuyParams p,
    Function(UResponse<USubscriptionBuyResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Buy", p.toMap(), _Api.one(USubscriptionBuyResponse.fromMap), _Api.empty, onOk, onError, onException);

  /// The caller's subscriptions and their businesses', or for a manager every one.
  Future<(UResponse<List<UOrganizationSubscription>>?, UEmptyResponse?, String?)> readSubscriptions({
    required USubscriptionReadParams p,
    Function(UResponse<List<UOrganizationSubscription>> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Read", p.toMap(), _Api.list(UOrganizationSubscription.fromMap), _Api.empty, onOk, onError, onException);

  /// What the caller, or one of their businesses, may do now and how much of it is used.
  Future<(UResponse<USubscriptionUsageResponse>?, UEmptyResponse?, String?)> subscriptionUsage({
    USubscriptionUsageParams p = const USubscriptionUsageParams(),
    Function(UResponse<USubscriptionUsageResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Usage", p.toMap(), _Api.one(USubscriptionUsageResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UResponse<USubscriptionReportResponse>?, UEmptyResponse?, String?)> subscriptionReport({
    USubscriptionReportParams p = const USubscriptionReportParams(),
    Function(UResponse<USubscriptionReportResponse> r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Report", p.toMap(), _Api.one(USubscriptionReportResponse.fromMap), _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> paySubscription({
    required UIdParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Subscription/Pay", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> requestSettlement({
    required UOrganizationSettlementRequestParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Settlement/Request", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);

  Future<(UEmptyResponse?, UEmptyResponse?, String?)> processSettlement({
    required UOrganizationSettlementProcessParams p,
    Function(UEmptyResponse r)? onOk,
    Function(UEmptyResponse e)? onError,
    Function(String e)? onException,
  }) => _Api.call("/Organization/Settlement/Process", p.toMap(), _Api.empty, _Api.empty, onOk, onError, onException);
}
