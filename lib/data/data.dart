import "dart:developer" as developer;

import "package:u/utilities.dart";

part "services/_api.dart";
part "services/_lodging.dart";

part "params/api_log_params.dart";

part "params/app_settings_params.dart";

part "params/auth_params.dart";

part "params/base_params.dart";

part "params/blog_params.dart";

part "params/charge_internet_params.dart";

part "params/comment_params.dart";

part "params/content_params.dart";

part "params/dashboard_analytics_params.dart";

part "params/db_admin_params.dart";

part "params/file_manager_params.dart";

part "params/exchange_rate_params.dart";

part "params/follow_params.dart";

part "params/gold_params.dart";

part "params/dorm_params.dart";
part "params/store_params.dart";
part "params/app_data_params.dart";
part "params/catalog_params.dart";
part "params/category_params.dart";

part "params/hotel_params.dart";

part "params/organization_params.dart";

part "params/inquiry_params.dart";

part "params/ipg_params.dart";

part "params/media_params.dart";
part "params/listing_params.dart";
part "responses/listing_response.dart";
part "services/listing_service.dart";
part "params/property_params.dart";
part "responses/property_response.dart";
part "responses/real_estate_response.dart";

part "params/moadi_params.dart";

part "params/notification_params.dart";

part "params/parking_params.dart";

part "params/selectors.dart";

part "params/sim_params.dart";

part "params/social_params.dart";

part "params/terminal_params.dart";

part "params/txn_params.dart";

part "params/user_params.dart";

part "params/vehicle_params.dart";

part "params/wallet_params.dart";

part "responses/api_log_response.dart";

part "responses/app_settings_full_response.dart";

part "responses/app_settings_response.dart";

part "responses/auth_response.dart";

part "responses/bank_account_response.dart";

part "responses/base_response.dart";

part "responses/blog_response.dart";

part "responses/charge_internet_response.dart";

part "responses/comment_response.dart";

part "responses/content_response.dart";

part "responses/dashboard_analytics_response.dart";

part "responses/db_admin_response.dart";

part "responses/file_manager_response.dart";

part "responses/exchange_rate_response.dart";

part "responses/follow_response.dart";
part "responses/gold_response.dart";

part "responses/dorm_response.dart";
part "responses/store_response.dart";
part "responses/app_data_response.dart";
part "responses/catalog_response.dart";
part "responses/category_response.dart";

part "responses/hotel_response.dart";

part "responses/organization_response.dart";

part "responses/inquiry_response.dart";

part "responses/ipg_response.dart";

part "responses/media_response.dart";

part "responses/moadi_response.dart";

part "responses/notification_response.dart";

part "responses/os_metrics_response.dart";

part "responses/parking_response.dart";

part "responses/process_response.dart";

part "responses/sim_response.dart";

part "responses/social_response.dart";

part "responses/terminal_response.dart";

part "responses/txn_response.dart";

part "responses/user_response.dart";

part "responses/vehicle_response.dart";

part "responses/wallet_response.dart";

part "services/app_settings_service.dart";

part "services/auth_service.dart";

part "services/blog_service.dart";

part "services/charge_internet_service.dart";

part "services/comment_service.dart";

part "services/content_service.dart";

part "services/dashboard_service.dart";

part "services/db_admin_service.dart";

part "services/file_manager_service.dart";

part "services/exchange_rate_service.dart";

part "services/follow_service.dart";

part "services/gold_service.dart";

part "services/dorm_service.dart";
part "services/store_service.dart";
part "services/app_data_service.dart";
part "services/catalog_service.dart";
part "services/category_service.dart";

part "services/hotel_service.dart";

part "services/organization_service.dart";

part "services/inquiry_service.dart";

part "services/ipg_service.dart";

part "services/media_service.dart";

part "services/moadi_service.dart";

part "services/notification_service.dart";

part "services/parking_service.dart";

part "services/pn_service.dart";

part "services/process_service.dart";

part "services/sim_service.dart";

part "services/social_service.dart";

part "services/terminal_service.dart";

part "services/txn_service.dart";

part "services/user_service.dart";

part "services/vehicle_service.dart";

part "services/wallet_service.dart";

part "payment/ipg_browser_controller.dart";

part "payment/ipg_browser_page.dart";

part "payment/ipg_flow.dart";

part "payment/ipg_web_view_controller.dart";

part "payment/ipg_web_view_page.dart";

part "payment/receipt.dart";

part "payment/receipt_key_values.dart";

part "params/asset_params.dart";

part "params/building_params.dart";

part "params/conversation_params.dart";

part "params/deal_params.dart";

part "params/promotion_params.dart";

part "params/quote_params.dart";

part "params/region_params.dart";

part "responses/asset_response.dart";

part "responses/building_response.dart";

part "responses/conversation_response.dart";

part "responses/deal_response.dart";

part "responses/promotion_response.dart";

part "responses/quote_response.dart";

part "responses/region_response.dart";

part "services/asset_service.dart";

part "services/building_service.dart";

part "services/conversation_service.dart";

part "services/deal_service.dart";

part "services/promotion_service.dart";

part "services/quote_service.dart";

part "services/region_service.dart";

class UServices {
  static UAuthService auth = UAuthService();
  static UAppSettingsService appSettings = UAppSettingsService();
  static UDashboardService dashboard = UDashboardService();
  static UUserService user = UUserService();
  static UContentService content = UContentService();
  static UCommentService comment = UCommentService();
  static UFollowService follow = UFollowService();
  static UGoldService gold = UGoldService();
  static UExchangeRateService exchangeRate = UExchangeRateService();
  static UMediaService media = UMediaService();
  static UWalletService wallet = UWalletService();
  static UIpgService ipg = UIpgService();
  static UInquiryService inquiry = UInquiryService();
  static UVehicleService vehicle = UVehicleService();
  static UTerminalService terminal = UTerminalService();
  static UNotificationService notification = UNotificationService();
  static UChargeInternetService chargeInternet = UChargeInternetService();
  static UMoadiService moadi = UMoadiService();
  static UProcessService process = UProcessService();
  static USimService sim = USimService();
  static UDormService dorm = UDormService();
  static UStoreService store = UStoreService();
  static UCategoryService category = UCategoryService();
  static UAppDataService appData = UAppDataService();
  static UCatalogService catalog = UCatalogService();
  static UHotelService hotel = UHotelService();
  static UOrganizationService organization = UOrganizationService();
  static UParkingService parking = UParkingService();
  static UTxnService txn = UTxnService();
  static UBlogService blog = UBlogService();
  static UListingService listing = UListingService();
  static UPnService pn = UPnService();
  static UFileManagerService fileManager = UFileManagerService();
  static UDbAdminService dbAdmin = UDbAdminService();
  static USocialService social = USocialService();
  static URegionService region = URegionService();
  static UPromotionService promotion = UPromotionService();
  static UConversationService conversation = UConversationService();
  static UDealService deal = UDealService();
  static UQuoteService quote = UQuoteService();
  static UBuildingService building = UBuildingService();
  static UAssetService asset = UAssetService();
}
