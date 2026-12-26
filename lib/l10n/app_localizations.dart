import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en'), Locale('fa'), Locale('tr')];

  /// No description provided for @accountOwnerMatchesTheSeller.
  ///
  /// In en, this message translates to:
  /// **'The account owner matches the seller'**
  String get accountOwnerMatchesTheSeller;

  /// No description provided for @action.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get action;

  /// No description provided for @activeStores.
  ///
  /// In en, this message translates to:
  /// **'Active stores'**
  String get activeStores;

  /// No description provided for @activeSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Active subscriptions'**
  String get activeSubscriptions;

  /// No description provided for @activeSystems.
  ///
  /// In en, this message translates to:
  /// **'Active systems'**
  String get activeSystems;

  /// No description provided for @activityLog.
  ///
  /// In en, this message translates to:
  /// **'Activity Log'**
  String get activityLog;

  /// No description provided for @addACost.
  ///
  /// In en, this message translates to:
  /// **'Add a cost'**
  String get addACost;

  /// No description provided for @addMember.
  ///
  /// In en, this message translates to:
  /// **'Add member'**
  String get addMember;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @adminOtp.
  ///
  /// In en, this message translates to:
  /// **'Admin OTP'**
  String get adminOtp;

  /// No description provided for @admins.
  ///
  /// In en, this message translates to:
  /// **'Admins'**
  String get admins;

  /// No description provided for @adPricesPerDay.
  ///
  /// In en, this message translates to:
  /// **'Ad prices per day'**
  String get adPricesPerDay;

  /// No description provided for @adReview.
  ///
  /// In en, this message translates to:
  /// **'Ad review'**
  String get adReview;

  /// No description provided for @advertiser.
  ///
  /// In en, this message translates to:
  /// **'Advertiser'**
  String get advertiser;

  /// No description provided for @allCurrencies.
  ///
  /// In en, this message translates to:
  /// **'All Currencies'**
  String get allCurrencies;

  /// No description provided for @allowedIps.
  ///
  /// In en, this message translates to:
  /// **'Allowed IPs'**
  String get allowedIps;

  /// No description provided for @allowsNegativeBalance.
  ///
  /// In en, this message translates to:
  /// **'Allows Negative Balance'**
  String get allowsNegativeBalance;

  /// No description provided for @allSystemsWithoutSubscription.
  ///
  /// In en, this message translates to:
  /// **'This organization has no subscription and can use every system.'**
  String get allSystemsWithoutSubscription;

  /// No description provided for @apiCallCosts.
  ///
  /// In en, this message translates to:
  /// **'API call costs'**
  String get apiCallCosts;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get apiKey;

  /// No description provided for @apiRequestLogs.
  ///
  /// In en, this message translates to:
  /// **'API Request Logs'**
  String get apiRequestLogs;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @applicationLogs.
  ///
  /// In en, this message translates to:
  /// **'Application Logs'**
  String get applicationLogs;

  /// No description provided for @approval.
  ///
  /// In en, this message translates to:
  /// **'Approval'**
  String get approval;

  /// No description provided for @appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get appVersion;

  /// No description provided for @appVersions.
  ///
  /// In en, this message translates to:
  /// **'App versions'**
  String get appVersions;

  /// No description provided for @architecture.
  ///
  /// In en, this message translates to:
  /// **'Architecture'**
  String get architecture;

  /// No description provided for @areYouSureToDeleteThisUser.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to Delete this User?'**
  String get areYouSureToDeleteThisUser;

  /// No description provided for @areYouSureYouWantToApproveAndRegisterThisTaxpayerInTheNamatSystem.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to approve and register this taxpayer in the Namat system?'**
  String get areYouSureYouWantToApproveAndRegisterThisTaxpayerInTheNamatSystem;

  /// No description provided for @areYouSureYouWantToApproveAndRegisterThisTerminalInTheAvreenSystem.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to approve and register this terminal in the Avreen system?'**
  String get areYouSureYouWantToApproveAndRegisterThisTerminalInTheAvreenSystem;

  /// No description provided for @areYouSureYouWantToApproveThisUserWithAllOfTheirDocuments.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to approve this user with all of their documents?'**
  String get areYouSureYouWantToApproveThisUserWithAllOfTheirDocuments;

  /// No description provided for @areYouSureYouWantToClearAllLogs.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all logs?'**
  String get areYouSureYouWantToClearAllLogs;

  /// No description provided for @areYouSureYouWantToDeleteThisModel.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this model?'**
  String get areYouSureYouWantToDeleteThisModel;

  /// No description provided for @askForChanges.
  ///
  /// In en, this message translates to:
  /// **'Ask for changes'**
  String get askForChanges;

  /// No description provided for @assigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get assigned;

  /// No description provided for @assignee.
  ///
  /// In en, this message translates to:
  /// **'Assignee'**
  String get assignee;

  /// No description provided for @attendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendance;

  /// No description provided for @autoRefresh.
  ///
  /// In en, this message translates to:
  /// **'Auto Refresh'**
  String get autoRefresh;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @availableCredit.
  ///
  /// In en, this message translates to:
  /// **'Available credit'**
  String get availableCredit;

  /// No description provided for @averageDuration.
  ///
  /// In en, this message translates to:
  /// **'Average Duration'**
  String get averageDuration;

  /// No description provided for @awaitingSettlement.
  ///
  /// In en, this message translates to:
  /// **'Awaiting settlement'**
  String get awaitingSettlement;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get background;

  /// No description provided for @balanceAfterTransaction.
  ///
  /// In en, this message translates to:
  /// **'Balance After Transaction'**
  String get balanceAfterTransaction;

  /// No description provided for @bankAccountId.
  ///
  /// In en, this message translates to:
  /// **'Bank Account ID'**
  String get bankAccountId;

  /// No description provided for @bankInfo.
  ///
  /// In en, this message translates to:
  /// **'Bank details'**
  String get bankInfo;

  /// No description provided for @bankInfoMissing.
  ///
  /// In en, this message translates to:
  /// **'No bank details'**
  String get bankInfoMissing;

  /// No description provided for @barcodeQrGenerator.
  ///
  /// In en, this message translates to:
  /// **'Barcode / QR generator'**
  String get barcodeQrGenerator;

  /// No description provided for @baseCurrency.
  ///
  /// In en, this message translates to:
  /// **'Base Currency'**
  String get baseCurrency;

  /// No description provided for @basicSettings.
  ///
  /// In en, this message translates to:
  /// **'Basic settings'**
  String get basicSettings;

  /// No description provided for @beds.
  ///
  /// In en, this message translates to:
  /// **'Beds'**
  String get beds;

  /// No description provided for @bindAnExistingTerminalToAMerchant.
  ///
  /// In en, this message translates to:
  /// **'Bind an existing terminal to a merchant.'**
  String get bindAnExistingTerminalToAMerchant;

  /// No description provided for @birthCertificate.
  ///
  /// In en, this message translates to:
  /// **'Birth Certificate'**
  String get birthCertificate;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @blog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blog;

  /// No description provided for @blogs.
  ///
  /// In en, this message translates to:
  /// **'Blogs'**
  String get blogs;

  /// No description provided for @brands.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get brands;

  /// No description provided for @brokers.
  ///
  /// In en, this message translates to:
  /// **'Brokers'**
  String get brokers;

  /// No description provided for @bulkImportTerminals.
  ///
  /// In en, this message translates to:
  /// **'Bulk Import Terminals'**
  String get bulkImportTerminals;

  /// No description provided for @businessTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Title'**
  String get businessTitle;

  /// No description provided for @buttonLink.
  ///
  /// In en, this message translates to:
  /// **'Button Link'**
  String get buttonLink;

  /// No description provided for @buttonText.
  ///
  /// In en, this message translates to:
  /// **'Button Text'**
  String get buttonText;

  /// No description provided for @buyerUsers.
  ///
  /// In en, this message translates to:
  /// **'Buyer users'**
  String get buyerUsers;

  /// No description provided for @buyingCosts.
  ///
  /// In en, this message translates to:
  /// **'Buying costs'**
  String get buyingCosts;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Cache Cleared'**
  String get cacheCleared;

  /// No description provided for @cacheHitRatio.
  ///
  /// In en, this message translates to:
  /// **'Cache hit ratio'**
  String get cacheHitRatio;

  /// No description provided for @callingCode.
  ///
  /// In en, this message translates to:
  /// **'Calling code'**
  String get callingCode;

  /// No description provided for @candlestickChart.
  ///
  /// In en, this message translates to:
  /// **'Candlestick Chart'**
  String get candlestickChart;

  /// No description provided for @chargeAndInternet.
  ///
  /// In en, this message translates to:
  /// **'Charge and internet'**
  String get chargeAndInternet;

  /// No description provided for @checkInChecklist.
  ///
  /// In en, this message translates to:
  /// **'Check-in Checklist'**
  String get checkInChecklist;

  /// No description provided for @checklistDamageHint.
  ///
  /// In en, this message translates to:
  /// **'Damages create an invoice for the resident and go to their ledger.'**
  String get checklistDamageHint;

  /// No description provided for @checklistItem.
  ///
  /// In en, this message translates to:
  /// **'Checklist Item'**
  String get checklistItem;

  /// No description provided for @checkOutChecklist.
  ///
  /// In en, this message translates to:
  /// **'Check-out Checklist'**
  String get checkOutChecklist;

  /// No description provided for @checks.
  ///
  /// In en, this message translates to:
  /// **'Checks'**
  String get checks;

  /// No description provided for @clearLogs.
  ///
  /// In en, this message translates to:
  /// **'Clear Logs'**
  String get clearLogs;

  /// No description provided for @closeDayHint.
  ///
  /// In en, this message translates to:
  /// **'Unarrived reservations of this day are marked as no-show.'**
  String get closeDayHint;

  /// No description provided for @closingPrice.
  ///
  /// In en, this message translates to:
  /// **'Closing Price'**
  String get closingPrice;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @commissionPercent.
  ///
  /// In en, this message translates to:
  /// **'Commission percent'**
  String get commissionPercent;

  /// No description provided for @configuration.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get configuration;

  /// No description provided for @connectionsByState.
  ///
  /// In en, this message translates to:
  /// **'Connections by state'**
  String get connectionsByState;

  /// No description provided for @connectionType.
  ///
  /// In en, this message translates to:
  /// **'Connection Type'**
  String get connectionType;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @contracts.
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get contracts;

  /// No description provided for @contractsExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Contracts Expiring Soon'**
  String get contractsExpiringSoon;

  /// No description provided for @converter.
  ///
  /// In en, this message translates to:
  /// **'Converter'**
  String get converter;

  /// No description provided for @copyJson.
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get copyJson;

  /// No description provided for @copyThisTokenNowItIsShownOnlyOnce.
  ///
  /// In en, this message translates to:
  /// **'Copy this token now, it is shown only once'**
  String get copyThisTokenNowItIsShownOnlyOnce;

  /// No description provided for @cores.
  ///
  /// In en, this message translates to:
  /// **'cores'**
  String get cores;

  /// No description provided for @cornerRadius.
  ///
  /// In en, this message translates to:
  /// **'Corner radius'**
  String get cornerRadius;

  /// No description provided for @cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get cost;

  /// No description provided for @count.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get count;

  /// No description provided for @counterparty.
  ///
  /// In en, this message translates to:
  /// **'Counterparty'**
  String get counterparty;

  /// No description provided for @countPerPage.
  ///
  /// In en, this message translates to:
  /// **'{count} per page'**
  String countPerPage(Object count);

  /// No description provided for @countReports.
  ///
  /// In en, this message translates to:
  /// **'{count} reports'**
  String countReports(Object count);

  /// No description provided for @countRows.
  ///
  /// In en, this message translates to:
  /// **'{count} rows'**
  String countRows(Object count);

  /// No description provided for @countRowsAffected.
  ///
  /// In en, this message translates to:
  /// **'{count} rows affected'**
  String countRowsAffected(Object count);

  /// No description provided for @countTables.
  ///
  /// In en, this message translates to:
  /// **'{count} tables'**
  String countTables(Object count);

  /// No description provided for @cpuUsage.
  ///
  /// In en, this message translates to:
  /// **'CPU Usage'**
  String get cpuUsage;

  /// No description provided for @createApiToken.
  ///
  /// In en, this message translates to:
  /// **'Create API token'**
  String get createApiToken;

  /// No description provided for @createContract.
  ///
  /// In en, this message translates to:
  /// **'Create Contract'**
  String get createContract;

  /// No description provided for @createItem.
  ///
  /// In en, this message translates to:
  /// **'Create {item}'**
  String createItem(Object item);

  /// No description provided for @createOrUpdateAnEndUserByPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Create or update an end user by phone number.'**
  String get createOrUpdateAnEndUserByPhoneNumber;

  /// No description provided for @createSuggestedPlans.
  ///
  /// In en, this message translates to:
  /// **'Create suggested plans'**
  String get createSuggestedPlans;

  /// No description provided for @createSuggestedPlansHint.
  ///
  /// In en, this message translates to:
  /// **'5 single-system plans and 4 bundles are created with suggested prices. You can edit or delete each of them afterwards.'**
  String get createSuggestedPlansHint;

  /// No description provided for @creator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get creator;

  /// No description provided for @creatorId.
  ///
  /// In en, this message translates to:
  /// **'Creator ID'**
  String get creatorId;

  /// No description provided for @creditFacilities.
  ///
  /// In en, this message translates to:
  /// **'Credit facilities'**
  String get creditFacilities;

  /// No description provided for @creditor.
  ///
  /// In en, this message translates to:
  /// **'Creditor'**
  String get creditor;

  /// No description provided for @cryptoTester.
  ///
  /// In en, this message translates to:
  /// **'Crypto Tester'**
  String get cryptoTester;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @currentRate.
  ///
  /// In en, this message translates to:
  /// **'Current rate'**
  String get currentRate;

  /// No description provided for @custodyProgram.
  ///
  /// In en, this message translates to:
  /// **'Custody program'**
  String get custodyProgram;

  /// No description provided for @custodyPrograms.
  ///
  /// In en, this message translates to:
  /// **'Custody programs'**
  String get custodyPrograms;

  /// No description provided for @dailyActivity.
  ///
  /// In en, this message translates to:
  /// **'Daily Activity'**
  String get dailyActivity;

  /// No description provided for @dailyInOut.
  ///
  /// In en, this message translates to:
  /// **'Daily In / Out'**
  String get dailyInOut;

  /// No description provided for @dailyPenalty.
  ///
  /// In en, this message translates to:
  /// **'Daily Penalty %'**
  String get dailyPenalty;

  /// No description provided for @dailyPrice.
  ///
  /// In en, this message translates to:
  /// **'Daily Price'**
  String get dailyPrice;

  /// No description provided for @damage.
  ///
  /// In en, this message translates to:
  /// **'Damage'**
  String get damage;

  /// No description provided for @damaged.
  ///
  /// In en, this message translates to:
  /// **'Damaged'**
  String get damaged;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @database.
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get database;

  /// No description provided for @databaseConsole.
  ///
  /// In en, this message translates to:
  /// **'Database Console'**
  String get databaseConsole;

  /// No description provided for @databaseSize.
  ///
  /// In en, this message translates to:
  /// **'Database size'**
  String get databaseSize;

  /// No description provided for @dayCount.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get dayCount;

  /// No description provided for @daysOverdue.
  ///
  /// In en, this message translates to:
  /// **'Days Overdue'**
  String get daysOverdue;

  /// No description provided for @deadRowsVacuum.
  ///
  /// In en, this message translates to:
  /// **'Dead rows (vacuum)'**
  String get deadRowsVacuum;

  /// No description provided for @debt.
  ///
  /// In en, this message translates to:
  /// **'Debt'**
  String get debt;

  /// No description provided for @debtAmount.
  ///
  /// In en, this message translates to:
  /// **'Debt Amount'**
  String get debtAmount;

  /// No description provided for @declaredStock.
  ///
  /// In en, this message translates to:
  /// **'Declared stock'**
  String get declaredStock;

  /// No description provided for @decode.
  ///
  /// In en, this message translates to:
  /// **'Decode'**
  String get decode;

  /// No description provided for @decrypt.
  ///
  /// In en, this message translates to:
  /// **'Decrypt'**
  String get decrypt;

  /// No description provided for @deductionReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for deductions'**
  String get deductionReason;

  /// No description provided for @deductions.
  ///
  /// In en, this message translates to:
  /// **'Deductions and damages'**
  String get deductions;

  /// No description provided for @deleteThisRowCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'Delete this row? This cannot be undone.'**
  String get deleteThisRowCannotBeUndone;

  /// No description provided for @detail1.
  ///
  /// In en, this message translates to:
  /// **'Detail 1'**
  String get detail1;

  /// No description provided for @detail2.
  ///
  /// In en, this message translates to:
  /// **'Detail 2'**
  String get detail2;

  /// No description provided for @deviceType.
  ///
  /// In en, this message translates to:
  /// **'Device Type'**
  String get deviceType;

  /// No description provided for @diskUsage.
  ///
  /// In en, this message translates to:
  /// **'Disk Usage'**
  String get diskUsage;

  /// No description provided for @document.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get document;

  /// No description provided for @dormApplication.
  ///
  /// In en, this message translates to:
  /// **'Residence Application'**
  String get dormApplication;

  /// No description provided for @dormApplications.
  ///
  /// In en, this message translates to:
  /// **'Residence Applications'**
  String get dormApplications;

  /// No description provided for @dormAvailable.
  ///
  /// In en, this message translates to:
  /// **'Dorm Available'**
  String get dormAvailable;

  /// No description provided for @dormBeds.
  ///
  /// In en, this message translates to:
  /// **'Dorm Beds'**
  String get dormBeds;

  /// No description provided for @dormDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dorm dashboard'**
  String get dormDashboard;

  /// No description provided for @dormOccupied.
  ///
  /// In en, this message translates to:
  /// **'Dorm Occupied'**
  String get dormOccupied;

  /// No description provided for @dormRecords.
  ///
  /// In en, this message translates to:
  /// **'Logs and Notices'**
  String get dormRecords;

  /// No description provided for @dormRooms.
  ///
  /// In en, this message translates to:
  /// **'Dorm Rooms'**
  String get dormRooms;

  /// No description provided for @dormsByCity.
  ///
  /// In en, this message translates to:
  /// **'Dorms by City'**
  String get dormsByCity;

  /// No description provided for @downloadData.
  ///
  /// In en, this message translates to:
  /// **'Download Data'**
  String get downloadData;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draft;

  /// No description provided for @due.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get due;

  /// No description provided for @editRow.
  ///
  /// In en, this message translates to:
  /// **'Edit row'**
  String get editRow;

  /// No description provided for @electronicAgreement.
  ///
  /// In en, this message translates to:
  /// **'Electronic agreement'**
  String get electronicAgreement;

  /// No description provided for @embassies.
  ///
  /// In en, this message translates to:
  /// **'Embassies'**
  String get embassies;

  /// No description provided for @emergencyContact.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contact'**
  String get emergencyContact;

  /// No description provided for @encode.
  ///
  /// In en, this message translates to:
  /// **'Encode'**
  String get encode;

  /// No description provided for @encrypt.
  ///
  /// In en, this message translates to:
  /// **'Encrypt'**
  String get encrypt;

  /// No description provided for @encryptDecryptEncodeAndHashTextLocallyNoServerCalls.
  ///
  /// In en, this message translates to:
  /// **'Encrypt, decrypt, encode and hash text locally — no server calls.'**
  String get encryptDecryptEncodeAndHashTextLocallyNoServerCalls;

  /// No description provided for @ends.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get ends;

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get enter;

  /// No description provided for @enterAMessageForTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Enter a message for the seller.'**
  String get enterAMessageForTheSeller;

  /// No description provided for @enterAValidColor.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid color like #1D4ED8.'**
  String get enterAValidColor;

  /// No description provided for @entityOverview.
  ///
  /// In en, this message translates to:
  /// **'Entity Overview'**
  String get entityOverview;

  /// No description provided for @errorCorrection.
  ///
  /// In en, this message translates to:
  /// **'Error correction'**
  String get errorCorrection;

  /// No description provided for @errors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get errors;

  /// No description provided for @exactStatusCode.
  ///
  /// In en, this message translates to:
  /// **'Exact Status Code'**
  String get exactStatusCode;

  /// No description provided for @exception.
  ///
  /// In en, this message translates to:
  /// **'Exception'**
  String get exception;

  /// No description provided for @exchangeRates.
  ///
  /// In en, this message translates to:
  /// **'Exchange Rates'**
  String get exchangeRates;

  /// No description provided for @expiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get expiringSoon;

  /// No description provided for @extraCharge.
  ///
  /// In en, this message translates to:
  /// **'Extra Charge'**
  String get extraCharge;

  /// No description provided for @factsChecked.
  ///
  /// In en, this message translates to:
  /// **'Facts checked'**
  String get factsChecked;

  /// No description provided for @fatherName.
  ///
  /// In en, this message translates to:
  /// **'Father Name'**
  String get fatherName;

  /// No description provided for @feePercent.
  ///
  /// In en, this message translates to:
  /// **'Fee percent'**
  String get feePercent;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @fileManager.
  ///
  /// In en, this message translates to:
  /// **'File Manager'**
  String get fileManager;

  /// No description provided for @fillRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill the required fields.'**
  String get fillRequiredFields;

  /// No description provided for @filterItem.
  ///
  /// In en, this message translates to:
  /// **'Filter {item}'**
  String filterItem(Object item);

  /// No description provided for @finalApproval.
  ///
  /// In en, this message translates to:
  /// **'Final Approval'**
  String get finalApproval;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @financialOperations.
  ///
  /// In en, this message translates to:
  /// **'Financial & Operations'**
  String get financialOperations;

  /// No description provided for @financialOverview.
  ///
  /// In en, this message translates to:
  /// **'Financial Overview'**
  String get financialOverview;

  /// No description provided for @firstSignatory.
  ///
  /// In en, this message translates to:
  /// **'First Signatory'**
  String get firstSignatory;

  /// No description provided for @fixMismatch.
  ///
  /// In en, this message translates to:
  /// **'Fix Mismatch'**
  String get fixMismatch;

  /// No description provided for @folder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get folder;

  /// No description provided for @foreground.
  ///
  /// In en, this message translates to:
  /// **'Foreground'**
  String get foreground;

  /// No description provided for @foreignKeys.
  ///
  /// In en, this message translates to:
  /// **'Foreign Keys'**
  String get foreignKeys;

  /// No description provided for @framework.
  ///
  /// In en, this message translates to:
  /// **'Framework'**
  String get framework;

  /// No description provided for @freeMarket.
  ///
  /// In en, this message translates to:
  /// **'Free Market'**
  String get freeMarket;

  /// No description provided for @gatewayPayments.
  ///
  /// In en, this message translates to:
  /// **'Gateway Payments'**
  String get gatewayPayments;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @generateAndFullyCustomizeQrCodesAndBarcodesOfEveryKind.
  ///
  /// In en, this message translates to:
  /// **'Generate and fully customize QR codes and barcodes of every kind.'**
  String get generateAndFullyCustomizeQrCodesAndBarcodesOfEveryKind;

  /// No description provided for @generateOtp.
  ///
  /// In en, this message translates to:
  /// **'Generate OTP'**
  String get generateOtp;

  /// No description provided for @generateTheSupportPasswordForABoundTerminal.
  ///
  /// In en, this message translates to:
  /// **'Generate the support password for a bound terminal.'**
  String get generateTheSupportPasswordForABoundTerminal;

  /// No description provided for @giveAReason.
  ///
  /// In en, this message translates to:
  /// **'Give a reason.'**
  String get giveAReason;

  /// No description provided for @gold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get gold;

  /// No description provided for @goldApiTokens.
  ///
  /// In en, this message translates to:
  /// **'Gold API tokens'**
  String get goldApiTokens;

  /// No description provided for @goldOrders.
  ///
  /// In en, this message translates to:
  /// **'Gold orders'**
  String get goldOrders;

  /// No description provided for @gradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get gradient;

  /// No description provided for @grantSubscription.
  ///
  /// In en, this message translates to:
  /// **'Grant a subscription without payment'**
  String get grantSubscription;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get groupName;

  /// No description provided for @groupReservation.
  ///
  /// In en, this message translates to:
  /// **'Group Reservation'**
  String get groupReservation;

  /// No description provided for @guestList.
  ///
  /// In en, this message translates to:
  /// **'Guest List'**
  String get guestList;

  /// No description provided for @guestPhone.
  ///
  /// In en, this message translates to:
  /// **'Guest Phone'**
  String get guestPhone;

  /// No description provided for @guestReport.
  ///
  /// In en, this message translates to:
  /// **'Guest Report'**
  String get guestReport;

  /// No description provided for @guestReportHint.
  ///
  /// In en, this message translates to:
  /// **'The list is copied for Excel, ready for the police registration system.'**
  String get guestReportHint;

  /// No description provided for @hash.
  ///
  /// In en, this message translates to:
  /// **'Hash'**
  String get hash;

  /// No description provided for @healthy.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get healthy;

  /// No description provided for @heldQuantity.
  ///
  /// In en, this message translates to:
  /// **'Held quantity'**
  String get heldQuantity;

  /// No description provided for @hexColor.
  ///
  /// In en, this message translates to:
  /// **'Hex Color'**
  String get hexColor;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @highestAmount.
  ///
  /// In en, this message translates to:
  /// **'Highest Amount'**
  String get highestAmount;

  /// No description provided for @highestBalance.
  ///
  /// In en, this message translates to:
  /// **'Highest Balance'**
  String get highestBalance;

  /// No description provided for @hotelDashboard.
  ///
  /// In en, this message translates to:
  /// **'Hotel dashboard'**
  String get hotelDashboard;

  /// No description provided for @hotelOccupied.
  ///
  /// In en, this message translates to:
  /// **'Occupied rooms'**
  String get hotelOccupied;

  /// No description provided for @hotelRooms.
  ///
  /// In en, this message translates to:
  /// **'Hotel Rooms'**
  String get hotelRooms;

  /// No description provided for @hotelsByCity.
  ///
  /// In en, this message translates to:
  /// **'Hotels by City'**
  String get hotelsByCity;

  /// No description provided for @hourlyPrice.
  ///
  /// In en, this message translates to:
  /// **'Hourly Price'**
  String get hourlyPrice;

  /// No description provided for @icon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// No description provided for @id.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get id;

  /// No description provided for @identityReview.
  ///
  /// In en, this message translates to:
  /// **'Identity review'**
  String get identityReview;

  /// No description provided for @imei.
  ///
  /// In en, this message translates to:
  /// **'IMEI'**
  String get imei;

  /// No description provided for @imported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get imported;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @indexes.
  ///
  /// In en, this message translates to:
  /// **'Indexes'**
  String get indexes;

  /// No description provided for @indexUsage.
  ///
  /// In en, this message translates to:
  /// **'Index usage'**
  String get indexUsage;

  /// No description provided for @inHouse.
  ///
  /// In en, this message translates to:
  /// **'In House'**
  String get inHouse;

  /// No description provided for @inputText.
  ///
  /// In en, this message translates to:
  /// **'Input Text'**
  String get inputText;

  /// No description provided for @inquiryCacheDurationsDays.
  ///
  /// In en, this message translates to:
  /// **'Inquiry cache durations (days)'**
  String get inquiryCacheDurationsDays;

  /// No description provided for @insertRow.
  ///
  /// In en, this message translates to:
  /// **'Insert row'**
  String get insertRow;

  /// No description provided for @institutionId.
  ///
  /// In en, this message translates to:
  /// **'Institution ID'**
  String get institutionId;

  /// No description provided for @international.
  ///
  /// In en, this message translates to:
  /// **'International'**
  String get international;

  /// No description provided for @internationalRatesAreUpdatedOnceADay.
  ///
  /// In en, this message translates to:
  /// **'International rates are updated once a day.'**
  String get internationalRatesAreUpdatedOnceADay;

  /// No description provided for @invoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invoices;

  /// No description provided for @ipAddress.
  ///
  /// In en, this message translates to:
  /// **'IP Address'**
  String get ipAddress;

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get item;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @itemsByType.
  ///
  /// In en, this message translates to:
  /// **'{items} by type'**
  String itemsByType(Object items);

  /// No description provided for @itemSize.
  ///
  /// In en, this message translates to:
  /// **'{item} size'**
  String itemSize(Object item);

  /// No description provided for @ivEncoding.
  ///
  /// In en, this message translates to:
  /// **'IV Encoding'**
  String get ivEncoding;

  /// No description provided for @ivInitializationVector.
  ///
  /// In en, this message translates to:
  /// **'IV (Initialization Vector)'**
  String get ivInitializationVector;

  /// No description provided for @joinedDate.
  ///
  /// In en, this message translates to:
  /// **'Joined Date'**
  String get joinedDate;

  /// No description provided for @keepPrice.
  ///
  /// In en, this message translates to:
  /// **'Keep the price'**
  String get keepPrice;

  /// No description provided for @keyEncoding.
  ///
  /// In en, this message translates to:
  /// **'Key Encoding'**
  String get keyEncoding;

  /// No description provided for @keySize.
  ///
  /// In en, this message translates to:
  /// **'Key Size'**
  String get keySize;

  /// No description provided for @label.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get label;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7Days;

  /// No description provided for @lastAudit.
  ///
  /// In en, this message translates to:
  /// **'Last Audit'**
  String get lastAudit;

  /// No description provided for @lastMessage.
  ///
  /// In en, this message translates to:
  /// **'Last message'**
  String get lastMessage;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get lastUpdated;

  /// No description provided for @latestBuildNumber.
  ///
  /// In en, this message translates to:
  /// **'Latest build number'**
  String get latestBuildNumber;

  /// No description provided for @latestVersionName.
  ///
  /// In en, this message translates to:
  /// **'Latest version name'**
  String get latestVersionName;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @laundryMachine.
  ///
  /// In en, this message translates to:
  /// **'Laundry Machine'**
  String get laundryMachine;

  /// No description provided for @laundryMachines.
  ///
  /// In en, this message translates to:
  /// **'Laundry Machines (comma separated)'**
  String get laundryMachines;

  /// No description provided for @laundrySlotMinutes.
  ///
  /// In en, this message translates to:
  /// **'Laundry Slot (minutes)'**
  String get laundrySlotMinutes;

  /// No description provided for @ledger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get ledger;

  /// No description provided for @ledgerIsBalanced.
  ///
  /// In en, this message translates to:
  /// **'Ledger Is Balanced'**
  String get ledgerIsBalanced;

  /// No description provided for @ledgerIsNotBalanced.
  ///
  /// In en, this message translates to:
  /// **'Ledger Is Not Balanced'**
  String get ledgerIsNotBalanced;

  /// No description provided for @lineChart.
  ///
  /// In en, this message translates to:
  /// **'Line Chart'**
  String get lineChart;

  /// No description provided for @listingFees.
  ///
  /// In en, this message translates to:
  /// **'Listing fees'**
  String get listingFees;

  /// No description provided for @listingReview.
  ///
  /// In en, this message translates to:
  /// **'Listing review'**
  String get listingReview;

  /// No description provided for @loadAverage.
  ///
  /// In en, this message translates to:
  /// **'Load Average'**
  String get loadAverage;

  /// No description provided for @loanMaxYears.
  ///
  /// In en, this message translates to:
  /// **'Loan max years'**
  String get loanMaxYears;

  /// No description provided for @loanRatePercent.
  ///
  /// In en, this message translates to:
  /// **'Loan rate percent'**
  String get loanRatePercent;

  /// No description provided for @logs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logs;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @longRunningQueries.
  ///
  /// In en, this message translates to:
  /// **'Long-running queries'**
  String get longRunningQueries;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @lowestAmount.
  ///
  /// In en, this message translates to:
  /// **'Lowest Amount'**
  String get lowestAmount;

  /// No description provided for @lowestBalance.
  ///
  /// In en, this message translates to:
  /// **'Lowest Balance'**
  String get lowestBalance;

  /// No description provided for @machineName.
  ///
  /// In en, this message translates to:
  /// **'Machine Name'**
  String get machineName;

  /// No description provided for @makingChargePercent.
  ///
  /// In en, this message translates to:
  /// **'Making charge percent'**
  String get makingChargePercent;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @markAsPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as Paid'**
  String get markAsPaid;

  /// No description provided for @markAsResidencyEligible.
  ///
  /// In en, this message translates to:
  /// **'Mark as residency eligible'**
  String get markAsResidencyEligible;

  /// No description provided for @market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get market;

  /// No description provided for @markOwnershipAsVerified.
  ///
  /// In en, this message translates to:
  /// **'Mark ownership as verified'**
  String get markOwnershipAsVerified;

  /// No description provided for @markTheFactsAsCheckedToday.
  ///
  /// In en, this message translates to:
  /// **'Mark the facts as checked today'**
  String get markTheFactsAsCheckedToday;

  /// No description provided for @markThisInvoiceAsFullyPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark this invoice as fully paid?'**
  String get markThisInvoiceAsFullyPaid;

  /// No description provided for @maxDurationMs.
  ///
  /// In en, this message translates to:
  /// **'Max Duration (ms)'**
  String get maxDurationMs;

  /// No description provided for @maximumItem.
  ///
  /// In en, this message translates to:
  /// **'Maximum {item}'**
  String maximumItem(Object item);

  /// No description provided for @maxPrice.
  ///
  /// In en, this message translates to:
  /// **'Max Price'**
  String get maxPrice;

  /// No description provided for @maxPurchase.
  ///
  /// In en, this message translates to:
  /// **'Max purchase'**
  String get maxPurchase;

  /// No description provided for @maxStayDays.
  ///
  /// In en, this message translates to:
  /// **'Max stay days'**
  String get maxStayDays;

  /// No description provided for @mcc.
  ///
  /// In en, this message translates to:
  /// **'MCC'**
  String get mcc;

  /// No description provided for @meal.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get meal;

  /// No description provided for @mealsAndLaundry.
  ///
  /// In en, this message translates to:
  /// **'Meals and Laundry'**
  String get mealsAndLaundry;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @memoryUsage.
  ///
  /// In en, this message translates to:
  /// **'Memory Usage'**
  String get memoryUsage;

  /// No description provided for @merchants.
  ///
  /// In en, this message translates to:
  /// **'Merchants'**
  String get merchants;

  /// No description provided for @messageToSeller.
  ///
  /// In en, this message translates to:
  /// **'Message To Seller'**
  String get messageToSeller;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @minBuildNumber.
  ///
  /// In en, this message translates to:
  /// **'Minimum build number'**
  String get minBuildNumber;

  /// No description provided for @minDownPaymentPercent.
  ///
  /// In en, this message translates to:
  /// **'Min. down payment percent'**
  String get minDownPaymentPercent;

  /// No description provided for @minDurationMs.
  ///
  /// In en, this message translates to:
  /// **'Min Duration (ms)'**
  String get minDurationMs;

  /// No description provided for @minNights.
  ///
  /// In en, this message translates to:
  /// **'Minimum Nights'**
  String get minNights;

  /// No description provided for @minPrice.
  ///
  /// In en, this message translates to:
  /// **'Min Price'**
  String get minPrice;

  /// No description provided for @minPurchase.
  ///
  /// In en, this message translates to:
  /// **'Min purchase'**
  String get minPurchase;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minute;

  /// No description provided for @mismatchedWallets.
  ///
  /// In en, this message translates to:
  /// **'Mismatched Wallets'**
  String get mismatchedWallets;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @modified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get modified;

  /// No description provided for @moduleShape.
  ///
  /// In en, this message translates to:
  /// **'Module shape'**
  String get moduleShape;

  /// No description provided for @moneyIn.
  ///
  /// In en, this message translates to:
  /// **'Money In'**
  String get moneyIn;

  /// No description provided for @moneyOut.
  ///
  /// In en, this message translates to:
  /// **'Money Out'**
  String get moneyOut;

  /// No description provided for @monthCount.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get monthCount;

  /// No description provided for @monthlyRevenue.
  ///
  /// In en, this message translates to:
  /// **'Monthly Revenue'**
  String get monthlyRevenue;

  /// No description provided for @monthlyRevenueDebtPaidPenalty.
  ///
  /// In en, this message translates to:
  /// **'Monthly Revenue (Debt / Paid / Penalty)'**
  String get monthlyRevenueDebtPaidPenalty;

  /// No description provided for @mostAtOnce.
  ///
  /// In en, this message translates to:
  /// **'Most at once'**
  String get mostAtOnce;

  /// No description provided for @mostFailingPaths.
  ///
  /// In en, this message translates to:
  /// **'Most Failing Paths'**
  String get mostFailingPaths;

  /// No description provided for @moveTo.
  ///
  /// In en, this message translates to:
  /// **'Move To'**
  String get moveTo;

  /// No description provided for @nationalCardBack.
  ///
  /// In en, this message translates to:
  /// **'National Card (Back)'**
  String get nationalCardBack;

  /// No description provided for @nationalCardFront.
  ///
  /// In en, this message translates to:
  /// **'National Card (Front)'**
  String get nationalCardFront;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @nationalityMustBeATwoLetterCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Nationality must be a two-letter country code'**
  String get nationalityMustBeATwoLetterCountryCode;

  /// No description provided for @needsChanges.
  ///
  /// In en, this message translates to:
  /// **'Needs Changes'**
  String get needsChanges;

  /// No description provided for @needsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs Review'**
  String get needsReview;

  /// No description provided for @negativeWallets.
  ///
  /// In en, this message translates to:
  /// **'Negative Wallets'**
  String get negativeWallets;

  /// No description provided for @net.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get net;

  /// No description provided for @newBuildOnly.
  ///
  /// In en, this message translates to:
  /// **'New build only'**
  String get newBuildOnly;

  /// No description provided for @newEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get newEntry;

  /// No description provided for @newestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get newestFirst;

  /// No description provided for @newFolder.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get newFolder;

  /// No description provided for @newName.
  ///
  /// In en, this message translates to:
  /// **'New Name'**
  String get newName;

  /// No description provided for @next30Days.
  ///
  /// In en, this message translates to:
  /// **'Next 30 Days'**
  String get next30Days;

  /// No description provided for @nightAudit.
  ///
  /// In en, this message translates to:
  /// **'Night Audit'**
  String get nightAudit;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @noAdsHere.
  ///
  /// In en, this message translates to:
  /// **'No ads here'**
  String get noAdsHere;

  /// No description provided for @noApiTokensYet.
  ///
  /// In en, this message translates to:
  /// **'No API tokens yet'**
  String get noApiTokensYet;

  /// No description provided for @noGoldOrdersYet.
  ///
  /// In en, this message translates to:
  /// **'No gold orders yet'**
  String get noGoldOrdersYet;

  /// No description provided for @noIdentitiesHere.
  ///
  /// In en, this message translates to:
  /// **'No identities here'**
  String get noIdentitiesHere;

  /// No description provided for @noListingsHere.
  ///
  /// In en, this message translates to:
  /// **'No listings here'**
  String get noListingsHere;

  /// No description provided for @noMerchantSelected.
  ///
  /// In en, this message translates to:
  /// **'No Merchant Selected'**
  String get noMerchantSelected;

  /// No description provided for @noOpenReports.
  ///
  /// In en, this message translates to:
  /// **'No open reports'**
  String get noOpenReports;

  /// No description provided for @noPlacesWaitingForReview.
  ///
  /// In en, this message translates to:
  /// **'No places waiting for review'**
  String get noPlacesWaitingForReview;

  /// No description provided for @noProfilesHere.
  ///
  /// In en, this message translates to:
  /// **'No profiles here'**
  String get noProfilesHere;

  /// No description provided for @noRequestsHere.
  ///
  /// In en, this message translates to:
  /// **'No requests here'**
  String get noRequestsHere;

  /// No description provided for @noRows.
  ///
  /// In en, this message translates to:
  /// **'No rows'**
  String get noRows;

  /// No description provided for @noRowsMatchTheFilter.
  ///
  /// In en, this message translates to:
  /// **'No rows match the filter.'**
  String get noRowsMatchTheFilter;

  /// No description provided for @noShows.
  ///
  /// In en, this message translates to:
  /// **'No Shows'**
  String get noShows;

  /// No description provided for @noStructure.
  ///
  /// In en, this message translates to:
  /// **'No structure'**
  String get noStructure;

  /// No description provided for @noTables.
  ///
  /// In en, this message translates to:
  /// **'No tables'**
  String get noTables;

  /// No description provided for @noTableSelected.
  ///
  /// In en, this message translates to:
  /// **'No table selected'**
  String get noTableSelected;

  /// No description provided for @notUploaded.
  ///
  /// In en, this message translates to:
  /// **'Not Uploaded'**
  String get notUploaded;

  /// No description provided for @occupied.
  ///
  /// In en, this message translates to:
  /// **'Occupied'**
  String get occupied;

  /// No description provided for @oldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get oldestFirst;

  /// No description provided for @onePerLine.
  ///
  /// In en, this message translates to:
  /// **'One per line'**
  String get onePerLine;

  /// No description provided for @onlyErrors.
  ///
  /// In en, this message translates to:
  /// **'Only Errors'**
  String get onlyErrors;

  /// No description provided for @onlyExceptions.
  ///
  /// In en, this message translates to:
  /// **'Only Exceptions'**
  String get onlyExceptions;

  /// No description provided for @openAgain.
  ///
  /// In en, this message translates to:
  /// **'Open again'**
  String get openAgain;

  /// No description provided for @openingPrice.
  ///
  /// In en, this message translates to:
  /// **'Opening Price'**
  String get openingPrice;

  /// No description provided for @operatingSystem.
  ///
  /// In en, this message translates to:
  /// **'Operating System'**
  String get operatingSystem;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @organization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get organization;

  /// No description provided for @organizationInfo.
  ///
  /// In en, this message translates to:
  /// **'Organization Info'**
  String get organizationInfo;

  /// No description provided for @organizations.
  ///
  /// In en, this message translates to:
  /// **'Organizations'**
  String get organizations;

  /// No description provided for @osMetrics.
  ///
  /// In en, this message translates to:
  /// **'OS Metrics'**
  String get osMetrics;

  /// No description provided for @otpCode.
  ///
  /// In en, this message translates to:
  /// **'OTP Code'**
  String get otpCode;

  /// No description provided for @otpIsValid.
  ///
  /// In en, this message translates to:
  /// **'OTP is valid'**
  String get otpIsValid;

  /// No description provided for @otpLength.
  ///
  /// In en, this message translates to:
  /// **'OTP Length'**
  String get otpLength;

  /// No description provided for @otpTools.
  ///
  /// In en, this message translates to:
  /// **'OTP Tools'**
  String get otpTools;

  /// No description provided for @output.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get output;

  /// No description provided for @overdueInvoices.
  ///
  /// In en, this message translates to:
  /// **'Overdue Invoices'**
  String get overdueInvoices;

  /// No description provided for @ownerAllPermissions.
  ///
  /// In en, this message translates to:
  /// **'Owner — all permissions'**
  String get ownerAllPermissions;

  /// No description provided for @ownerPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Owner Phone Number'**
  String get ownerPhoneNumber;

  /// No description provided for @padding.
  ///
  /// In en, this message translates to:
  /// **'Padding'**
  String get padding;

  /// No description provided for @paidPaymentsByType.
  ///
  /// In en, this message translates to:
  /// **'Paid Payments By Type'**
  String get paidPaymentsByType;

  /// No description provided for @parkingReport.
  ///
  /// In en, this message translates to:
  /// **'Parking Report'**
  String get parkingReport;

  /// No description provided for @passport.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get passport;

  /// No description provided for @passportNumber.
  ///
  /// In en, this message translates to:
  /// **'Passport Number'**
  String get passportNumber;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordMinLength;

  /// No description provided for @path.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get path;

  /// No description provided for @pathContains.
  ///
  /// In en, this message translates to:
  /// **'Path Contains'**
  String get pathContains;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @paymentsAndSettlements.
  ///
  /// In en, this message translates to:
  /// **'Payments & settlements'**
  String get paymentsAndSettlements;

  /// No description provided for @paymentsByStatus.
  ///
  /// In en, this message translates to:
  /// **'Payments By Status'**
  String get paymentsByStatus;

  /// No description provided for @pendingVerification.
  ///
  /// In en, this message translates to:
  /// **'Pending Verification'**
  String get pendingVerification;

  /// No description provided for @percent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get percent;

  /// No description provided for @phoneNumberOrNationalCode.
  ///
  /// In en, this message translates to:
  /// **'Phone number or national code'**
  String get phoneNumberOrNationalCode;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @photosAreSuitable.
  ///
  /// In en, this message translates to:
  /// **'Photos are suitable'**
  String get photosAreSuitable;

  /// No description provided for @pickATableToBrowseOrOpenQuery.
  ///
  /// In en, this message translates to:
  /// **'Pick a table from the left to browse and edit its data, or open the Query tab.'**
  String get pickATableToBrowseOrOpenQuery;

  /// No description provided for @pinAmounts.
  ///
  /// In en, this message translates to:
  /// **'PIN amounts'**
  String get pinAmounts;

  /// No description provided for @pinMatchesTheAddress.
  ///
  /// In en, this message translates to:
  /// **'The pin matches the address'**
  String get pinMatchesTheAddress;

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get place;

  /// No description provided for @placeApprovals.
  ///
  /// In en, this message translates to:
  /// **'Place approvals'**
  String get placeApprovals;

  /// No description provided for @placeCategories.
  ///
  /// In en, this message translates to:
  /// **'Place categories'**
  String get placeCategories;

  /// No description provided for @planDorm.
  ///
  /// In en, this message translates to:
  /// **'Dorm and boarding house'**
  String get planDorm;

  /// No description provided for @planDormDescription.
  ///
  /// In en, this message translates to:
  /// **'For student dorms and boarding houses'**
  String get planDormDescription;

  /// No description provided for @planEverything.
  ///
  /// In en, this message translates to:
  /// **'Every system'**
  String get planEverything;

  /// No description provided for @planEverythingDescription.
  ///
  /// In en, this message translates to:
  /// **'Hotel, dorm and staff'**
  String get planEverythingDescription;

  /// No description provided for @planFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features shown on the website (one per line)'**
  String get planFeatures;

  /// No description provided for @planFullDorm.
  ///
  /// In en, this message translates to:
  /// **'Complete dorm'**
  String get planFullDorm;

  /// No description provided for @planFullDormDescription.
  ///
  /// In en, this message translates to:
  /// **'Dorm with staff'**
  String get planFullDormDescription;

  /// No description provided for @planFullHotel.
  ///
  /// In en, this message translates to:
  /// **'Complete hotel'**
  String get planFullHotel;

  /// No description provided for @planFullHotelDescription.
  ///
  /// In en, this message translates to:
  /// **'Hotel with staff'**
  String get planFullHotelDescription;

  /// No description provided for @planHotelDescription.
  ///
  /// In en, this message translates to:
  /// **'For hotels, apartment hotels and guest houses'**
  String get planHotelDescription;

  /// No description provided for @planLimits.
  ///
  /// In en, this message translates to:
  /// **'Limits (empty = unlimited, 0 = none)'**
  String get planLimits;

  /// No description provided for @planStaffDescription.
  ///
  /// In en, this message translates to:
  /// **'Shifts, tasks and maintenance requests'**
  String get planStaffDescription;

  /// No description provided for @platformCommission.
  ///
  /// In en, this message translates to:
  /// **'Platform commission'**
  String get platformCommission;

  /// No description provided for @platformOverview.
  ///
  /// In en, this message translates to:
  /// **'Platform overview'**
  String get platformOverview;

  /// No description provided for @player.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get player;

  /// No description provided for @playerSportProfiles.
  ///
  /// In en, this message translates to:
  /// **'Player sport profiles'**
  String get playerSportProfiles;

  /// No description provided for @pleaseEnterSomeInputText.
  ///
  /// In en, this message translates to:
  /// **'Please enter some input text.'**
  String get pleaseEnterSomeInputText;

  /// No description provided for @pnApiTester.
  ///
  /// In en, this message translates to:
  /// **'Pn API Tester'**
  String get pnApiTester;

  /// No description provided for @previewNotAvailableForThisFileType.
  ///
  /// In en, this message translates to:
  /// **'Preview not available for this file type'**
  String get previewNotAvailableForThisFileType;

  /// No description provided for @priceHistory.
  ///
  /// In en, this message translates to:
  /// **'Price History'**
  String get priceHistory;

  /// No description provided for @priceLimit.
  ///
  /// In en, this message translates to:
  /// **'Price limit'**
  String get priceLimit;

  /// No description provided for @priceNight.
  ///
  /// In en, this message translates to:
  /// **'Price / Night'**
  String get priceNight;

  /// No description provided for @pricePercent.
  ///
  /// In en, this message translates to:
  /// **'Price Change (%)'**
  String get pricePercent;

  /// No description provided for @pricePerPeriod.
  ///
  /// In en, this message translates to:
  /// **'Price per period (empty = not sold)'**
  String get pricePerPeriod;

  /// No description provided for @primarySport.
  ///
  /// In en, this message translates to:
  /// **'Main sport'**
  String get primarySport;

  /// No description provided for @printedAgreement.
  ///
  /// In en, this message translates to:
  /// **'Printed agreement'**
  String get printedAgreement;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @processUptime.
  ///
  /// In en, this message translates to:
  /// **'Process Uptime'**
  String get processUptime;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @profileReview.
  ///
  /// In en, this message translates to:
  /// **'Profile review'**
  String get profileReview;

  /// No description provided for @providerAccount.
  ///
  /// In en, this message translates to:
  /// **'Provider account'**
  String get providerAccount;

  /// No description provided for @providerBalances.
  ///
  /// In en, this message translates to:
  /// **'Provider balances'**
  String get providerBalances;

  /// No description provided for @providerTransactions.
  ///
  /// In en, this message translates to:
  /// **'Provider transactions'**
  String get providerTransactions;

  /// No description provided for @purpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get purpose;

  /// No description provided for @quarter.
  ///
  /// In en, this message translates to:
  /// **'Quarter'**
  String get quarter;

  /// No description provided for @query.
  ///
  /// In en, this message translates to:
  /// **'Query'**
  String get query;

  /// No description provided for @queryString.
  ///
  /// In en, this message translates to:
  /// **'Query String'**
  String get queryString;

  /// No description provided for @quietZone.
  ///
  /// In en, this message translates to:
  /// **'Quiet zone'**
  String get quietZone;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @rates.
  ///
  /// In en, this message translates to:
  /// **'Rates'**
  String get rates;

  /// No description provided for @ratesAndCalendar.
  ///
  /// In en, this message translates to:
  /// **'Rates and Calendar'**
  String get ratesAndCalendar;

  /// No description provided for @readAUsersVerificationStatusAndMerchants.
  ///
  /// In en, this message translates to:
  /// **'Read a user\'s verification status and merchants.'**
  String get readAUsersVerificationStatusAndMerchants;

  /// No description provided for @reasonForRejectingItem.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejecting {item}'**
  String reasonForRejectingItem(Object item);

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @receiver.
  ///
  /// In en, this message translates to:
  /// **'Receiver'**
  String get receiver;

  /// No description provided for @recentContracts.
  ///
  /// In en, this message translates to:
  /// **'Recent Contracts'**
  String get recentContracts;

  /// No description provided for @recentlyJoined.
  ///
  /// In en, this message translates to:
  /// **'Recently Joined'**
  String get recentlyJoined;

  /// No description provided for @recentlyOnboardedMerchants.
  ///
  /// In en, this message translates to:
  /// **'Recently Onboarded Merchants'**
  String get recentlyOnboardedMerchants;

  /// No description provided for @recentRowsSelected.
  ///
  /// In en, this message translates to:
  /// **'Recent rows (selected)'**
  String get recentRowsSelected;

  /// No description provided for @recordSettlement.
  ///
  /// In en, this message translates to:
  /// **'Record settlement'**
  String get recordSettlement;

  /// No description provided for @refreshTables.
  ///
  /// In en, this message translates to:
  /// **'Refresh tables'**
  String get refreshTables;

  /// No description provided for @refunds.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get refunds;

  /// No description provided for @regions.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get regions;

  /// No description provided for @registerAMerchantForAFullyVerifiedUser.
  ///
  /// In en, this message translates to:
  /// **'Register a merchant for a fully verified user.'**
  String get registerAMerchantForAFullyVerifiedUser;

  /// No description provided for @rejectDocuments.
  ///
  /// In en, this message translates to:
  /// **'Reject Documents'**
  String get rejectDocuments;

  /// No description provided for @relation.
  ///
  /// In en, this message translates to:
  /// **'Relation'**
  String get relation;

  /// No description provided for @reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload;

  /// No description provided for @removeResidencyEligible.
  ///
  /// In en, this message translates to:
  /// **'Remove residency eligible'**
  String get removeResidencyEligible;

  /// No description provided for @removeVerifiedOwnership.
  ///
  /// In en, this message translates to:
  /// **'Remove verified ownership'**
  String get removeVerifiedOwnership;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @representative.
  ///
  /// In en, this message translates to:
  /// **'Representative'**
  String get representative;

  /// No description provided for @requestBody.
  ///
  /// In en, this message translates to:
  /// **'Request Body'**
  String get requestBody;

  /// No description provided for @requester.
  ///
  /// In en, this message translates to:
  /// **'Requester'**
  String get requester;

  /// No description provided for @requestHeaders.
  ///
  /// In en, this message translates to:
  /// **'Request Headers'**
  String get requestHeaders;

  /// No description provided for @requestSettlement.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawal'**
  String get requestSettlement;

  /// No description provided for @requestsResponseDurationTrend.
  ///
  /// In en, this message translates to:
  /// **'Requests & Response Duration Trend'**
  String get requestsResponseDurationTrend;

  /// No description provided for @reserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get reserved;

  /// No description provided for @resolveAFullAddressFromA10DigitPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Resolve a full address from a 10-digit postal code.'**
  String get resolveAFullAddressFromA10DigitPostalCode;

  /// No description provided for @response.
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get response;

  /// No description provided for @responseBody.
  ///
  /// In en, this message translates to:
  /// **'Response Body'**
  String get responseBody;

  /// No description provided for @responseHeaders.
  ///
  /// In en, this message translates to:
  /// **'Response Headers'**
  String get responseHeaders;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @reviewNote.
  ///
  /// In en, this message translates to:
  /// **'Review Note'**
  String get reviewNote;

  /// No description provided for @revokeApiToken.
  ///
  /// In en, this message translates to:
  /// **'Revoke API token'**
  String get revokeApiToken;

  /// No description provided for @roles.
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get roles;

  /// No description provided for @round.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get round;

  /// No description provided for @rowCountsPerTable.
  ///
  /// In en, this message translates to:
  /// **'Row counts per table'**
  String get rowCountsPerTable;

  /// No description provided for @rowDetails.
  ///
  /// In en, this message translates to:
  /// **'Row details'**
  String get rowDetails;

  /// No description provided for @rowsPerPage.
  ///
  /// In en, this message translates to:
  /// **'Rows per page'**
  String get rowsPerPage;

  /// No description provided for @run.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get run;

  /// No description provided for @scopes.
  ///
  /// In en, this message translates to:
  /// **'Scopes'**
  String get scopes;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @scoreFormatHint.
  ///
  /// In en, this message translates to:
  /// **'Each set as A-B, separated by spaces; empty clears the result.'**
  String get scoreFormatHint;

  /// No description provided for @searchTables.
  ///
  /// In en, this message translates to:
  /// **'Search tables'**
  String get searchTables;

  /// No description provided for @secondSignatory.
  ///
  /// In en, this message translates to:
  /// **'Second Signatory'**
  String get secondSignatory;

  /// No description provided for @secretKey.
  ///
  /// In en, this message translates to:
  /// **'Secret Key'**
  String get secretKey;

  /// No description provided for @selectATableToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Select a table to get started'**
  String get selectATableToGetStarted;

  /// No description provided for @sellerMobile.
  ///
  /// In en, this message translates to:
  /// **'Seller Mobile'**
  String get sellerMobile;

  /// No description provided for @sellers.
  ///
  /// In en, this message translates to:
  /// **'Sellers'**
  String get sellers;

  /// No description provided for @sender.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get sender;

  /// No description provided for @senderOrReceiver.
  ///
  /// In en, this message translates to:
  /// **'Sender Or Receiver'**
  String get senderOrReceiver;

  /// No description provided for @sentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent at'**
  String get sentAt;

  /// No description provided for @settlements.
  ///
  /// In en, this message translates to:
  /// **'Settlements'**
  String get settlements;

  /// No description provided for @signatoryName.
  ///
  /// In en, this message translates to:
  /// **'Signatory Name'**
  String get signatoryName;

  /// No description provided for @signature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get signature;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @skippedRows.
  ///
  /// In en, this message translates to:
  /// **'Skipped rows'**
  String get skippedRows;

  /// No description provided for @slowestPaths.
  ///
  /// In en, this message translates to:
  /// **'Slowest Paths'**
  String get slowestPaths;

  /// No description provided for @slowestRequests.
  ///
  /// In en, this message translates to:
  /// **'Slowest Requests'**
  String get slowestRequests;

  /// No description provided for @slug.
  ///
  /// In en, this message translates to:
  /// **'Slug'**
  String get slug;

  /// No description provided for @smsPanel.
  ///
  /// In en, this message translates to:
  /// **'SMS panel'**
  String get smsPanel;

  /// No description provided for @snippets.
  ///
  /// In en, this message translates to:
  /// **'Snippets'**
  String get snippets;

  /// No description provided for @social.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get social;

  /// No description provided for @socialMedia.
  ///
  /// In en, this message translates to:
  /// **'Social Media'**
  String get socialMedia;

  /// No description provided for @sourcesAreNotRespondingShowingPricesFetchedAt.
  ///
  /// In en, this message translates to:
  /// **'Sources are not responding. Showing prices fetched at {time}.'**
  String sourcesAreNotRespondingShowingPricesFetchedAt(Object time);

  /// No description provided for @specialties.
  ///
  /// In en, this message translates to:
  /// **'Specialties'**
  String get specialties;

  /// No description provided for @splitInvoice.
  ///
  /// In en, this message translates to:
  /// **'Split into installments'**
  String get splitInvoice;

  /// No description provided for @sqlEditor.
  ///
  /// In en, this message translates to:
  /// **'SQL Editor'**
  String get sqlEditor;

  /// No description provided for @sqlQuery.
  ///
  /// In en, this message translates to:
  /// **'SQL Query'**
  String get sqlQuery;

  /// No description provided for @stackTrace.
  ///
  /// In en, this message translates to:
  /// **'Stack Trace'**
  String get stackTrace;

  /// No description provided for @stayTaxPerNight.
  ///
  /// In en, this message translates to:
  /// **'Stay tax per night'**
  String get stayTaxPerNight;

  /// No description provided for @storeTypes.
  ///
  /// In en, this message translates to:
  /// **'Store Types'**
  String get storeTypes;

  /// No description provided for @structure.
  ///
  /// In en, this message translates to:
  /// **'Structure'**
  String get structure;

  /// No description provided for @subAdmin.
  ///
  /// In en, this message translates to:
  /// **'Sub Admin'**
  String get subAdmin;

  /// No description provided for @subscriptionPlan.
  ///
  /// In en, this message translates to:
  /// **'Subscription Plan'**
  String get subscriptionPlan;

  /// No description provided for @subscriptionRevenue30Days.
  ///
  /// In en, this message translates to:
  /// **'Subscription revenue (30 days)'**
  String get subscriptionRevenue30Days;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get subtitle;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @successErrorDistribution.
  ///
  /// In en, this message translates to:
  /// **'Success / Error Distribution'**
  String get successErrorDistribution;

  /// No description provided for @successfulPayments.
  ///
  /// In en, this message translates to:
  /// **'Successful Payments'**
  String get successfulPayments;

  /// No description provided for @supportPassword.
  ///
  /// In en, this message translates to:
  /// **'Support Password'**
  String get supportPassword;

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get suspend;

  /// No description provided for @swap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swap;

  /// No description provided for @systems.
  ///
  /// In en, this message translates to:
  /// **'Systems'**
  String get systems;

  /// No description provided for @systemUptime.
  ///
  /// In en, this message translates to:
  /// **'System Uptime'**
  String get systemUptime;

  /// No description provided for @systemWallets.
  ///
  /// In en, this message translates to:
  /// **'System Wallets'**
  String get systemWallets;

  /// No description provided for @tableSizes.
  ///
  /// In en, this message translates to:
  /// **'Table sizes'**
  String get tableSizes;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @tapTheMenuToPickATable.
  ///
  /// In en, this message translates to:
  /// **'Tap the menu to pick a table, or open the Query tab.'**
  String get tapTheMenuToPickATable;

  /// No description provided for @tasksAndRequests.
  ///
  /// In en, this message translates to:
  /// **'Tasks and Requests'**
  String get tasksAndRequests;

  /// No description provided for @taxpayerRequests.
  ///
  /// In en, this message translates to:
  /// **'Taxpayer Requests'**
  String get taxpayerRequests;

  /// No description provided for @tenant.
  ///
  /// In en, this message translates to:
  /// **'Tenant'**
  String get tenant;

  /// No description provided for @terminalId.
  ///
  /// In en, this message translates to:
  /// **'Terminal ID'**
  String get terminalId;

  /// No description provided for @textSpacing.
  ///
  /// In en, this message translates to:
  /// **'Text spacing'**
  String get textSpacing;

  /// No description provided for @theBalanceIsCorrect.
  ///
  /// In en, this message translates to:
  /// **'The balance is correct'**
  String get theBalanceIsCorrect;

  /// No description provided for @theBalanceIsSetToTheSumOfTheTransactions.
  ///
  /// In en, this message translates to:
  /// **'The balance is set to the sum of the transactions.'**
  String get theBalanceIsSetToTheSumOfTheTransactions;

  /// No description provided for @theDifferenceIsRecordedAgainstTheCounterpartyThisBalanceStaysTheSame.
  ///
  /// In en, this message translates to:
  /// **'The difference is recorded against the counterparty; this balance stays the same.'**
  String get theDifferenceIsRecordedAgainstTheCounterpartyThisBalanceStaysTheSame;

  /// No description provided for @theSumOfAllWalletBalancesMustBeZero.
  ///
  /// In en, this message translates to:
  /// **'The sum of all wallet balances must be zero.'**
  String get theSumOfAllWalletBalancesMustBeZero;

  /// No description provided for @theTransactionsAreCorrect.
  ///
  /// In en, this message translates to:
  /// **'The transactions are correct'**
  String get theTransactionsAreCorrect;

  /// No description provided for @thisAdWillBeShownBetweenItsDates.
  ///
  /// In en, this message translates to:
  /// **'This ad will be shown between its dates.'**
  String get thisAdWillBeShownBetweenItsDates;

  /// No description provided for @thisFolderIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get thisFolderIsEmpty;

  /// No description provided for @thisIdentityWillBeVerified.
  ///
  /// In en, this message translates to:
  /// **'This identity will be verified.'**
  String get thisIdentityWillBeVerified;

  /// No description provided for @thisListingWillBeShownToEveryone.
  ///
  /// In en, this message translates to:
  /// **'This listing will be shown to everyone.'**
  String get thisListingWillBeShownToEveryone;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @thisPlaceWillBeShownToEveryone.
  ///
  /// In en, this message translates to:
  /// **'This place will be shown to everyone'**
  String get thisPlaceWillBeShownToEveryone;

  /// No description provided for @thisPlaceWillStayHidden.
  ///
  /// In en, this message translates to:
  /// **'This place will stay hidden'**
  String get thisPlaceWillStayHidden;

  /// No description provided for @thisProfileWillBeShownToEveryone.
  ///
  /// In en, this message translates to:
  /// **'This profile will be shown to everyone.'**
  String get thisProfileWillBeShownToEveryone;

  /// No description provided for @thisTableIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This table is empty.'**
  String get thisTableIsEmpty;

  /// No description provided for @timezone.
  ///
  /// In en, this message translates to:
  /// **'Timezone'**
  String get timezone;

  /// No description provided for @timeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get timeZone;

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @toBirthDate.
  ///
  /// In en, this message translates to:
  /// **'To Birth Date'**
  String get toBirthDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get toDate;

  /// No description provided for @tokenPrefix.
  ///
  /// In en, this message translates to:
  /// **'Token prefix'**
  String get tokenPrefix;

  /// No description provided for @topMerchantsByTerminalCount.
  ///
  /// In en, this message translates to:
  /// **'Top Merchants (by terminal count)'**
  String get topMerchantsByTerminalCount;

  /// No description provided for @topUpAmounts.
  ///
  /// In en, this message translates to:
  /// **'Top-up amounts'**
  String get topUpAmounts;

  /// No description provided for @totalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total balance'**
  String get totalBalance;

  /// No description provided for @totalDebt.
  ///
  /// In en, this message translates to:
  /// **'Total Debt'**
  String get totalDebt;

  /// No description provided for @totalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid'**
  String get totalPaid;

  /// No description provided for @totalPenalty.
  ///
  /// In en, this message translates to:
  /// **'Total Penalty'**
  String get totalPenalty;

  /// No description provided for @totalRemaining.
  ///
  /// In en, this message translates to:
  /// **'Total Remaining'**
  String get totalRemaining;

  /// No description provided for @totalRequests.
  ///
  /// In en, this message translates to:
  /// **'Total Requests'**
  String get totalRequests;

  /// No description provided for @totalResults.
  ///
  /// In en, this message translates to:
  /// **'Total Results'**
  String get totalResults;

  /// No description provided for @tournament.
  ///
  /// In en, this message translates to:
  /// **'Tournament'**
  String get tournament;

  /// No description provided for @traceId.
  ///
  /// In en, this message translates to:
  /// **'Trace Id'**
  String get traceId;

  /// No description provided for @tradeLimits.
  ///
  /// In en, this message translates to:
  /// **'Trade limits'**
  String get tradeLimits;

  /// No description provided for @transactionDetails.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get transactionDetails;

  /// No description provided for @transactionsByMethod.
  ///
  /// In en, this message translates to:
  /// **'Transactions by Method'**
  String get transactionsByMethod;

  /// No description provided for @transactionsByStatus.
  ///
  /// In en, this message translates to:
  /// **'Transactions by Status'**
  String get transactionsByStatus;

  /// No description provided for @transactionVolume.
  ///
  /// In en, this message translates to:
  /// **'Transaction Volume'**
  String get transactionVolume;

  /// No description provided for @transferBed.
  ///
  /// In en, this message translates to:
  /// **'Move to another bed'**
  String get transferBed;

  /// No description provided for @transferFunds.
  ///
  /// In en, this message translates to:
  /// **'Transfer Funds'**
  String get transferFunds;

  /// No description provided for @trialDays.
  ///
  /// In en, this message translates to:
  /// **'Free trial days'**
  String get trialDays;

  /// No description provided for @truncated.
  ///
  /// In en, this message translates to:
  /// **'Truncated'**
  String get truncated;

  /// No description provided for @unassignedTerminals.
  ///
  /// In en, this message translates to:
  /// **'Unassigned Terminals'**
  String get unassignedTerminals;

  /// No description provided for @unitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get unitPrice;

  /// No description provided for @unpublish.
  ///
  /// In en, this message translates to:
  /// **'Unpublish'**
  String get unpublish;

  /// No description provided for @unsupportedAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Unsupported algorithm'**
  String get unsupportedAlgorithm;

  /// No description provided for @up.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get up;

  /// No description provided for @upgradeOrRenewOnWebsite.
  ///
  /// In en, this message translates to:
  /// **'Upgrade, renew or add systems on the website'**
  String get upgradeOrRenewOnWebsite;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @useOutputAsInput.
  ///
  /// In en, this message translates to:
  /// **'Use output as input'**
  String get useOutputAsInput;

  /// No description provided for @userDocuments.
  ///
  /// In en, this message translates to:
  /// **'User Documents'**
  String get userDocuments;

  /// No description provided for @userEmail.
  ///
  /// In en, this message translates to:
  /// **'User Email'**
  String get userEmail;

  /// No description provided for @userNameOrPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Username or phone number'**
  String get userNameOrPhoneNumber;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @userWallets.
  ///
  /// In en, this message translates to:
  /// **'User Wallets'**
  String get userWallets;

  /// No description provided for @vatPercent.
  ///
  /// In en, this message translates to:
  /// **'VAT percent'**
  String get vatPercent;

  /// No description provided for @venues.
  ///
  /// In en, this message translates to:
  /// **'Venues'**
  String get venues;

  /// No description provided for @verificationStatus.
  ///
  /// In en, this message translates to:
  /// **'Verification Status'**
  String get verificationStatus;

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOtp;

  /// No description provided for @videoAvailable.
  ///
  /// In en, this message translates to:
  /// **'Video available'**
  String get videoAvailable;

  /// No description provided for @viewTransactions.
  ///
  /// In en, this message translates to:
  /// **'View Transactions'**
  String get viewTransactions;

  /// No description provided for @violationReports.
  ///
  /// In en, this message translates to:
  /// **'Violation reports'**
  String get violationReports;

  /// No description provided for @visaRule.
  ///
  /// In en, this message translates to:
  /// **'Visa rule'**
  String get visaRule;

  /// No description provided for @visaRules.
  ///
  /// In en, this message translates to:
  /// **'Visa rules'**
  String get visaRules;

  /// No description provided for @walletCharges.
  ///
  /// In en, this message translates to:
  /// **'Wallet Charges'**
  String get walletCharges;

  /// No description provided for @wallets.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get wallets;

  /// No description provided for @walletTransactions.
  ///
  /// In en, this message translates to:
  /// **'Wallet Transactions'**
  String get walletTransactions;

  /// No description provided for @weekdays.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get weekdays;

  /// No description provided for @whatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsApp;

  /// No description provided for @withoutOrganization.
  ///
  /// In en, this message translates to:
  /// **'Without organization'**
  String get withoutOrganization;

  /// No description provided for @writeAnAnswer.
  ///
  /// In en, this message translates to:
  /// **'Write an answer'**
  String get writeAnAnswer;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @youDoNotHaveAccessToThisPanel.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this panel'**
  String get youDoNotHaveAccessToThisPanel;

  /// No description provided for @aBankGuaranteeCoversThePaymentsUntilHandover.
  ///
  /// In en, this message translates to:
  /// **'A bank guarantee covers your payments until handover; if the project stops, the bank pays them back.'**
  String get aBankGuaranteeCoversThePaymentsUntilHandover;

  /// No description provided for @aBankGuaranteeForYourShare.
  ///
  /// In en, this message translates to:
  /// **'A bank guarantee for your share'**
  String get aBankGuaranteeForYourShare;

  /// No description provided for @aBankOrBrokerTellsYouHowMuchYouCanBorrowBeforeYouOffer.
  ///
  /// In en, this message translates to:
  /// **'A bank or broker tells you how much you can borrow before you offer.'**
  String get aBankOrBrokerTellsYouHowMuchYouCanBorrowBeforeYouOffer;

  /// No description provided for @aBedroomsTypeOfArea.
  ///
  /// In en, this message translates to:
  /// **'A {bedrooms}-bedroom {type} of {area}.'**
  String aBedroomsTypeOfArea(String bedrooms, String type, String area);

  /// No description provided for @aboutDate.
  ///
  /// In en, this message translates to:
  /// **'About {date}'**
  String aboutDate(String date);

  /// No description provided for @aboutFortyFiveMinutesWithTheAgent.
  ///
  /// In en, this message translates to:
  /// **'About 45 minutes with the agent'**
  String get aboutFortyFiveMinutesWithTheAgent;

  /// No description provided for @aboutTheAverageOfTheArea.
  ///
  /// In en, this message translates to:
  /// **'About the average of the area'**
  String get aboutTheAverageOfTheArea;

  /// No description provided for @aboutTheBusiness.
  ///
  /// In en, this message translates to:
  /// **'About the business'**
  String get aboutTheBusiness;

  /// No description provided for @aboutTheTenancy.
  ///
  /// In en, this message translates to:
  /// **'About the tenancy'**
  String get aboutTheTenancy;

  /// No description provided for @aboutTheWork.
  ///
  /// In en, this message translates to:
  /// **'About the work'**
  String get aboutTheWork;

  /// No description provided for @aboutThisHome.
  ///
  /// In en, this message translates to:
  /// **'About this home'**
  String get aboutThisHome;

  /// No description provided for @aboutThisProperty.
  ///
  /// In en, this message translates to:
  /// **'About this property'**
  String get aboutThisProperty;

  /// No description provided for @aboutViews.
  ///
  /// In en, this message translates to:
  /// **'About {count} views'**
  String aboutViews(String count);

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get aboutYou;

  /// No description provided for @aboveTheMarket.
  ///
  /// In en, this message translates to:
  /// **'Above the market'**
  String get aboveTheMarket;

  /// No description provided for @aBuyer.
  ///
  /// In en, this message translates to:
  /// **'A buyer'**
  String get aBuyer;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @acceptAmount.
  ///
  /// In en, this message translates to:
  /// **'Accept {amount}'**
  String acceptAmount(String amount);

  /// No description provided for @acceptTheNewDate.
  ///
  /// In en, this message translates to:
  /// **'Accept the new date'**
  String get acceptTheNewDate;

  /// No description provided for @acceptThisPrice.
  ///
  /// In en, this message translates to:
  /// **'Accept this price?'**
  String get acceptThisPrice;

  /// No description provided for @accuracyOfTheListing.
  ///
  /// In en, this message translates to:
  /// **'Accuracy of the listing'**
  String get accuracyOfTheListing;

  /// No description provided for @aConditionOfTheContractIsNotMet.
  ///
  /// In en, this message translates to:
  /// **'A condition of the contract is not met'**
  String get aConditionOfTheContractIsNotMet;

  /// No description provided for @activeListings.
  ///
  /// In en, this message translates to:
  /// **'Active listings'**
  String get activeListings;

  /// No description provided for @activeListingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active listings'**
  String activeListingsCount(String count);

  /// No description provided for @activeListingsOfLimit.
  ///
  /// In en, this message translates to:
  /// **'{active} of {limit} active listings'**
  String activeListingsOfLimit(String active, String limit);

  /// No description provided for @activeSince.
  ///
  /// In en, this message translates to:
  /// **'Active since {date}'**
  String activeSince(String date);

  /// No description provided for @activeUntil.
  ///
  /// In en, this message translates to:
  /// **'Active until {date}'**
  String activeUntil(String date);

  /// No description provided for @ad.
  ///
  /// In en, this message translates to:
  /// **'Ad'**
  String get ad;

  /// No description provided for @add360PhotosSoBuyersCanWalkThrough.
  ///
  /// In en, this message translates to:
  /// **'Add 360° photos so buyers can walk through'**
  String get add360PhotosSoBuyersCanWalkThrough;

  /// No description provided for @addAFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Add a floor plan'**
  String get addAFloorPlan;

  /// No description provided for @addAMaterial.
  ///
  /// In en, this message translates to:
  /// **'Add a material'**
  String get addAMaterial;

  /// No description provided for @addAPayment.
  ///
  /// In en, this message translates to:
  /// **'Add a payment'**
  String get addAPayment;

  /// No description provided for @addAPlace.
  ///
  /// In en, this message translates to:
  /// **'Add a place'**
  String get addAPlace;

  /// No description provided for @addAProperty.
  ///
  /// In en, this message translates to:
  /// **'Add a property'**
  String get addAProperty;

  /// No description provided for @addAScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Add a screenshot'**
  String get addAScreenshot;

  /// No description provided for @addAStage.
  ///
  /// In en, this message translates to:
  /// **'Add a stage'**
  String get addAStage;

  /// No description provided for @addAThirdProperty.
  ///
  /// In en, this message translates to:
  /// **'Add a third property'**
  String get addAThirdProperty;

  /// No description provided for @addAtLeastOneMaterial.
  ///
  /// In en, this message translates to:
  /// **'Add at least one material.'**
  String get addAtLeastOneMaterial;

  /// No description provided for @addAVideoOr360Photos.
  ///
  /// In en, this message translates to:
  /// **'Add a video or 360° photos'**
  String get addAVideoOr360Photos;

  /// No description provided for @addMorePhotos.
  ///
  /// In en, this message translates to:
  /// **'Add more photos'**
  String get addMorePhotos;

  /// No description provided for @addPhotosOrAVideo.
  ///
  /// In en, this message translates to:
  /// **'Add photos or a video'**
  String get addPhotosOrAVideo;

  /// No description provided for @addYourMaterialsToYourStoreToShareTheirDailyPrice.
  ///
  /// In en, this message translates to:
  /// **'Add your materials to your store to share their daily price.'**
  String get addYourMaterialsToYourStoreToShareTheirDailyPrice;

  /// No description provided for @addYourName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get addYourName;

  /// No description provided for @addYourPropertiesToFollowTheirValue.
  ///
  /// In en, this message translates to:
  /// **'Add your properties to follow their value'**
  String get addYourPropertiesToFollowTheirValue;

  /// No description provided for @addYourResumePdf.
  ///
  /// In en, this message translates to:
  /// **'Add your resume (PDF)'**
  String get addYourResumePdf;

  /// No description provided for @aDealStartsWhenAnOfferOrARentApplicationIsAccepted.
  ///
  /// In en, this message translates to:
  /// **'A deal starts when an offer or a rent application is accepted.'**
  String get aDealStartsWhenAnOfferOrARentApplicationIsAccepted;

  /// No description provided for @aDepositTakesThePropertyOffTheMarket.
  ///
  /// In en, this message translates to:
  /// **'A deposit takes the property off the market.'**
  String get aDepositTakesThePropertyOffTheMarket;

  /// No description provided for @adults.
  ///
  /// In en, this message translates to:
  /// **'Adults'**
  String get adults;

  /// No description provided for @advertiseOnAtlas.
  ///
  /// In en, this message translates to:
  /// **'Advertise on Atlas'**
  String get advertiseOnAtlas;

  /// No description provided for @advisors.
  ///
  /// In en, this message translates to:
  /// **'Advisors'**
  String get advisors;

  /// No description provided for @agency.
  ///
  /// In en, this message translates to:
  /// **'Agency'**
  String get agency;

  /// No description provided for @agent.
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get agent;

  /// No description provided for @agentOrAgency.
  ///
  /// In en, this message translates to:
  /// **'Agent or agency'**
  String get agentOrAgency;

  /// No description provided for @agentRepliesVisitRemindersAndContractStatus.
  ///
  /// In en, this message translates to:
  /// **'Agent replies, visit reminders and contract status'**
  String get agentRepliesVisitRemindersAndContractStatus;

  /// No description provided for @agents.
  ///
  /// In en, this message translates to:
  /// **'Agents'**
  String get agents;

  /// No description provided for @agentsAndAgencies.
  ///
  /// In en, this message translates to:
  /// **'Agents and agencies'**
  String get agentsAndAgencies;

  /// No description provided for @agentsAndSellersSeeThisName.
  ///
  /// In en, this message translates to:
  /// **'Agents and sellers see this name.'**
  String get agentsAndSellersSeeThisName;

  /// No description provided for @agentsManageTheirListingsAndLeadsAndThoseOfTheirBranch.
  ///
  /// In en, this message translates to:
  /// **'Agents manage their listings and leads, and those of their branch.'**
  String get agentsManageTheirListingsAndLeadsAndThoseOfTheirBranch;

  /// No description provided for @aGoodTitle.
  ///
  /// In en, this message translates to:
  /// **'A good title'**
  String get aGoodTitle;

  /// No description provided for @agreedPrice.
  ///
  /// In en, this message translates to:
  /// **'Agreed price: {price}'**
  String agreedPrice(String price);

  /// No description provided for @agreeOnANewDateWithTheContractorTheNewDateIsSavedOnlyAfterYouAccept.
  ///
  /// In en, this message translates to:
  /// **'Agree on a new date with the contractor. The new date is saved only after you accept it.'**
  String get agreeOnANewDateWithTheContractorTheNewDateIsSavedOnlyAfterYouAccept;

  /// No description provided for @aGuest.
  ///
  /// In en, this message translates to:
  /// **'A guest'**
  String get aGuest;

  /// No description provided for @aHomeToLiveIn.
  ///
  /// In en, this message translates to:
  /// **'A home to live in'**
  String get aHomeToLiveIn;

  /// No description provided for @aLawyerApprovedThisContractOn.
  ///
  /// In en, this message translates to:
  /// **'A lawyer approved this contract on {date}.'**
  String aLawyerApprovedThisContractOn(String date);

  /// No description provided for @aLawyerChecksTheTitleDebtsAndTheContractBeforeYouSign.
  ///
  /// In en, this message translates to:
  /// **'A lawyer checks the title, debts and the contract before you sign.'**
  String get aLawyerChecksTheTitleDebtsAndTheContractBeforeYouSign;

  /// No description provided for @aLawyerChecksTheTitleDeed.
  ///
  /// In en, this message translates to:
  /// **'A lawyer checks the title deed'**
  String get aLawyerChecksTheTitleDeed;

  /// No description provided for @aLawyerChecksTheTitleDeedAndDebtsOfTheProperty.
  ///
  /// In en, this message translates to:
  /// **'A lawyer checks the title deed and the debts of the property.'**
  String get aLawyerChecksTheTitleDeedAndDebtsOfTheProperty;

  /// No description provided for @aLeadIsAnyoneWhoMessagedAskedForAVisitSawThePhoneOrMadeAnOffer.
  ///
  /// In en, this message translates to:
  /// **'A lead is anyone who messaged, asked for a visit, saw the phone or made an offer. It goes to the agent of that listing.'**
  String get aLeadIsAnyoneWhoMessagedAskedForAVisitSawThePhoneOrMadeAnOffer;

  /// No description provided for @alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alert;

  /// No description provided for @alertIsOn.
  ///
  /// In en, this message translates to:
  /// **'Alert is on'**
  String get alertIsOn;

  /// No description provided for @alertOff.
  ///
  /// In en, this message translates to:
  /// **'Alert off'**
  String get alertOff;

  /// No description provided for @alertOn.
  ///
  /// In en, this message translates to:
  /// **'Alert on'**
  String get alertOn;

  /// No description provided for @aListingCanHaveAtMost60Files.
  ///
  /// In en, this message translates to:
  /// **'A listing can have at most 60 files.'**
  String get aListingCanHaveAtMost60Files;

  /// No description provided for @aLiveVideoCallFromAnyCountry.
  ///
  /// In en, this message translates to:
  /// **'A live video call from any country'**
  String get aLiveVideoCallFromAnyCountry;

  /// No description provided for @allAgents.
  ///
  /// In en, this message translates to:
  /// **'All agents'**
  String get allAgents;

  /// No description provided for @allBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get allBranches;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @allFiguresAreEstimatesAndNotInvestmentAdvice.
  ///
  /// In en, this message translates to:
  /// **'All figures are estimates and not investment advice.'**
  String get allFiguresAreEstimatesAndNotInvestmentAdvice;

  /// No description provided for @allFilters.
  ///
  /// In en, this message translates to:
  /// **'All filters'**
  String get allFilters;

  /// No description provided for @allMyVisits.
  ///
  /// In en, this message translates to:
  /// **'All my visits'**
  String get allMyVisits;

  /// No description provided for @allOf.
  ///
  /// In en, this message translates to:
  /// **'All of {place}'**
  String allOf(String place);

  /// No description provided for @allowCameraAndLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow camera and location'**
  String get allowCameraAndLocation;

  /// No description provided for @allPhotosCount.
  ///
  /// In en, this message translates to:
  /// **'All {count} photos'**
  String allPhotosCount(int count);

  /// No description provided for @allResultsFor.
  ///
  /// In en, this message translates to:
  /// **'All results for “{query}”'**
  String allResultsFor(String query);

  /// No description provided for @allServices.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get allServices;

  /// No description provided for @allSettings.
  ///
  /// In en, this message translates to:
  /// **'All settings'**
  String get allSettings;

  /// No description provided for @allTimesOfThisDayAreBooked.
  ///
  /// In en, this message translates to:
  /// **'All times of this day are booked.'**
  String get allTimesOfThisDayAreBooked;

  /// No description provided for @alreadySoldOrRented.
  ///
  /// In en, this message translates to:
  /// **'Already sold or rented'**
  String get alreadySoldOrRented;

  /// No description provided for @aMonth.
  ///
  /// In en, this message translates to:
  /// **'a month'**
  String get aMonth;

  /// No description provided for @amountComesBack.
  ///
  /// In en, this message translates to:
  /// **'{amount} comes back to you.'**
  String amountComesBack(String amount);

  /// No description provided for @amountFor30Days.
  ///
  /// In en, this message translates to:
  /// **'{amount} for 30 days'**
  String amountFor30Days(String amount);

  /// No description provided for @amountIn.
  ///
  /// In en, this message translates to:
  /// **'Amount in {currency}'**
  String amountIn(String currency);

  /// No description provided for @amountLessThanTheFirstPrice.
  ///
  /// In en, this message translates to:
  /// **'{amount} less than the first price'**
  String amountLessThanTheFirstPrice(String amount);

  /// No description provided for @amountPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} / month'**
  String amountPerMonth(String amount);

  /// No description provided for @amountPerNight.
  ///
  /// In en, this message translates to:
  /// **'{amount} a night'**
  String amountPerNight(String amount);

  /// No description provided for @amountToReserveToday.
  ///
  /// In en, this message translates to:
  /// **'{amount} to reserve today'**
  String amountToReserveToday(String amount);

  /// No description provided for @aMoveOfRoomsOnFromFloorToFloor.
  ///
  /// In en, this message translates to:
  /// **'A move of {rooms} rooms on {day}, from floor {from} to floor {to}.'**
  String aMoveOfRoomsOnFromFloorToFloor(int rooms, String day, int from, int to);

  /// No description provided for @anEmployerWhoAsksYouForMoneyBreaksTheRulesReportIt.
  ///
  /// In en, this message translates to:
  /// **'An employer who asks you for money breaks the rules. Report it.'**
  String get anEmployerWhoAsksYouForMoneyBreaksTheRulesReportIt;

  /// No description provided for @anImmigrationLawyerChecksThePropertyAndFilesYourResidency.
  ///
  /// In en, this message translates to:
  /// **'An immigration lawyer checks the property and files your residency.'**
  String get anImmigrationLawyerChecksThePropertyAndFilesYourResidency;

  /// No description provided for @annualFees.
  ///
  /// In en, this message translates to:
  /// **'Annual fees'**
  String get annualFees;

  /// No description provided for @anOfferIsNotBindingUntilAReservationContractIsSignedAndNoMoneyMoves.
  ///
  /// In en, this message translates to:
  /// **'An offer is not binding until a reservation contract is signed, and no money moves.'**
  String get anOfferIsNotBindingUntilAReservationContractIsSignedAndNoMoneyMoves;

  /// No description provided for @anOfferWasSent.
  ///
  /// In en, this message translates to:
  /// **'An offer was sent'**
  String get anOfferWasSent;

  /// No description provided for @anotherAmount.
  ///
  /// In en, this message translates to:
  /// **'Another amount'**
  String get anotherAmount;

  /// No description provided for @anotherReason.
  ///
  /// In en, this message translates to:
  /// **'Another reason'**
  String get anotherReason;

  /// No description provided for @answerBefore.
  ///
  /// In en, this message translates to:
  /// **'Answer before {time}'**
  String answerBefore(String time);

  /// No description provided for @answerBy.
  ///
  /// In en, this message translates to:
  /// **'Answer by {time}'**
  String answerBy(String time);

  /// No description provided for @answered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get answered;

  /// No description provided for @answerName.
  ///
  /// In en, this message translates to:
  /// **'Answer {name}'**
  String answerName(String name);

  /// No description provided for @answerOfTheHost.
  ///
  /// In en, this message translates to:
  /// **'Answer of the host'**
  String get answerOfTheHost;

  /// No description provided for @answersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} answers'**
  String answersCount(String count);

  /// No description provided for @answersInAbout.
  ///
  /// In en, this message translates to:
  /// **'Answers in about {time}'**
  String answersInAbout(String time);

  /// No description provided for @answersOfTheSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Answers of the suppliers'**
  String get answersOfTheSuppliers;

  /// No description provided for @answerTheOfferOfName.
  ///
  /// In en, this message translates to:
  /// **'Answer the offer of {name}'**
  String answerTheOfferOfName(String name);

  /// No description provided for @anythingTheMoversShouldKnow.
  ///
  /// In en, this message translates to:
  /// **'Anything the movers should know'**
  String get anythingTheMoversShouldKnow;

  /// No description provided for @apartmentVillaHouse.
  ///
  /// In en, this message translates to:
  /// **'Apartment, villa, house'**
  String get apartmentVillaHouse;

  /// No description provided for @aPlotOfLandOf.
  ///
  /// In en, this message translates to:
  /// **'A plot of land of {area}.'**
  String aPlotOfLandOf(String area);

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @applicants.
  ///
  /// In en, this message translates to:
  /// **'Applicants'**
  String get applicants;

  /// No description provided for @applicantsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No applicants yet} =1{1 applicant} other{{count} applicants}}'**
  String applicantsCount(int count);

  /// No description provided for @applyForThisJob.
  ///
  /// In en, this message translates to:
  /// **'Apply for this job'**
  String get applyForThisJob;

  /// No description provided for @applyingIsAlwaysFree.
  ///
  /// In en, this message translates to:
  /// **'Applying is always free'**
  String get applyingIsAlwaysFree;

  /// No description provided for @applyToRent.
  ///
  /// In en, this message translates to:
  /// **'Apply to rent'**
  String get applyToRent;

  /// No description provided for @approvedOn.
  ///
  /// In en, this message translates to:
  /// **'Approved on {date}'**
  String approvedOn(String date);

  /// No description provided for @approximateLocation.
  ///
  /// In en, this message translates to:
  /// **'Approximate location'**
  String get approximateLocation;

  /// No description provided for @aPriceBuyersFindFair.
  ///
  /// In en, this message translates to:
  /// **'A price buyers find fair'**
  String get aPriceBuyersFindFair;

  /// No description provided for @aProfessionalProfileGivesYouAPublicPageBadgeAndYourOwnPanel.
  ///
  /// In en, this message translates to:
  /// **'A professional profile gives you a public page, a badge and your own panel.'**
  String get aProfessionalProfileGivesYouAPublicPageBadgeAndYourOwnPanel;

  /// No description provided for @aProjectWithManyUnitsIsPostedFromTheDeveloperPanel.
  ///
  /// In en, this message translates to:
  /// **'A project with many units is posted from the developer panel.'**
  String get aProjectWithManyUnitsIsPostedFromTheDeveloperPanel;

  /// No description provided for @areaAveragePerSquareMeter.
  ///
  /// In en, this message translates to:
  /// **'Area average: {price} per m²'**
  String areaAveragePerSquareMeter(String price);

  /// No description provided for @areaGrowth.
  ///
  /// In en, this message translates to:
  /// **'Area growth'**
  String get areaGrowth;

  /// No description provided for @areaInSquareFeet.
  ///
  /// In en, this message translates to:
  /// **'{area} sq ft'**
  String areaInSquareFeet(String area);

  /// No description provided for @areaInSquareMeters.
  ///
  /// In en, this message translates to:
  /// **'{area} m²'**
  String areaInSquareMeters(String area);

  /// No description provided for @areaM2.
  ///
  /// In en, this message translates to:
  /// **'Area (m²)'**
  String get areaM2;

  /// No description provided for @areaUnit.
  ///
  /// In en, this message translates to:
  /// **'Area unit'**
  String get areaUnit;

  /// No description provided for @aRepairerWasChosen.
  ///
  /// In en, this message translates to:
  /// **'A repairer was chosen'**
  String get aRepairerWasChosen;

  /// No description provided for @areYouAnAgencyBuilderContractorSupplierOrServiceExpertMakeAProfessionalProfile.
  ///
  /// In en, this message translates to:
  /// **'Are you an agency, builder, contractor, supplier or service expert? Make a professional profile.'**
  String get areYouAnAgencyBuilderContractorSupplierOrServiceExpertMakeAProfessionalProfile;

  /// No description provided for @aroundMeWithTheCamera.
  ///
  /// In en, this message translates to:
  /// **'Around me with the camera'**
  String get aroundMeWithTheCamera;

  /// No description provided for @aSecondWayToSignInKeepsYourAccountSafe.
  ///
  /// In en, this message translates to:
  /// **'A second way to sign in keeps your account safe.'**
  String get aSecondWayToSignInKeepsYourAccountSafe;

  /// No description provided for @ask.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get ask;

  /// No description provided for @askALawyer.
  ///
  /// In en, this message translates to:
  /// **'Ask a lawyer'**
  String get askALawyer;

  /// No description provided for @askedForAVisit.
  ///
  /// In en, this message translates to:
  /// **'Asked for a visit'**
  String get askedForAVisit;

  /// No description provided for @askForAdvice.
  ///
  /// In en, this message translates to:
  /// **'Ask for advice'**
  String get askForAdvice;

  /// No description provided for @askForPricesWithAListOfMaterials.
  ///
  /// In en, this message translates to:
  /// **'Ask for prices with a list of materials'**
  String get askForPricesWithAListOfMaterials;

  /// No description provided for @askingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price'**
  String get askingPrice;

  /// No description provided for @asksForMoneyOrLooksLikeAScam.
  ///
  /// In en, this message translates to:
  /// **'Asks for money or looks like a scam'**
  String get asksForMoneyOrLooksLikeAScam;

  /// No description provided for @askTheAgentForAnotherTime.
  ///
  /// In en, this message translates to:
  /// **'Ask the agent for another time'**
  String get askTheAgentForAnotherTime;

  /// No description provided for @askTheDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Ask the developer'**
  String get askTheDeveloper;

  /// No description provided for @askTheHostAboutCancelling.
  ///
  /// In en, this message translates to:
  /// **'Ask the host about cancelling.'**
  String get askTheHostAboutCancelling;

  /// No description provided for @asSoonAsPossible.
  ///
  /// In en, this message translates to:
  /// **'As soon as possible'**
  String get asSoonAsPossible;

  /// No description provided for @atlas.
  ///
  /// In en, this message translates to:
  /// **'Atlas'**
  String get atlas;

  /// No description provided for @atlasDoesNotHoldTheMoneyOfTheProjectYouPayTheContractorDirectly.
  ///
  /// In en, this message translates to:
  /// **'Atlas does not hold the money of the project. You pay the contractor directly.'**
  String get atlasDoesNotHoldTheMoneyOfTheProjectYouPayTheContractorDirectly;

  /// No description provided for @atlasDoesNotMoveTheMoneyOfADealBuyerAndSellerPayEachOtherDirectly.
  ///
  /// In en, this message translates to:
  /// **'Atlas does not move the money of a deal. Buyer and seller pay each other directly.'**
  String get atlasDoesNotMoveTheMoneyOfADealBuyerAndSellerPayEachOtherDirectly;

  /// No description provided for @atlasIntroducesYouForFreeAndTakesNoMoneyFromYourDeal.
  ///
  /// In en, this message translates to:
  /// **'Atlas introduces you for free and takes no money from your deal.'**
  String get atlasIntroducesYouForFreeAndTakesNoMoneyFromYourDeal;

  /// No description provided for @atlasNeverAsksYouToPayADepositBeforeAVisitStopTalkingToThisAdvertiser.
  ///
  /// In en, this message translates to:
  /// **'Atlas never asks you to pay a deposit before a visit. Stop talking to this advertiser.'**
  String get atlasNeverAsksYouToPayADepositBeforeAVisitStopTalkingToThisAdvertiser;

  /// No description provided for @atlasSuggestedPrice.
  ///
  /// In en, this message translates to:
  /// **'Atlas suggested price'**
  String get atlasSuggestedPrice;

  /// No description provided for @atlasSuggestsARangeTheDecisionIsYours.
  ///
  /// In en, this message translates to:
  /// **'Atlas suggests a range; the decision is yours.'**
  String get atlasSuggestsARangeTheDecisionIsYours;

  /// No description provided for @atlasSupport.
  ///
  /// In en, this message translates to:
  /// **'Atlas support'**
  String get atlasSupport;

  /// No description provided for @atLeast5PhotosAreNeeded.
  ///
  /// In en, this message translates to:
  /// **'At least 5 photos are needed.'**
  String get atLeast5PhotosAreNeeded;

  /// No description provided for @atMostFivePros.
  ///
  /// In en, this message translates to:
  /// **'You can ask at most 5 pros.'**
  String get atMostFivePros;

  /// No description provided for @attach.
  ///
  /// In en, this message translates to:
  /// **'Attach'**
  String get attach;

  /// No description provided for @atTheEndOfTheTenancyAfterTheConditionReport.
  ///
  /// In en, this message translates to:
  /// **'At the end of the tenancy, after the condition report'**
  String get atTheEndOfTheTenancyAfterTheConditionReport;

  /// No description provided for @automaticPayment.
  ///
  /// In en, this message translates to:
  /// **'Automatic payment'**
  String get automaticPayment;

  /// No description provided for @automaticPhotoCheck.
  ///
  /// In en, this message translates to:
  /// **'Automatic photo check'**
  String get automaticPhotoCheck;

  /// No description provided for @availableNow.
  ///
  /// In en, this message translates to:
  /// **'Available now'**
  String get availableNow;

  /// No description provided for @aValuerTellsYouWhatTheHomeIsWorthForTheBankOrForYou.
  ///
  /// In en, this message translates to:
  /// **'A valuer tells you what the home is worth, for the bank or for you.'**
  String get aValuerTellsYouWhatTheHomeIsWorthForTheBankOrForYou;

  /// No description provided for @averageAnswerTime.
  ///
  /// In en, this message translates to:
  /// **'Average answer time'**
  String get averageAnswerTime;

  /// No description provided for @averageMatch.
  ///
  /// In en, this message translates to:
  /// **'Average match'**
  String get averageMatch;

  /// No description provided for @averageOfTheArea.
  ///
  /// In en, this message translates to:
  /// **'Average of the area'**
  String get averageOfTheArea;

  /// No description provided for @averagePriceIn.
  ///
  /// In en, this message translates to:
  /// **'Average price in {place}'**
  String averagePriceIn(String place);

  /// No description provided for @averagePricePerSquareMeter.
  ///
  /// In en, this message translates to:
  /// **'Average price per m²'**
  String get averagePricePerSquareMeter;

  /// No description provided for @averageRentIn.
  ///
  /// In en, this message translates to:
  /// **'Average rent in {place}'**
  String averageRentIn(String place);

  /// No description provided for @aYear.
  ///
  /// In en, this message translates to:
  /// **'a year'**
  String get aYear;

  /// No description provided for @backToResults.
  ///
  /// In en, this message translates to:
  /// **'Back to results'**
  String get backToResults;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @backToTheListing.
  ///
  /// In en, this message translates to:
  /// **'Back to the listing'**
  String get backToTheListing;

  /// No description provided for @backToTheMap.
  ///
  /// In en, this message translates to:
  /// **'Back to the map'**
  String get backToTheMap;

  /// No description provided for @bag.
  ///
  /// In en, this message translates to:
  /// **'bag'**
  String get bag;

  /// No description provided for @balanceAfterTopUp.
  ///
  /// In en, this message translates to:
  /// **'Balance after top-up'**
  String get balanceAfterTopUp;

  /// No description provided for @balanceIs.
  ///
  /// In en, this message translates to:
  /// **'Balance: {amount}'**
  String balanceIs(String amount);

  /// No description provided for @bankGuarantee.
  ///
  /// In en, this message translates to:
  /// **'Bank guarantee'**
  String get bankGuarantee;

  /// No description provided for @bankLoan.
  ///
  /// In en, this message translates to:
  /// **'Bank loan'**
  String get bankLoan;

  /// No description provided for @barOfRebar.
  ///
  /// In en, this message translates to:
  /// **'bar'**
  String get barOfRebar;

  /// No description provided for @basedOnListingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Based on 1 listing} other{Based on {count} listings}}'**
  String basedOnListingsCount(int count);

  /// No description provided for @basedOnSimilarListings.
  ///
  /// In en, this message translates to:
  /// **'Based on {count} similar listings'**
  String basedOnSimilarListings(String count);

  /// No description provided for @basedOnYourRecentSearchesSavesAndVisits.
  ///
  /// In en, this message translates to:
  /// **'Based on your recent searches, saves and visits'**
  String get basedOnYourRecentSearchesSavesAndVisits;

  /// No description provided for @bathrooms.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get bathrooms;

  /// No description provided for @bathroomsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bath} other{{count} baths}}'**
  String bathroomsCount(int count);

  /// No description provided for @bathroomsOrMore.
  ///
  /// In en, this message translates to:
  /// **'{count}+ baths'**
  String bathroomsOrMore(String count);

  /// No description provided for @becameAnOrder.
  ///
  /// In en, this message translates to:
  /// **'Became an order'**
  String get becameAnOrder;

  /// No description provided for @bedrooms.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms'**
  String get bedrooms;

  /// No description provided for @bedroomsAndBathrooms.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms · bathrooms'**
  String get bedroomsAndBathrooms;

  /// No description provided for @bedroomsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bed} other{{count} beds}}'**
  String bedroomsCount(int count);

  /// No description provided for @bedroomsOrMore.
  ///
  /// In en, this message translates to:
  /// **'{count}+ beds'**
  String bedroomsOrMore(String count);

  /// No description provided for @behindSchedule.
  ///
  /// In en, this message translates to:
  /// **'Behind schedule'**
  String get behindSchedule;

  /// No description provided for @belowFiveStars.
  ///
  /// In en, this message translates to:
  /// **'Below 5 stars'**
  String get belowFiveStars;

  /// No description provided for @belowTheMarket.
  ///
  /// In en, this message translates to:
  /// **'Below the market'**
  String get belowTheMarket;

  /// No description provided for @bookAgain.
  ///
  /// In en, this message translates to:
  /// **'Book again'**
  String get bookAgain;

  /// No description provided for @bookAVisit.
  ///
  /// In en, this message translates to:
  /// **'Book a visit'**
  String get bookAVisit;

  /// No description provided for @booked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get booked;

  /// No description provided for @bookFor.
  ///
  /// In en, this message translates to:
  /// **'Book for {amount}'**
  String bookFor(String amount);

  /// No description provided for @bookingAccepted.
  ///
  /// In en, this message translates to:
  /// **'Booking accepted'**
  String get bookingAccepted;

  /// No description provided for @bookingCode.
  ///
  /// In en, this message translates to:
  /// **'Booking code {code}'**
  String bookingCode(String code);

  /// No description provided for @bookingDeclined.
  ///
  /// In en, this message translates to:
  /// **'Booking declined'**
  String get bookingDeclined;

  /// No description provided for @bookOnlineAtAFixedPrice.
  ///
  /// In en, this message translates to:
  /// **'Book online at a fixed price'**
  String get bookOnlineAtAFixedPrice;

  /// No description provided for @bookVisitsForAll.
  ///
  /// In en, this message translates to:
  /// **'Book visits for all'**
  String get bookVisitsForAll;

  /// No description provided for @bookVisitsForBoth.
  ///
  /// In en, this message translates to:
  /// **'Book visits for both'**
  String get bookVisitsForBoth;

  /// No description provided for @bothSidesSeeTheAgreementTheNextStepsStartWithTheLawyers.
  ///
  /// In en, this message translates to:
  /// **'Both sides see the agreement. The next steps start with the lawyers.'**
  String get bothSidesSeeTheAgreementTheNextStepsStartWithTheLawyers;

  /// No description provided for @bothSidesSigned.
  ///
  /// In en, this message translates to:
  /// **'Both sides signed'**
  String get bothSidesSigned;

  /// No description provided for @bothSidesSignTheSaleContract.
  ///
  /// In en, this message translates to:
  /// **'Both sides sign the sale contract.'**
  String get bothSidesSignTheSaleContract;

  /// No description provided for @branches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branches;

  /// No description provided for @branchName.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get branchName;

  /// No description provided for @budgetAmount.
  ///
  /// In en, this message translates to:
  /// **'Budget {amount}'**
  String budgetAmount(String amount);

  /// No description provided for @buildableArea.
  ///
  /// In en, this message translates to:
  /// **'Buildable area'**
  String get buildableArea;

  /// No description provided for @buildableAreaM2.
  ///
  /// In en, this message translates to:
  /// **'Buildable area (m²)'**
  String get buildableAreaM2;

  /// No description provided for @builderOrContractor.
  ///
  /// In en, this message translates to:
  /// **'Builder or contractor'**
  String get builderOrContractor;

  /// No description provided for @buildersAndDevelopers.
  ///
  /// In en, this message translates to:
  /// **'Builders and developers'**
  String get buildersAndDevelopers;

  /// No description provided for @building.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get building;

  /// No description provided for @buildingDensity.
  ///
  /// In en, this message translates to:
  /// **'Building density'**
  String get buildingDensity;

  /// No description provided for @buildingDensityPercent.
  ///
  /// In en, this message translates to:
  /// **'Building density (%)'**
  String get buildingDensityPercent;

  /// No description provided for @buildingMaterials.
  ///
  /// In en, this message translates to:
  /// **'Building materials'**
  String get buildingMaterials;

  /// No description provided for @buildingRenovationAndJointVentures.
  ///
  /// In en, this message translates to:
  /// **'Building, renovation and joint ventures'**
  String get buildingRenovationAndJointVentures;

  /// No description provided for @buildingsAndServices.
  ///
  /// In en, this message translates to:
  /// **'Buildings and services'**
  String get buildingsAndServices;

  /// No description provided for @buildProgress.
  ///
  /// In en, this message translates to:
  /// **'Build progress'**
  String get buildProgress;

  /// No description provided for @builtIn.
  ///
  /// In en, this message translates to:
  /// **'Built in {year}.'**
  String builtIn(String year);

  /// No description provided for @builtPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% built'**
  String builtPercent(String percent);

  /// No description provided for @businessCard.
  ///
  /// In en, this message translates to:
  /// **'Business card'**
  String get businessCard;

  /// No description provided for @businessName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get businessName;

  /// No description provided for @buyAndRent.
  ///
  /// In en, this message translates to:
  /// **'Buy and rent'**
  String get buyAndRent;

  /// No description provided for @buyAProperty.
  ///
  /// In en, this message translates to:
  /// **'Buy a property'**
  String get buyAProperty;

  /// No description provided for @buyAPropertyIn.
  ///
  /// In en, this message translates to:
  /// **'Buy a property in {city}'**
  String buyAPropertyIn(String city);

  /// No description provided for @buyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get buyer;

  /// No description provided for @buyersOffer.
  ///
  /// In en, this message translates to:
  /// **'Buyer\'s offer'**
  String get buyersOffer;

  /// No description provided for @buyersReadItInTheirLanguage.
  ///
  /// In en, this message translates to:
  /// **'Buyers read it in their language.'**
  String get buyersReadItInTheirLanguage;

  /// No description provided for @buyersSearchByTheseFactsSoMakeThemExact.
  ///
  /// In en, this message translates to:
  /// **'Buyers search by these facts, so make them exact.'**
  String get buyersSearchByTheseFactsSoMakeThemExact;

  /// No description provided for @buyersSeeACircleOfAbout300Metres.
  ///
  /// In en, this message translates to:
  /// **'Buyers see a circle of about 300 metres.'**
  String get buyersSeeACircleOfAbout300Metres;

  /// No description provided for @buyersSeeTheAreaAndTheDistancesAndTheExactAddressStaysWithYouUntilYouAgreeOnAVisit.
  ///
  /// In en, this message translates to:
  /// **'Buyers see the area and the distances and the exact address stays with you until you agree on a visit'**
  String get buyersSeeTheAreaAndTheDistancesAndTheExactAddressStaysWithYouUntilYouAgreeOnAVisit;

  /// No description provided for @buyersSeeTheTaxesAndFeesOfThePurchaseWorkedOutFromThePrice.
  ///
  /// In en, this message translates to:
  /// **'Buyers see the taxes and fees of the purchase worked out from the price.'**
  String get buyersSeeTheTaxesAndFeesOfThePurchaseWorkedOutFromThePrice;

  /// No description provided for @buyingCostsAbout5Percent.
  ///
  /// In en, this message translates to:
  /// **'Buying costs, about 5 percent'**
  String get buyingCostsAbout5Percent;

  /// No description provided for @buyingRentingStaysProjectsAndOrdersInOneList.
  ///
  /// In en, this message translates to:
  /// **'Buying, renting, stays, projects and orders in one list'**
  String get buyingRentingStaysProjectsAndOrdersInOneList;

  /// No description provided for @buyInInstallmentsFromTheBuilder.
  ///
  /// In en, this message translates to:
  /// **'Buy in installments from the builder'**
  String get buyInInstallmentsFromTheBuilder;

  /// No description provided for @buyRentAndStayInOnePlace.
  ///
  /// In en, this message translates to:
  /// **'Buy, rent and stay in one place'**
  String get buyRentAndStayInOnePlace;

  /// No description provided for @byAgreement.
  ///
  /// In en, this message translates to:
  /// **'By agreement'**
  String get byAgreement;

  /// No description provided for @byContinuingYouAcceptAtlassAnd.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you accept Atlas\'s {terms} and {privacy}.'**
  String byContinuingYouAcceptAtlassAnd(String terms, String privacy);

  /// No description provided for @byDeveloper.
  ///
  /// In en, this message translates to:
  /// **'By {developer}'**
  String byDeveloper(String developer);

  /// No description provided for @byTheBeach.
  ///
  /// In en, this message translates to:
  /// **'By the beach'**
  String get byTheBeach;

  /// No description provided for @byTheNightForTravellers.
  ///
  /// In en, this message translates to:
  /// **'By the night, for travellers'**
  String get byTheNightForTravellers;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @cameraView.
  ///
  /// In en, this message translates to:
  /// **'Camera view'**
  String get cameraView;

  /// No description provided for @cancelAndRefund.
  ///
  /// In en, this message translates to:
  /// **'Cancel and refund'**
  String get cancelAndRefund;

  /// No description provided for @cancellationRule.
  ///
  /// In en, this message translates to:
  /// **'Cancellation rule'**
  String get cancellationRule;

  /// No description provided for @cancelTheBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel the booking'**
  String get cancelTheBooking;

  /// No description provided for @cancelThePlan.
  ///
  /// In en, this message translates to:
  /// **'Cancel the plan'**
  String get cancelThePlan;

  /// No description provided for @cancelTheVisit.
  ///
  /// In en, this message translates to:
  /// **'Cancel the visit?'**
  String get cancelTheVisit;

  /// No description provided for @canIPayInInstallments.
  ///
  /// In en, this message translates to:
  /// **'Can I pay in installments?'**
  String get canIPayInInstallments;

  /// No description provided for @canWait.
  ///
  /// In en, this message translates to:
  /// **'Can wait'**
  String get canWait;

  /// No description provided for @cardApplePayOrGooglePay.
  ///
  /// In en, this message translates to:
  /// **'Card, Apple Pay or Google Pay'**
  String get cardApplePayOrGooglePay;

  /// No description provided for @cardDetailsGoOnlyToThePaymentPartnerAtlasNeverSeesThem.
  ///
  /// In en, this message translates to:
  /// **'Card details go only to the payment partner; Atlas never sees them.'**
  String get cardDetailsGoOnlyToThePaymentPartnerAtlasNeverSeesThem;

  /// No description provided for @cashNeededOnTheDay.
  ///
  /// In en, this message translates to:
  /// **'Cash needed on the day'**
  String get cashNeededOnTheDay;

  /// No description provided for @chanceOfAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Chance of acceptance'**
  String get chanceOfAcceptance;

  /// No description provided for @changeCountry.
  ///
  /// In en, this message translates to:
  /// **'Change country'**
  String get changeCountry;

  /// No description provided for @changeIn12Months.
  ///
  /// In en, this message translates to:
  /// **'Change in 12 months'**
  String get changeIn12Months;

  /// No description provided for @changeInAYearBasedOnListings.
  ///
  /// In en, this message translates to:
  /// **'{percent} change in a year · based on listed prices'**
  String changeInAYearBasedOnListings(String percent);

  /// No description provided for @changeItAnytimeInSettings.
  ///
  /// In en, this message translates to:
  /// **'Change it anytime in settings.'**
  String get changeItAnytimeInSettings;

  /// No description provided for @changeLanguageAndCountry.
  ///
  /// In en, this message translates to:
  /// **'Change language and country'**
  String get changeLanguageAndCountry;

  /// No description provided for @changePlan.
  ///
  /// In en, this message translates to:
  /// **'Change plan'**
  String get changePlan;

  /// No description provided for @changesNeeded.
  ///
  /// In en, this message translates to:
  /// **'Changes needed'**
  String get changesNeeded;

  /// No description provided for @changeTheDate.
  ///
  /// In en, this message translates to:
  /// **'Change the date'**
  String get changeTheDate;

  /// No description provided for @changeTheDates.
  ///
  /// In en, this message translates to:
  /// **'Change the dates'**
  String get changeTheDates;

  /// No description provided for @changeTheFilters.
  ///
  /// In en, this message translates to:
  /// **'Change the filters'**
  String get changeTheFilters;

  /// No description provided for @changeThePrice.
  ///
  /// In en, this message translates to:
  /// **'Change the price'**
  String get changeThePrice;

  /// No description provided for @changeTheTime.
  ///
  /// In en, this message translates to:
  /// **'Change the time'**
  String get changeTheTime;

  /// No description provided for @chapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// No description provided for @chatWithSupport.
  ///
  /// In en, this message translates to:
  /// **'Chat with support'**
  String get chatWithSupport;

  /// No description provided for @cheaper.
  ///
  /// In en, this message translates to:
  /// **'Cheaper'**
  String get cheaper;

  /// No description provided for @cheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest'**
  String get cheapest;

  /// No description provided for @cheapestFirst.
  ///
  /// In en, this message translates to:
  /// **'Cheapest first'**
  String get cheapestFirst;

  /// No description provided for @checkBeforeSigning.
  ///
  /// In en, this message translates to:
  /// **'Check before signing'**
  String get checkBeforeSigning;

  /// No description provided for @checkEveryRoomWithTheOwnerAndNoteAnyDamage.
  ///
  /// In en, this message translates to:
  /// **'Check every room with the owner and note any damage.'**
  String get checkEveryRoomWithTheOwnerAndNoteAnyDamage;

  /// No description provided for @checkingTheOwnershipKeepsOutFakeAndRepeatedListings.
  ///
  /// In en, this message translates to:
  /// **'Checking the ownership keeps out fake and repeated listings'**
  String get checkingTheOwnershipKeepsOutFakeAndRepeatedListings;

  /// No description provided for @checkTheSpellingOrSearchOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Check the spelling or search on the map.'**
  String get checkTheSpellingOrSearchOnTheMap;

  /// No description provided for @checkYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get checkYourEmail;

  /// No description provided for @checkYourInternetConnectionAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get checkYourInternetConnectionAndTryAgain;

  /// No description provided for @children.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get children;

  /// No description provided for @chooseACity.
  ///
  /// In en, this message translates to:
  /// **'Choose a city'**
  String get chooseACity;

  /// No description provided for @chooseAConversation.
  ///
  /// In en, this message translates to:
  /// **'Choose a conversation'**
  String get chooseAConversation;

  /// No description provided for @chooseAFreeUnit.
  ///
  /// In en, this message translates to:
  /// **'Choose a free unit'**
  String get chooseAFreeUnit;

  /// No description provided for @chooseAllThatApply.
  ///
  /// In en, this message translates to:
  /// **'Choose all that apply'**
  String get chooseAllThatApply;

  /// No description provided for @chooseAndStartWith.
  ///
  /// In en, this message translates to:
  /// **'Choose and start with {name}'**
  String chooseAndStartWith(String name);

  /// No description provided for @chooseAnOffer.
  ///
  /// In en, this message translates to:
  /// **'Choose an offer'**
  String get chooseAnOffer;

  /// No description provided for @chooseAReason.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason.'**
  String get chooseAReason;

  /// No description provided for @chooseAsManyAsYouLikeYourHomePageAndProfessionalProfileAreBuiltFromThem.
  ///
  /// In en, this message translates to:
  /// **'Choose as many as you like. Your home page and professional profile are built from them.'**
  String get chooseAsManyAsYouLikeYourHomePageAndProfessionalProfileAreBuiltFromThem;

  /// No description provided for @chooseATime.
  ///
  /// In en, this message translates to:
  /// **'Choose a time'**
  String get chooseATime;

  /// No description provided for @chooseAtLeastOne.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one'**
  String get chooseAtLeastOne;

  /// No description provided for @chooseAtLeastOneProToAsk.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one pro to ask.'**
  String get chooseAtLeastOneProToAsk;

  /// No description provided for @chooseAtLeastOneSupplier.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one supplier.'**
  String get chooseAtLeastOneSupplier;

  /// No description provided for @chooseAtLeastOneWorkArea.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one work area.'**
  String get chooseAtLeastOneWorkArea;

  /// No description provided for @chooseAUnit.
  ///
  /// In en, this message translates to:
  /// **'Choose a unit'**
  String get chooseAUnit;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get chooseFile;

  /// No description provided for @chooseHowToPublish.
  ///
  /// In en, this message translates to:
  /// **'Choose how to publish'**
  String get chooseHowToPublish;

  /// No description provided for @chooseTheCity.
  ///
  /// In en, this message translates to:
  /// **'Choose the city.'**
  String get chooseTheCity;

  /// No description provided for @chooseTheDate.
  ///
  /// In en, this message translates to:
  /// **'Choose the date'**
  String get chooseTheDate;

  /// No description provided for @chooseWhereFromAndWhereTo.
  ///
  /// In en, this message translates to:
  /// **'Choose where from and where to.'**
  String get chooseWhereFromAndWhereTo;

  /// No description provided for @chooseWhereTheProblemIs.
  ///
  /// In en, this message translates to:
  /// **'Choose where the problem is.'**
  String get chooseWhereTheProblemIs;

  /// No description provided for @chooseYourCityFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose your city first, in the settings.'**
  String get chooseYourCityFirst;

  /// No description provided for @chooseYourLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseYourLanguage;

  /// No description provided for @chooseYourNights.
  ///
  /// In en, this message translates to:
  /// **'Choose your nights'**
  String get chooseYourNights;

  /// No description provided for @chooseYourOwnLanguageAndCountry.
  ///
  /// In en, this message translates to:
  /// **'Choose your own language and country'**
  String get chooseYourOwnLanguageAndCountry;

  /// No description provided for @chosen.
  ///
  /// In en, this message translates to:
  /// **'Chosen'**
  String get chosen;

  /// No description provided for @citiesServed.
  ///
  /// In en, this message translates to:
  /// **'Cities served'**
  String get citiesServed;

  /// No description provided for @citiesYouLike.
  ///
  /// In en, this message translates to:
  /// **'Cities you like'**
  String get citiesYouLike;

  /// No description provided for @cityAndDistrict.
  ///
  /// In en, this message translates to:
  /// **'City and district'**
  String get cityAndDistrict;

  /// No description provided for @cityDistrictProjectOrListingCode.
  ///
  /// In en, this message translates to:
  /// **'City, district, project or listing code'**
  String get cityDistrictProjectOrListingCode;

  /// No description provided for @cityTax.
  ///
  /// In en, this message translates to:
  /// **'City tax'**
  String get cityTax;

  /// No description provided for @cleaningAndMoving.
  ///
  /// In en, this message translates to:
  /// **'Cleaning and moving'**
  String get cleaningAndMoving;

  /// No description provided for @cleanliness.
  ///
  /// In en, this message translates to:
  /// **'Cleanliness'**
  String get cleanliness;

  /// No description provided for @clearanceCertificatesOfTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Clearance certificates of the seller'**
  String get clearanceCertificatesOfTheSeller;

  /// No description provided for @clearTheArea.
  ///
  /// In en, this message translates to:
  /// **'Clear the area'**
  String get clearTheArea;

  /// No description provided for @clearTheFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear the filters'**
  String get clearTheFilters;

  /// No description provided for @clearTheSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear the search'**
  String get clearTheSearch;

  /// No description provided for @clicks.
  ///
  /// In en, this message translates to:
  /// **'Clicks'**
  String get clicks;

  /// No description provided for @clicksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} clicks'**
  String clicksCount(String count);

  /// No description provided for @clientsInYourCitiesAndSpecialtiesCanAskYouForPrices.
  ///
  /// In en, this message translates to:
  /// **'Clients in your cities and specialties can ask you for prices.'**
  String get clientsInYourCitiesAndSpecialtiesCanAskYouForPrices;

  /// No description provided for @closeTheRequest.
  ///
  /// In en, this message translates to:
  /// **'Close the request'**
  String get closeTheRequest;

  /// No description provided for @codeValue.
  ///
  /// In en, this message translates to:
  /// **'Code {code}'**
  String codeValue(String code);

  /// No description provided for @cold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get cold;

  /// No description provided for @comesBackToYou.
  ///
  /// In en, this message translates to:
  /// **'comes back to you'**
  String get comesBackToYou;

  /// No description provided for @commercial.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get commercial;

  /// No description provided for @commercialAndOffice.
  ///
  /// In en, this message translates to:
  /// **'Commercial and office'**
  String get commercialAndOffice;

  /// No description provided for @commonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get commonQuestions;

  /// No description provided for @communication.
  ///
  /// In en, this message translates to:
  /// **'Communication'**
  String get communication;

  /// No description provided for @companyRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Company registration number'**
  String get companyRegistrationNumber;

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare;

  /// No description provided for @compareAreas.
  ///
  /// In en, this message translates to:
  /// **'Compare areas'**
  String get compareAreas;

  /// No description provided for @compareCount.
  ///
  /// In en, this message translates to:
  /// **'Compare ({count})'**
  String compareCount(String count);

  /// No description provided for @comparedWithSimilarListings.
  ///
  /// In en, this message translates to:
  /// **'Compared with {count} similar listings'**
  String comparedWithSimilarListings(String count);

  /// No description provided for @compareProperties.
  ///
  /// In en, this message translates to:
  /// **'Compare properties'**
  String get compareProperties;

  /// No description provided for @compareWithSimilar.
  ///
  /// In en, this message translates to:
  /// **'Compare with similar'**
  String get compareWithSimilar;

  /// No description provided for @completePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent} complete'**
  String completePercent(String percent);

  /// No description provided for @conditions.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get conditions;

  /// No description provided for @conditionsDocumentsAndSteps.
  ///
  /// In en, this message translates to:
  /// **'Conditions, documents and steps'**
  String get conditionsDocumentsAndSteps;

  /// No description provided for @confirmTheDelivery.
  ///
  /// In en, this message translates to:
  /// **'Confirm the delivery'**
  String get confirmTheDelivery;

  /// No description provided for @confirmTheStage.
  ///
  /// In en, this message translates to:
  /// **'Confirm the stage'**
  String get confirmTheStage;

  /// No description provided for @confirmTheVisitOfName.
  ///
  /// In en, this message translates to:
  /// **'Confirm the visit of {name}'**
  String confirmTheVisitOfName(String name);

  /// No description provided for @constructionProgress.
  ///
  /// In en, this message translates to:
  /// **'Construction progress'**
  String get constructionProgress;

  /// No description provided for @contacted.
  ///
  /// In en, this message translates to:
  /// **'Contacted'**
  String get contacted;

  /// No description provided for @contactUsThroughAtlasToArrangeAVisit.
  ///
  /// In en, this message translates to:
  /// **'Contact us through Atlas to arrange a visit.'**
  String get contactUsThroughAtlasToArrangeAVisit;

  /// No description provided for @continueAndPay.
  ///
  /// In en, this message translates to:
  /// **'Continue and pay'**
  String get continueAndPay;

  /// No description provided for @continueBooking.
  ///
  /// In en, this message translates to:
  /// **'Continue booking'**
  String get continueBooking;

  /// No description provided for @continueChooseHowToPublish.
  ///
  /// In en, this message translates to:
  /// **'Continue: choose how to publish'**
  String get continueChooseHowToPublish;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithCount.
  ///
  /// In en, this message translates to:
  /// **'Continue · {count} chosen'**
  String continueWithCount(int count);

  /// No description provided for @contractor.
  ///
  /// In en, this message translates to:
  /// **'Contractor'**
  String get contractor;

  /// No description provided for @contractorChosen.
  ///
  /// In en, this message translates to:
  /// **'Contractor chosen'**
  String get contractorChosen;

  /// No description provided for @contractors.
  ///
  /// In en, this message translates to:
  /// **'Contractors'**
  String get contractors;

  /// No description provided for @contractorsAndEngineers.
  ///
  /// In en, this message translates to:
  /// **'Contractors and engineers'**
  String get contractorsAndEngineers;

  /// No description provided for @contractRegistration.
  ///
  /// In en, this message translates to:
  /// **'Contract registration'**
  String get contractRegistration;

  /// No description provided for @convertedAtTodaysRateTheSellerSetsThePriceIn.
  ///
  /// In en, this message translates to:
  /// **'Converted at today\'s rate. The seller sets the price in {currency}.'**
  String convertedAtTodaysRateTheSellerSetsThePriceIn(String currency);

  /// No description provided for @costAndLoan.
  ///
  /// In en, this message translates to:
  /// **'Cost and loan'**
  String get costAndLoan;

  /// No description provided for @costOfBuying.
  ///
  /// In en, this message translates to:
  /// **'Cost of buying'**
  String get costOfBuying;

  /// No description provided for @costsAMonth.
  ///
  /// In en, this message translates to:
  /// **'Costs a month'**
  String get costsAMonth;

  /// No description provided for @costsAmountAMonth.
  ///
  /// In en, this message translates to:
  /// **'Costs {amount} a month'**
  String costsAmountAMonth(String amount);

  /// No description provided for @costsAndLoan.
  ///
  /// In en, this message translates to:
  /// **'Costs and loan'**
  String get costsAndLoan;

  /// No description provided for @costsOfThePurchase.
  ///
  /// In en, this message translates to:
  /// **'Costs of the purchase'**
  String get costsOfThePurchase;

  /// No description provided for @costsOfTheTransfer.
  ///
  /// In en, this message translates to:
  /// **'Costs of the transfer'**
  String get costsOfTheTransfer;

  /// No description provided for @costsOfThisStep.
  ///
  /// In en, this message translates to:
  /// **'Costs of this step'**
  String get costsOfThisStep;

  /// No description provided for @costsOnTopOfThePrice.
  ///
  /// In en, this message translates to:
  /// **'Costs on top of the price'**
  String get costsOnTopOfThePrice;

  /// No description provided for @couldNotLoadTheData.
  ///
  /// In en, this message translates to:
  /// **'Could not load the data'**
  String get couldNotLoadTheData;

  /// No description provided for @countryAndCurrency.
  ///
  /// In en, this message translates to:
  /// **'Country and currency'**
  String get countryAndCurrency;

  /// No description provided for @crane.
  ///
  /// In en, this message translates to:
  /// **'Crane'**
  String get crane;

  /// No description provided for @cubicMeter.
  ///
  /// In en, this message translates to:
  /// **'m³'**
  String get cubicMeter;

  /// No description provided for @currencyIs.
  ///
  /// In en, this message translates to:
  /// **'Currency: {currency}'**
  String currencyIs(String currency);

  /// No description provided for @currentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current balance'**
  String get currentBalance;

  /// No description provided for @currentPrice.
  ///
  /// In en, this message translates to:
  /// **'Current price'**
  String get currentPrice;

  /// No description provided for @customPlan.
  ///
  /// In en, this message translates to:
  /// **'Custom plan'**
  String get customPlan;

  /// No description provided for @cyprusLimassolDistrict.
  ///
  /// In en, this message translates to:
  /// **'Cyprus / Limassol District'**
  String get cyprusLimassolDistrict;

  /// No description provided for @dailyViews.
  ///
  /// In en, this message translates to:
  /// **'Daily views'**
  String get dailyViews;

  /// No description provided for @damageDeposit.
  ///
  /// In en, this message translates to:
  /// **'Damage deposit'**
  String get damageDeposit;

  /// No description provided for @dates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get dates;

  /// No description provided for @dayAndTime.
  ///
  /// In en, this message translates to:
  /// **'Day and time'**
  String get dayAndTime;

  /// No description provided for @dayOf.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String dayOf(String day, String total);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String daysCount(int count);

  /// No description provided for @daysOrMoreBeforeArrival.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day or more before arrival} other{{count} days or more before arrival}}'**
  String daysOrMoreBeforeArrival(int count);

  /// No description provided for @deal.
  ///
  /// In en, this message translates to:
  /// **'Deal'**
  String get deal;

  /// No description provided for @deals.
  ///
  /// In en, this message translates to:
  /// **'Deals'**
  String get deals;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @declinedThisWork.
  ///
  /// In en, this message translates to:
  /// **'Declined this work'**
  String get declinedThisWork;

  /// No description provided for @declineThisWork.
  ///
  /// In en, this message translates to:
  /// **'Decline this work'**
  String get declineThisWork;

  /// No description provided for @deed.
  ///
  /// In en, this message translates to:
  /// **'Deed'**
  String get deed;

  /// No description provided for @deedStatus.
  ///
  /// In en, this message translates to:
  /// **'Deed status'**
  String get deedStatus;

  /// No description provided for @deleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteMyAccount;

  /// No description provided for @deleteThisDraft.
  ///
  /// In en, this message translates to:
  /// **'Delete this draft?'**
  String get deleteThisDraft;

  /// No description provided for @deleteThisFile.
  ///
  /// In en, this message translates to:
  /// **'Delete this file?'**
  String get deleteThisFile;

  /// No description provided for @deleteWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteWord;

  /// No description provided for @deliveredOn.
  ///
  /// In en, this message translates to:
  /// **'Delivered in {date}'**
  String deliveredOn(String date);

  /// No description provided for @deliveredProjects.
  ///
  /// In en, this message translates to:
  /// **'Delivered projects'**
  String get deliveredProjects;

  /// No description provided for @deliveredProjectsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 project delivered} other{{count} projects delivered}}'**
  String deliveredProjectsCount(int count);

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @deliveryDate.
  ///
  /// In en, this message translates to:
  /// **'Delivery {date}'**
  String deliveryDate(String date);

  /// No description provided for @deliveryDay.
  ///
  /// In en, this message translates to:
  /// **'Delivery day'**
  String get deliveryDay;

  /// No description provided for @deliveryPlace.
  ///
  /// In en, this message translates to:
  /// **'Delivery place'**
  String get deliveryPlace;

  /// No description provided for @deliveryRecord.
  ///
  /// In en, this message translates to:
  /// **'Delivery record'**
  String get deliveryRecord;

  /// No description provided for @depositIs.
  ///
  /// In en, this message translates to:
  /// **'Deposit: {amount}'**
  String depositIs(String amount);

  /// No description provided for @describeTheProblemInAtLeast15Characters.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem in at least 15 characters.'**
  String get describeTheProblemInAtLeast15Characters;

  /// No description provided for @describeTheWork.
  ///
  /// In en, this message translates to:
  /// **'Describe the work'**
  String get describeTheWork;

  /// No description provided for @describeTheWorkInAtLeast20Characters.
  ///
  /// In en, this message translates to:
  /// **'Describe the work in at least 20 characters.'**
  String get describeTheWorkInAtLeast20Characters;

  /// No description provided for @designFurnitureAndLighting.
  ///
  /// In en, this message translates to:
  /// **'Design, furniture and lighting'**
  String get designFurnitureAndLighting;

  /// No description provided for @designSupervisionAndPermits.
  ///
  /// In en, this message translates to:
  /// **'Design, supervision and permits'**
  String get designSupervisionAndPermits;

  /// No description provided for @detailsOptional.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get detailsOptional;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @discountPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% discount'**
  String discountPercent(String percent);

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @districtsAndCities.
  ///
  /// In en, this message translates to:
  /// **'Districts and cities'**
  String get districtsAndCities;

  /// No description provided for @documentsOfTheDeal.
  ///
  /// In en, this message translates to:
  /// **'Documents of the deal'**
  String get documentsOfTheDeal;

  /// No description provided for @documentUploaded.
  ///
  /// In en, this message translates to:
  /// **'Document uploaded'**
  String get documentUploaded;

  /// No description provided for @doneOn.
  ///
  /// In en, this message translates to:
  /// **'Done on {date}'**
  String doneOn(String date);

  /// No description provided for @doNotPayAnyoneBeforeTheVisitAndTheContractAtlasNeverAsksForPaymentOutsideTheApp.
  ///
  /// In en, this message translates to:
  /// **'Do not pay anyone before the visit and the contract. Atlas never asks for payment outside the app.'**
  String get doNotPayAnyoneBeforeTheVisitAndTheContractAtlasNeverAsksForPaymentOutsideTheApp;

  /// No description provided for @doNotSendAnyMoney.
  ///
  /// In en, this message translates to:
  /// **'Do not send any money'**
  String get doNotSendAnyMoney;

  /// No description provided for @doNotWriteAPhoneNumberBuyersContactYouThroughAtlas.
  ///
  /// In en, this message translates to:
  /// **'Do not write a phone number; buyers contact you through Atlas.'**
  String get doNotWriteAPhoneNumberBuyersContactYouThroughAtlas;

  /// No description provided for @downloadThePlan.
  ///
  /// In en, this message translates to:
  /// **'Download the plan'**
  String get downloadThePlan;

  /// No description provided for @downPayment.
  ///
  /// In en, this message translates to:
  /// **'Down payment'**
  String get downPayment;

  /// No description provided for @downPaymentAndCosts.
  ///
  /// In en, this message translates to:
  /// **'Down payment and costs'**
  String get downPaymentAndCosts;

  /// No description provided for @downPaymentPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% down payment'**
  String downPaymentPercent(String percent);

  /// No description provided for @doYouHaveABuildingBusiness.
  ///
  /// In en, this message translates to:
  /// **'Do you have a building business?'**
  String get doYouHaveABuildingBusiness;

  /// No description provided for @drafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get drafts;

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get draftSaved;

  /// No description provided for @draftsRejectedAndEndedListingsDoNotCountTowardsTheQuota.
  ///
  /// In en, this message translates to:
  /// **'Drafts, rejected and ended listings do not count towards the quota.'**
  String get draftsRejectedAndEndedListingsDoNotCountTowardsTheQuota;

  /// No description provided for @dragToLookAroundTapALabelToGoToThatRoom.
  ///
  /// In en, this message translates to:
  /// **'Drag to look around. Tap a label to go to that room.'**
  String get dragToLookAroundTapALabelToGoToThatRoom;

  /// No description provided for @drawAnArea.
  ///
  /// In en, this message translates to:
  /// **'Draw an area'**
  String get drawAnArea;

  /// No description provided for @drawAroundTheAreaWithYourFinger.
  ///
  /// In en, this message translates to:
  /// **'Draw around the area with your finger'**
  String get drawAroundTheAreaWithYourFinger;

  /// No description provided for @driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get driver;

  /// No description provided for @driverDetails.
  ///
  /// In en, this message translates to:
  /// **'Driver details'**
  String get driverDetails;

  /// No description provided for @dueBy.
  ///
  /// In en, this message translates to:
  /// **'Due by {date}'**
  String dueBy(String date);

  /// No description provided for @dueOn.
  ///
  /// In en, this message translates to:
  /// **'Due on'**
  String get dueOn;

  /// No description provided for @duplicateListing.
  ///
  /// In en, this message translates to:
  /// **'Duplicate listing'**
  String get duplicateListing;

  /// No description provided for @earlierReports.
  ///
  /// In en, this message translates to:
  /// **'Earlier reports'**
  String get earlierReports;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @editTheProperty.
  ///
  /// In en, this message translates to:
  /// **'Edit the property'**
  String get editTheProperty;

  /// No description provided for @eligibleForResidencyByBuying.
  ///
  /// In en, this message translates to:
  /// **'Eligible for residency by buying'**
  String get eligibleForResidencyByBuying;

  /// No description provided for @eligibleHomes.
  ///
  /// In en, this message translates to:
  /// **'Eligible homes'**
  String get eligibleHomes;

  /// No description provided for @emailAndPassword.
  ///
  /// In en, this message translates to:
  /// **'Email and password'**
  String get emailAndPassword;

  /// No description provided for @employerPanel.
  ///
  /// In en, this message translates to:
  /// **'Employer panel'**
  String get employerPanel;

  /// No description provided for @emptyMonths.
  ///
  /// In en, this message translates to:
  /// **'Empty months'**
  String get emptyMonths;

  /// No description provided for @emptyMonthsAYear.
  ///
  /// In en, this message translates to:
  /// **'Empty months a year'**
  String get emptyMonthsAYear;

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// No description provided for @ended.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get ended;

  /// No description provided for @endedOn.
  ///
  /// In en, this message translates to:
  /// **'Ended on {date}'**
  String endedOn(String date);

  /// No description provided for @endOfAStage.
  ///
  /// In en, this message translates to:
  /// **'End of a stage'**
  String get endOfAStage;

  /// No description provided for @endOfStage.
  ///
  /// In en, this message translates to:
  /// **'End of {stage}'**
  String endOfStage(String stage);

  /// No description provided for @engineersAndArchitects.
  ///
  /// In en, this message translates to:
  /// **'Engineers and architects'**
  String get engineersAndArchitects;

  /// No description provided for @enlargeTheMap.
  ///
  /// In en, this message translates to:
  /// **'Enlarge the map'**
  String get enlargeTheMap;

  /// No description provided for @enterANameForTheSearch.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for the search'**
  String get enterANameForTheSearch;

  /// No description provided for @enterARealYear.
  ///
  /// In en, this message translates to:
  /// **'Enter a real year.'**
  String get enterARealYear;

  /// No description provided for @enterAValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email.'**
  String get enterAValidEmail;

  /// No description provided for @enterAWholeAmountFromTo.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole amount from {min} to {max}'**
  String enterAWholeAmountFromTo(String min, String max);

  /// No description provided for @enterTheArea.
  ///
  /// In en, this message translates to:
  /// **'Enter the area.'**
  String get enterTheArea;

  /// No description provided for @enterTheLicenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter the licence number.'**
  String get enterTheLicenceNumber;

  /// No description provided for @enterTheMonthlyRent.
  ///
  /// In en, this message translates to:
  /// **'Enter the monthly rent.'**
  String get enterTheMonthlyRent;

  /// No description provided for @enterThePrice.
  ///
  /// In en, this message translates to:
  /// **'Enter the price.'**
  String get enterThePrice;

  /// No description provided for @enterYourAccountEmailAndWeWillSendYouACodeToSetANewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email and we will send you a code to set a new password.'**
  String get enterYourAccountEmailAndWeWillSendYouACodeToSetANewPassword;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @enterYourFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get enterYourFirstName;

  /// No description provided for @enterYourLastName.
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get enterYourLastName;

  /// No description provided for @estateAgentLicenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Estate agent licence number'**
  String get estateAgentLicenceNumber;

  /// No description provided for @estimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get estimate;

  /// No description provided for @estimatedValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated value'**
  String get estimatedValue;

  /// No description provided for @estimatedValueOfAll.
  ///
  /// In en, this message translates to:
  /// **'Estimated value of all'**
  String get estimatedValueOfAll;

  /// No description provided for @estimateFromAtlasListings.
  ///
  /// In en, this message translates to:
  /// **'Estimate from Atlas listings'**
  String get estimateFromAtlasListings;

  /// No description provided for @euros.
  ///
  /// In en, this message translates to:
  /// **'{amount} euros'**
  String euros(String amount);

  /// No description provided for @event.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get event;

  /// No description provided for @everyone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get everyone;

  /// No description provided for @everyoneSeesTheExactPin.
  ///
  /// In en, this message translates to:
  /// **'Everyone sees the exact pin.'**
  String get everyoneSeesTheExactPin;

  /// No description provided for @everyPromotionIsCheckedBeforeItShowsAndCarriesTheAdLabel.
  ///
  /// In en, this message translates to:
  /// **'Every promotion is checked before it shows and carries the Ad label.'**
  String get everyPromotionIsCheckedBeforeItShowsAndCarriesTheAdLabel;

  /// No description provided for @everythingAboutPropertyAndBuildingInOnePlaceBuyingRentingStaysConstructionAndServicesFirstInCyprusSoonInTurkeyArmeniaAzerbaijanAndIran.
  ///
  /// In en, this message translates to:
  /// **'Everything about property and building in one place: buying, renting, stays, construction and services. First in Cyprus, soon in Turkey, Armenia, Azerbaijan and Iran.'**
  String get everythingAboutPropertyAndBuildingInOnePlaceBuyingRentingStaysConstructionAndServicesFirstInCyprusSoonInTurkeyArmeniaAzerbaijanAndIran;

  /// No description provided for @exactCalculationLoanPaymentAbout.
  ///
  /// In en, this message translates to:
  /// **'Exact calculation · loan payment about {amount}'**
  String exactCalculationLoanPaymentAbout(String amount);

  /// No description provided for @exactLocation.
  ///
  /// In en, this message translates to:
  /// **'Exact location'**
  String get exactLocation;

  /// No description provided for @excavation.
  ///
  /// In en, this message translates to:
  /// **'Excavation'**
  String get excavation;

  /// No description provided for @expectedPayPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Expected pay a month'**
  String get expectedPayPerMonth;

  /// No description provided for @expectFewerMessagesAndLongerTimeOnTheMarket.
  ///
  /// In en, this message translates to:
  /// **'Expect fewer messages and a longer time on the market.'**
  String get expectFewerMessagesAndLongerTimeOnTheMarket;

  /// No description provided for @exploreTheArea.
  ///
  /// In en, this message translates to:
  /// **'Explore the area'**
  String get exploreTheArea;

  /// No description provided for @extraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get extraLarge;

  /// No description provided for @extraWork.
  ///
  /// In en, this message translates to:
  /// **'Extra work'**
  String get extraWork;

  /// No description provided for @extraWorkChangesThePrices.
  ///
  /// In en, this message translates to:
  /// **'Extra work changes the prices.'**
  String get extraWorkChangesThePrices;

  /// No description provided for @facing.
  ///
  /// In en, this message translates to:
  /// **'Facing'**
  String get facing;

  /// No description provided for @facingDirections.
  ///
  /// In en, this message translates to:
  /// **'Facing {directions}.'**
  String facingDirections(String directions);

  /// No description provided for @favoriteCities.
  ///
  /// In en, this message translates to:
  /// **'Favorite cities'**
  String get favoriteCities;

  /// No description provided for @featuredCardInItsSection.
  ///
  /// In en, this message translates to:
  /// **'Featured card in its section'**
  String get featuredCardInItsSection;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @feetShort.
  ///
  /// In en, this message translates to:
  /// **'ft'**
  String get feetShort;

  /// No description provided for @fewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer'**
  String get fewer;

  /// No description provided for @fewerAnimationsWhenPagesChange.
  ///
  /// In en, this message translates to:
  /// **'Fewer animations when pages change'**
  String get fewerAnimationsWhenPagesChange;

  /// No description provided for @filesAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} files added'**
  String filesAdded(String count);

  /// No description provided for @filesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String filesCount(int count);

  /// No description provided for @finalLoanApproval.
  ///
  /// In en, this message translates to:
  /// **'Final loan approval'**
  String get finalLoanApproval;

  /// No description provided for @findAHomeAndBookAVisitInAFewTaps.
  ///
  /// In en, this message translates to:
  /// **'Find a home and book a visit in a few taps.'**
  String get findAHomeAndBookAVisitInAFewTaps;

  /// No description provided for @findAnotherStay.
  ///
  /// In en, this message translates to:
  /// **'Find another stay'**
  String get findAnotherStay;

  /// No description provided for @findJobsMaintenanceExpertsAndInvestmentOpportunitiesInEveryCountry.
  ///
  /// In en, this message translates to:
  /// **'Find jobs, maintenance experts and investment opportunities in every country.'**
  String get findJobsMaintenanceExpertsAndInvestmentOpportunitiesInEveryCountry;

  /// No description provided for @findYourPlaceInLimassol.
  ///
  /// In en, this message translates to:
  /// **'Find your place in Limassol.'**
  String get findYourPlaceInLimassol;

  /// No description provided for @finishing.
  ///
  /// In en, this message translates to:
  /// **'Finishing'**
  String get finishing;

  /// No description provided for @fiveYears.
  ///
  /// In en, this message translates to:
  /// **'5 years'**
  String get fiveYears;

  /// No description provided for @fixAndSendAgain.
  ///
  /// In en, this message translates to:
  /// **'Fix and send again'**
  String get fixAndSendAgain;

  /// No description provided for @fixProblemsCount.
  ///
  /// In en, this message translates to:
  /// **'Fix {count} problems'**
  String fixProblemsCount(String count);

  /// No description provided for @floorAtTheNewHome.
  ///
  /// In en, this message translates to:
  /// **'Floor at the new home'**
  String get floorAtTheNewHome;

  /// No description provided for @floorNow.
  ///
  /// In en, this message translates to:
  /// **'Floor now'**
  String get floorNow;

  /// No description provided for @floorNumber.
  ///
  /// In en, this message translates to:
  /// **'Floor {number}'**
  String floorNumber(int number);

  /// No description provided for @floorOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{floor} of {total}'**
  String floorOfTotal(String floor, String total);

  /// No description provided for @floorPlan.
  ///
  /// In en, this message translates to:
  /// **'Floor plan'**
  String get floorPlan;

  /// No description provided for @floors.
  ///
  /// In en, this message translates to:
  /// **'Floors'**
  String get floors;

  /// No description provided for @floorShort.
  ///
  /// In en, this message translates to:
  /// **'Fl. {floor}'**
  String floorShort(String floor);

  /// No description provided for @followedProjects.
  ///
  /// In en, this message translates to:
  /// **'Followed projects'**
  String get followedProjects;

  /// No description provided for @followEverythingWithOneAccount.
  ///
  /// In en, this message translates to:
  /// **'Follow everything with one account'**
  String get followEverythingWithOneAccount;

  /// No description provided for @followProjectProgressSeeThePaymentPlanAndTalkToBuildersContractorsEngineersAndSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Follow project progress, see the payment plan and talk to builders, contractors, engineers and suppliers.'**
  String get followProjectProgressSeeThePaymentPlanAndTalkToBuildersContractorsEngineersAndSuppliers;

  /// No description provided for @followTheTransfer.
  ///
  /// In en, this message translates to:
  /// **'Follow the transfer'**
  String get followTheTransfer;

  /// No description provided for @forAlertsWhenYouPassAListingYouSaved.
  ///
  /// In en, this message translates to:
  /// **'For alerts when you pass a listing you saved'**
  String get forAlertsWhenYouPassAListingYouSaved;

  /// No description provided for @forExampleBright2BedroomFlatNearTheSea.
  ///
  /// In en, this message translates to:
  /// **'For example: Bright 2-bedroom flat near the sea'**
  String get forExampleBright2BedroomFlatNearTheSea;

  /// No description provided for @forExampleRahimi.
  ///
  /// In en, this message translates to:
  /// **'For example Rahimi'**
  String get forExampleRahimi;

  /// No description provided for @forExampleSara.
  ///
  /// In en, this message translates to:
  /// **'For example Sara'**
  String get forExampleSara;

  /// No description provided for @forExampleWeWouldLikeToSeeTheParking.
  ///
  /// In en, this message translates to:
  /// **'For example: we would like to see the parking'**
  String get forExampleWeWouldLikeToSeeTheParking;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotYourPassword;

  /// No description provided for @forHeavyLoadsOnUpperFloors.
  ///
  /// In en, this message translates to:
  /// **'For heavy loads on upper floors'**
  String get forHeavyLoadsOnUpperFloors;

  /// No description provided for @forNightsAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{for 1 night, all in} other{for {count} nights, all in}}'**
  String forNightsAll(int count);

  /// No description provided for @forProfessionals.
  ///
  /// In en, this message translates to:
  /// **'For professionals'**
  String get forProfessionals;

  /// No description provided for @forYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get forYou;

  /// No description provided for @forYourPlaces.
  ///
  /// In en, this message translates to:
  /// **'For your places'**
  String get forYourPlaces;

  /// No description provided for @foundation.
  ///
  /// In en, this message translates to:
  /// **'Foundation'**
  String get foundation;

  /// No description provided for @freeCancellation.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation'**
  String get freeCancellation;

  /// No description provided for @freeCancellationUntil24HoursBeforeYouPayTheProAfterTheWork.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation until 24 hours before. You pay the pro after the work.'**
  String get freeCancellationUntil24HoursBeforeYouPayTheProAfterTheWork;

  /// No description provided for @freeCount.
  ///
  /// In en, this message translates to:
  /// **'{count} free'**
  String freeCount(int count);

  /// No description provided for @freeListingInEachField.
  ///
  /// In en, this message translates to:
  /// **'Free listing in each field'**
  String get freeListingInEachField;

  /// No description provided for @freePlan.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get freePlan;

  /// No description provided for @freeTheFreeSpot.
  ///
  /// In en, this message translates to:
  /// **'Free the free spot'**
  String get freeTheFreeSpot;

  /// No description provided for @freeUnitsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free unit} other{{count} free units}}'**
  String freeUnitsCount(int count);

  /// No description provided for @fromADate.
  ///
  /// In en, this message translates to:
  /// **'From a date'**
  String get fromADate;

  /// No description provided for @fromAmount.
  ///
  /// In en, this message translates to:
  /// **'From {amount}'**
  String fromAmount(String amount);

  /// No description provided for @fromNowOnTheHomeCannotBeSoldOrMortgagedWithoutYourPermission.
  ///
  /// In en, this message translates to:
  /// **'From now on the home cannot be sold or mortgaged without your permission.'**
  String get fromNowOnTheHomeCannotBeSoldOrMortgagedWithoutYourPermission;

  /// No description provided for @fromPerDay.
  ///
  /// In en, this message translates to:
  /// **'From {amount} per day'**
  String fromPerDay(String amount);

  /// No description provided for @fromPresaleToConstruction.
  ///
  /// In en, this message translates to:
  /// **'From presale to construction'**
  String get fromPresaleToConstruction;

  /// No description provided for @fromPrice.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String fromPrice(String price);

  /// No description provided for @fromTheContractDateAndTheRealDeliveryDateOfEachProject.
  ///
  /// In en, this message translates to:
  /// **'From the contract date and the real delivery date of each project.'**
  String get fromTheContractDateAndTheRealDeliveryDateOfEachProject;

  /// No description provided for @fromUnit.
  ///
  /// In en, this message translates to:
  /// **'From ({unit})'**
  String fromUnit(String unit);

  /// No description provided for @fromViewerToVisit.
  ///
  /// In en, this message translates to:
  /// **'From viewer to visit'**
  String get fromViewerToVisit;

  /// No description provided for @full.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get full;

  /// No description provided for @fullMap.
  ///
  /// In en, this message translates to:
  /// **'Full map'**
  String get fullMap;

  /// No description provided for @fullText.
  ///
  /// In en, this message translates to:
  /// **'Full text'**
  String get fullText;

  /// No description provided for @germasogeiaLimassol.
  ///
  /// In en, this message translates to:
  /// **'Germasogeia, Limassol'**
  String get germasogeiaLimassol;

  /// No description provided for @getACopyOfMyData.
  ///
  /// In en, this message translates to:
  /// **'Get a copy of my data'**
  String get getACopyOfMyData;

  /// No description provided for @getPlan.
  ///
  /// In en, this message translates to:
  /// **'Get {plan}'**
  String getPlan(String plan);

  /// No description provided for @getPrices.
  ///
  /// In en, this message translates to:
  /// **'Get prices'**
  String get getPrices;

  /// No description provided for @gettingItReady.
  ///
  /// In en, this message translates to:
  /// **'Getting it ready'**
  String get gettingItReady;

  /// No description provided for @givenBackToYou.
  ///
  /// In en, this message translates to:
  /// **'Given back to you'**
  String get givenBackToYou;

  /// No description provided for @goesBackToYourWallet.
  ///
  /// In en, this message translates to:
  /// **'{amount} goes back to your wallet.'**
  String goesBackToYourWallet(String amount);

  /// No description provided for @goodPhotos.
  ///
  /// In en, this message translates to:
  /// **'Good photos'**
  String get goodPhotos;

  /// No description provided for @googleOrApple.
  ///
  /// In en, this message translates to:
  /// **'Google or Apple'**
  String get googleOrApple;

  /// No description provided for @goToMyListings.
  ///
  /// In en, this message translates to:
  /// **'Go to my listings'**
  String get goToMyListings;

  /// No description provided for @goToTheProfessionalPanel.
  ///
  /// In en, this message translates to:
  /// **'Go to the professional panel'**
  String get goToTheProfessionalPanel;

  /// No description provided for @goToTheSupplierPanel.
  ///
  /// In en, this message translates to:
  /// **'Go to the supplier panel'**
  String get goToTheSupplierPanel;

  /// No description provided for @gross.
  ///
  /// In en, this message translates to:
  /// **'Gross'**
  String get gross;

  /// No description provided for @grossArea.
  ///
  /// In en, this message translates to:
  /// **'Gross area'**
  String get grossArea;

  /// No description provided for @grossYield.
  ///
  /// In en, this message translates to:
  /// **'Gross yield'**
  String get grossYield;

  /// No description provided for @guestsBookWithoutWaitingForYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Guests book without waiting for your answer.'**
  String get guestsBookWithoutWaitingForYourAnswer;

  /// No description provided for @guestsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 guest} other{{count} guests}}'**
  String guestsCount(int count);

  /// No description provided for @halfNowHalfOnHandover.
  ///
  /// In en, this message translates to:
  /// **'Half now, half on handover'**
  String get halfNowHalfOnHandover;

  /// No description provided for @handover.
  ///
  /// In en, this message translates to:
  /// **'Handover'**
  String get handover;

  /// No description provided for @handToAnotherAgent.
  ///
  /// In en, this message translates to:
  /// **'Hand to another agent'**
  String get handToAnotherAgent;

  /// No description provided for @hasAVirtualTour.
  ///
  /// In en, this message translates to:
  /// **'Has a virtual tour'**
  String get hasAVirtualTour;

  /// No description provided for @hasAWorkPermit.
  ///
  /// In en, this message translates to:
  /// **'Has a work permit'**
  String get hasAWorkPermit;

  /// No description provided for @heldByAtlas.
  ///
  /// In en, this message translates to:
  /// **'Held safely'**
  String get heldByAtlas;

  /// No description provided for @helloWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}, welcome back'**
  String helloWelcomeBack(String name);

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get helpCenter;

  /// No description provided for @highestGrowth.
  ///
  /// In en, this message translates to:
  /// **'Highest growth'**
  String get highestGrowth;

  /// No description provided for @highestYield.
  ///
  /// In en, this message translates to:
  /// **'Highest yield'**
  String get highestYield;

  /// No description provided for @hired.
  ///
  /// In en, this message translates to:
  /// **'Hired'**
  String get hired;

  /// No description provided for @hiring.
  ///
  /// In en, this message translates to:
  /// **'Hiring'**
  String get hiring;

  /// No description provided for @holidayDates.
  ///
  /// In en, this message translates to:
  /// **'Holiday dates'**
  String get holidayDates;

  /// No description provided for @holidayHome.
  ///
  /// In en, this message translates to:
  /// **'Holiday home'**
  String get holidayHome;

  /// No description provided for @holidayPriceChangePercent.
  ///
  /// In en, this message translates to:
  /// **'Holiday price change (%)'**
  String get holidayPriceChangePercent;

  /// No description provided for @holidays.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get holidays;

  /// No description provided for @homeBanner.
  ///
  /// In en, this message translates to:
  /// **'Home banner'**
  String get homeBanner;

  /// No description provided for @homeVillaCommercial.
  ///
  /// In en, this message translates to:
  /// **'Home, villa, commercial'**
  String get homeVillaCommercial;

  /// No description provided for @hostedBy.
  ///
  /// In en, this message translates to:
  /// **'Hosted by {name}'**
  String hostedBy(String name);

  /// No description provided for @hostPanel.
  ///
  /// In en, this message translates to:
  /// **'Host panel'**
  String get hostPanel;

  /// No description provided for @hot.
  ///
  /// In en, this message translates to:
  /// **'Hot'**
  String get hot;

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String hoursAgo(int count);

  /// No description provided for @hoursCount.
  ///
  /// In en, this message translates to:
  /// **'{count} hours'**
  String hoursCount(int count);

  /// No description provided for @how360PhotosAreTaken.
  ///
  /// In en, this message translates to:
  /// **'How 360° photos are taken'**
  String get how360PhotosAreTaken;

  /// No description provided for @howBuyersSeeIt.
  ///
  /// In en, this message translates to:
  /// **'How buyers see it'**
  String get howBuyersSeeIt;

  /// No description provided for @howItIsPaid.
  ///
  /// In en, this message translates to:
  /// **'How it is paid'**
  String get howItIsPaid;

  /// No description provided for @howMuchIsTheServiceCharge.
  ///
  /// In en, this message translates to:
  /// **'How much is the service charge?'**
  String get howMuchIsTheServiceCharge;

  /// No description provided for @howToPay.
  ///
  /// In en, this message translates to:
  /// **'How to pay'**
  String get howToPay;

  /// No description provided for @howUrgent.
  ///
  /// In en, this message translates to:
  /// **'How urgent?'**
  String get howUrgent;

  /// No description provided for @howWillYouPay.
  ///
  /// In en, this message translates to:
  /// **'How will you pay?'**
  String get howWillYouPay;

  /// No description provided for @howYourCardLooks.
  ///
  /// In en, this message translates to:
  /// **'How your card looks'**
  String get howYourCardLooks;

  /// No description provided for @howYourMoneyIsProtected.
  ///
  /// In en, this message translates to:
  /// **'How your money is protected'**
  String get howYourMoneyIsProtected;

  /// No description provided for @identity.
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get identity;

  /// No description provided for @identityCard.
  ///
  /// In en, this message translates to:
  /// **'Identity card'**
  String get identityCard;

  /// No description provided for @identityInReview.
  ///
  /// In en, this message translates to:
  /// **'Identity in review'**
  String get identityInReview;

  /// No description provided for @identityNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Identity not verified'**
  String get identityNotVerified;

  /// No description provided for @identityVerification.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get identityVerification;

  /// No description provided for @identityVerified.
  ///
  /// In en, this message translates to:
  /// **'Identity verified'**
  String get identityVerified;

  /// No description provided for @identityVerifiedFromYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Identity verified from your account'**
  String get identityVerifiedFromYourAccount;

  /// No description provided for @ifAnAccountExistsForTheCodeArrivesInAFewMinutesCheckYourSpamFolderToo.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for {email}, the code arrives in a few minutes. Check your spam folder too.'**
  String ifAnAccountExistsForTheCodeArrivesInAFewMinutesCheckYourSpamFolderToo(String email);

  /// No description provided for @iFoundAnotherPlace.
  ///
  /// In en, this message translates to:
  /// **'I found another place'**
  String get iFoundAnotherPlace;

  /// No description provided for @ifTheReviewTurnsTheListingDownTheWholeFeeGoesBackToYourWallet.
  ///
  /// In en, this message translates to:
  /// **'If the review turns the listing down, the whole fee goes back to your wallet.'**
  String get ifTheReviewTurnsTheListingDownTheWholeFeeGoesBackToYourWallet;

  /// No description provided for @ifYouCancelToday.
  ///
  /// In en, this message translates to:
  /// **'If you cancel today'**
  String get ifYouCancelToday;

  /// No description provided for @ifYouHaveAnAccountWithThisEmailYouSignInIfNotWeMakeANewOneInTheNextStep.
  ///
  /// In en, this message translates to:
  /// **'If you have an account with this email you sign in; if not, we make a new one in the next step.'**
  String get ifYouHaveAnAccountWithThisEmailYouSignInIfNotWeMakeANewOneInTheNextStep;

  /// No description provided for @iHaveAPet.
  ///
  /// In en, this message translates to:
  /// **'I have a pet'**
  String get iHaveAPet;

  /// No description provided for @iHaveAWorkPermitForThisCountry.
  ///
  /// In en, this message translates to:
  /// **'I have a work permit for this country'**
  String get iHaveAWorkPermitForThisCountry;

  /// No description provided for @iHaveReadAllTheClauses.
  ///
  /// In en, this message translates to:
  /// **'I have read all the clauses'**
  String get iHaveReadAllTheClauses;

  /// No description provided for @illSetItUpLater.
  ///
  /// In en, this message translates to:
  /// **'I\'ll set it up later'**
  String get illSetItUpLater;

  /// No description provided for @illUploadItLater.
  ///
  /// In en, this message translates to:
  /// **'I\'ll upload it later'**
  String get illUploadItLater;

  /// No description provided for @imageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image unavailable'**
  String get imageUnavailable;

  /// No description provided for @immigrationLawyer.
  ///
  /// In en, this message translates to:
  /// **'Immigration lawyer'**
  String get immigrationLawyer;

  /// No description provided for @impressions.
  ///
  /// In en, this message translates to:
  /// **'Impressions'**
  String get impressions;

  /// No description provided for @impressionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} impressions'**
  String impressionsCount(String count);

  /// No description provided for @includedInTheRent.
  ///
  /// In en, this message translates to:
  /// **'Included in the rent'**
  String get includedInTheRent;

  /// No description provided for @incomeThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Income this month'**
  String get incomeThisMonth;

  /// No description provided for @independentSupervisingEngineer.
  ///
  /// In en, this message translates to:
  /// **'Independent supervising engineer'**
  String get independentSupervisingEngineer;

  /// No description provided for @inPerson.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get inPerson;

  /// No description provided for @inPersonVisit.
  ///
  /// In en, this message translates to:
  /// **'In-person visit'**
  String get inPersonVisit;

  /// No description provided for @inPlainWords.
  ///
  /// In en, this message translates to:
  /// **'In plain words'**
  String get inPlainWords;

  /// No description provided for @inReviewByTheAtlasTeam.
  ///
  /// In en, this message translates to:
  /// **'In review by the Atlas team'**
  String get inReviewByTheAtlasTeam;

  /// No description provided for @inStagesWithTheBuild.
  ///
  /// In en, this message translates to:
  /// **'In stages, with the build'**
  String get inStagesWithTheBuild;

  /// No description provided for @installations.
  ///
  /// In en, this message translates to:
  /// **'Installations'**
  String get installations;

  /// No description provided for @installmentsWithTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Installments with the seller'**
  String get installmentsWithTheSeller;

  /// No description provided for @instant.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get instant;

  /// No description provided for @instantBook.
  ///
  /// In en, this message translates to:
  /// **'Instant book'**
  String get instantBook;

  /// No description provided for @insured.
  ///
  /// In en, this message translates to:
  /// **'Insured'**
  String get insured;

  /// No description provided for @interior.
  ///
  /// In en, this message translates to:
  /// **'Interior'**
  String get interior;

  /// No description provided for @interiorDesign.
  ///
  /// In en, this message translates to:
  /// **'Interior design'**
  String get interiorDesign;

  /// No description provided for @interview.
  ///
  /// In en, this message translates to:
  /// **'Interview'**
  String get interview;

  /// No description provided for @inThisFirstVersionDepositsArePaidDirectlyOrThroughALawyer.
  ///
  /// In en, this message translates to:
  /// **'In this first version, deposits are paid directly or through a lawyer; Atlas does not hold the money.'**
  String get inThisFirstVersionDepositsArePaidDirectlyOrThroughALawyer;

  /// No description provided for @inThisFirstVersionRentIsPaidDirectly.
  ///
  /// In en, this message translates to:
  /// **'In this first version, rent is paid to the owner directly.'**
  String get inThisFirstVersionRentIsPaidDirectly;

  /// No description provided for @inThisFirstVersionYouPayTheHostDirectlyAfterTheyAccept.
  ///
  /// In en, this message translates to:
  /// **'In this first version you pay the host directly after they accept.'**
  String get inThisFirstVersionYouPayTheHostDirectlyAfterTheyAccept;

  /// No description provided for @introduceYourself.
  ///
  /// In en, this message translates to:
  /// **'Introduce yourself'**
  String get introduceYourself;

  /// No description provided for @inTwelveMonths.
  ///
  /// In en, this message translates to:
  /// **'in twelve months'**
  String get inTwelveMonths;

  /// No description provided for @investment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get investment;

  /// No description provided for @invitationSentToEmail.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {email}'**
  String invitationSentToEmail(String email);

  /// No description provided for @inviteAMember.
  ///
  /// In en, this message translates to:
  /// **'Invite a member'**
  String get inviteAMember;

  /// No description provided for @invoiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Invoice details'**
  String get invoiceDetails;

  /// No description provided for @iPaid.
  ///
  /// In en, this message translates to:
  /// **'I paid'**
  String get iPaid;

  /// No description provided for @isTheTitleDeedIssued.
  ///
  /// In en, this message translates to:
  /// **'Is the title deed issued?'**
  String get isTheTitleDeedIssued;

  /// No description provided for @itCannotBeBroughtBack.
  ///
  /// In en, this message translates to:
  /// **'It cannot be brought back.'**
  String get itCannotBeBroughtBack;

  /// No description provided for @itGoesLiveAfterAQuickCheckUsuallyWithinADay.
  ///
  /// In en, this message translates to:
  /// **'It goes live after a quick check, usually within a day.'**
  String get itGoesLiveAfterAQuickCheckUsuallyWithinADay;

  /// No description provided for @itIsRemovedFromTheListing.
  ///
  /// In en, this message translates to:
  /// **'It is removed from the listing.'**
  String get itIsRemovedFromTheListing;

  /// No description provided for @itIsRentedOut.
  ///
  /// In en, this message translates to:
  /// **'It is rented out'**
  String get itIsRentedOut;

  /// No description provided for @itIsTranslatedAutomatically.
  ///
  /// In en, this message translates to:
  /// **'It is translated automatically.'**
  String get itIsTranslatedAutomatically;

  /// No description provided for @itLeavesTheResultsAndStaysInYourListings.
  ///
  /// In en, this message translates to:
  /// **'It leaves the results and stays in your listings.'**
  String get itLeavesTheResultsAndStaysInYourListings;

  /// No description provided for @itLeavesTheResultsUntilYouPublishItAgain.
  ///
  /// In en, this message translates to:
  /// **'It leaves the results until you publish it again.'**
  String get itLeavesTheResultsUntilYouPublishItAgain;

  /// No description provided for @itMaySellFastButYouMayGetLessThanItIsWorth.
  ///
  /// In en, this message translates to:
  /// **'It may sell fast, but you may get less than it is worth.'**
  String get itMaySellFastButYouMayGetLessThanItIsWorth;

  /// No description provided for @itMustBePaidWithin30DaysOfSigning.
  ///
  /// In en, this message translates to:
  /// **'It must be paid within 30 days of signing.'**
  String get itMustBePaidWithin30DaysOfSigning;

  /// No description provided for @itsListingsStayWithoutABranch.
  ///
  /// In en, this message translates to:
  /// **'Its listings stay, without a branch.'**
  String get itsListingsStayWithoutABranch;

  /// No description provided for @itStartsWhenTheListingIsPublished.
  ///
  /// In en, this message translates to:
  /// **'It starts when the listing is published.'**
  String get itStartsWhenTheListingIsPublished;

  /// No description provided for @iWillTakeALoan.
  ///
  /// In en, this message translates to:
  /// **'I will take a loan'**
  String get iWillTakeALoan;

  /// No description provided for @iWouldLikeAdviceAboutBuyingOrRenting.
  ///
  /// In en, this message translates to:
  /// **'Hello, I would like advice about buying or renting.'**
  String get iWouldLikeAdviceAboutBuyingOrRenting;

  /// No description provided for @iWouldLikeToReserveUnitWithThePlan.
  ///
  /// In en, this message translates to:
  /// **'Hello, I would like to reserve unit {unit} with the plan “{plan}” for {price}.'**
  String iWouldLikeToReserveUnitWithThePlan(String unit, String plan, String price);

  /// No description provided for @jobAlert.
  ///
  /// In en, this message translates to:
  /// **'Job alert'**
  String get jobAlert;

  /// No description provided for @jobAlertIsOff.
  ///
  /// In en, this message translates to:
  /// **'Job alert is off'**
  String get jobAlertIsOff;

  /// No description provided for @jobOpenings.
  ///
  /// In en, this message translates to:
  /// **'Job openings'**
  String get jobOpenings;

  /// No description provided for @jobOpeningsInTheBuildingIndustry.
  ///
  /// In en, this message translates to:
  /// **'Job openings in the building industry'**
  String get jobOpeningsInTheBuildingIndustry;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get jobTitle;

  /// No description provided for @joinTheVideoCall.
  ///
  /// In en, this message translates to:
  /// **'Join the video call'**
  String get joinTheVideoCall;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @keepListingsAndHearWhenThePriceDrops.
  ///
  /// In en, this message translates to:
  /// **'Keep listings and hear when the price drops.'**
  String get keepListingsAndHearWhenThePriceDrops;

  /// No description provided for @keepMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Keep my account'**
  String get keepMyAccount;

  /// No description provided for @keepTheListingsYouLike.
  ///
  /// In en, this message translates to:
  /// **'Keep the listings you like'**
  String get keepTheListingsYouLike;

  /// No description provided for @keyHandover.
  ///
  /// In en, this message translates to:
  /// **'Key handover'**
  String get keyHandover;

  /// No description provided for @kilometersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} km'**
  String kilometersCount(String count);

  /// No description provided for @kindOfVisit.
  ///
  /// In en, this message translates to:
  /// **'Kind of visit'**
  String get kindOfVisit;

  /// No description provided for @kindOfWork.
  ///
  /// In en, this message translates to:
  /// **'Kind of work'**
  String get kindOfWork;

  /// No description provided for @landAndGardens.
  ///
  /// In en, this message translates to:
  /// **'Land and gardens'**
  String get landAndGardens;

  /// No description provided for @landAndGardensCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 plot of land and garden} other{{count} plots of land and gardens}}'**
  String landAndGardensCount(int count);

  /// No description provided for @landAndGardensOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Land and gardens on the map'**
  String get landAndGardensOnTheMap;

  /// No description provided for @landArea.
  ///
  /// In en, this message translates to:
  /// **'Land area'**
  String get landArea;

  /// No description provided for @landOwnerShare.
  ///
  /// In en, this message translates to:
  /// **'Land owner share {percent}%'**
  String landOwnerShare(String percent);

  /// No description provided for @landOwnerSharePercent.
  ///
  /// In en, this message translates to:
  /// **'Land owner share (%)'**
  String get landOwnerSharePercent;

  /// No description provided for @landRegistryNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Land registry number (optional)'**
  String get landRegistryNumberOptional;

  /// No description provided for @landscaping.
  ///
  /// In en, this message translates to:
  /// **'Landscaping'**
  String get landscaping;

  /// No description provided for @landUseDensityAndBuildingPermit.
  ///
  /// In en, this message translates to:
  /// **'Land use, density and building permit'**
  String get landUseDensityAndBuildingPermit;

  /// No description provided for @languageAndCountry.
  ///
  /// In en, this message translates to:
  /// **'Language and country'**
  String get languageAndCountry;

  /// No description provided for @languageCountryAndCurrency.
  ///
  /// In en, this message translates to:
  /// **'Language, country and currency'**
  String get languageCountryAndCurrency;

  /// No description provided for @languageOfTheVisit.
  ///
  /// In en, this message translates to:
  /// **'Language of the visit'**
  String get languageOfTheVisit;

  /// No description provided for @languagesYouSpeak.
  ///
  /// In en, this message translates to:
  /// **'Languages you speak'**
  String get languagesYouSpeak;

  /// No description provided for @large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get large;

  /// No description provided for @largestFirst.
  ///
  /// In en, this message translates to:
  /// **'Largest first'**
  String get largestFirst;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last30Days;

  /// No description provided for @lastChecked.
  ///
  /// In en, this message translates to:
  /// **'Last checked'**
  String get lastChecked;

  /// No description provided for @lastReportOn.
  ///
  /// In en, this message translates to:
  /// **'Last report on {date}'**
  String lastReportOn(String date);

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get lastSeen;

  /// No description provided for @lastSeenTime.
  ///
  /// In en, this message translates to:
  /// **'Last seen {time}'**
  String lastSeenTime(String time);

  /// No description provided for @lastUpdatedOn.
  ///
  /// In en, this message translates to:
  /// **'Last updated on {date}'**
  String lastUpdatedOn(String date);

  /// No description provided for @lastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used {time}'**
  String lastUsed(String time);

  /// No description provided for @late.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get late;

  /// No description provided for @lawyer.
  ///
  /// In en, this message translates to:
  /// **'Lawyer'**
  String get lawyer;

  /// No description provided for @leads.
  ///
  /// In en, this message translates to:
  /// **'Leads'**
  String get leads;

  /// No description provided for @leadsAndCustomers.
  ///
  /// In en, this message translates to:
  /// **'Leads and customers'**
  String get leadsAndCustomers;

  /// No description provided for @leadsPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Leads per week'**
  String get leadsPerWeek;

  /// No description provided for @legalCheck.
  ///
  /// In en, this message translates to:
  /// **'Legal check'**
  String get legalCheck;

  /// No description provided for @less.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get less;

  /// No description provided for @lessBy.
  ///
  /// In en, this message translates to:
  /// **'{amount} less'**
  String lessBy(String amount);

  /// No description provided for @lessThanLastWeek.
  ///
  /// In en, this message translates to:
  /// **'{percent} less than last week'**
  String lessThanLastWeek(String percent);

  /// No description provided for @liabilityInsurance.
  ///
  /// In en, this message translates to:
  /// **'Liability insurance'**
  String get liabilityInsurance;

  /// No description provided for @liabilityInsuranceUntil.
  ///
  /// In en, this message translates to:
  /// **'Liability insurance until {date}'**
  String liabilityInsuranceUntil(String date);

  /// No description provided for @licence.
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get licence;

  /// No description provided for @licenceAndServices.
  ///
  /// In en, this message translates to:
  /// **'Licence and services'**
  String get licenceAndServices;

  /// No description provided for @licenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Licence number'**
  String get licenceNumber;

  /// No description provided for @licenceVerified.
  ///
  /// In en, this message translates to:
  /// **'Licence verified'**
  String get licenceVerified;

  /// No description provided for @likely.
  ///
  /// In en, this message translates to:
  /// **'Likely'**
  String get likely;

  /// No description provided for @likeThePhone.
  ///
  /// In en, this message translates to:
  /// **'Like the phone'**
  String get likeThePhone;

  /// No description provided for @limassolCy.
  ///
  /// In en, this message translates to:
  /// **'Limassol, CY'**
  String get limassolCy;

  /// No description provided for @limassolDistrictMap.
  ///
  /// In en, this message translates to:
  /// **'Limassol District map'**
  String get limassolDistrictMap;

  /// No description provided for @listed.
  ///
  /// In en, this message translates to:
  /// **'Listed'**
  String get listed;

  /// No description provided for @listedByTheOwner.
  ///
  /// In en, this message translates to:
  /// **'Listed by the owner'**
  String get listedByTheOwner;

  /// No description provided for @listing.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get listing;

  /// No description provided for @listingAndPriceDropAlerts.
  ///
  /// In en, this message translates to:
  /// **'Listing and price drop alerts'**
  String get listingAndPriceDropAlerts;

  /// No description provided for @listingByCode.
  ///
  /// In en, this message translates to:
  /// **'Listing by code'**
  String get listingByCode;

  /// No description provided for @listingCode.
  ///
  /// In en, this message translates to:
  /// **'Listing code: {code}'**
  String listingCode(String code);

  /// No description provided for @listingCompleteness.
  ///
  /// In en, this message translates to:
  /// **'Listing completeness'**
  String get listingCompleteness;

  /// No description provided for @listingFee.
  ///
  /// In en, this message translates to:
  /// **'Listing fee'**
  String get listingFee;

  /// No description provided for @listingFeeRefund.
  ///
  /// In en, this message translates to:
  /// **'Listing fee refund'**
  String get listingFeeRefund;

  /// No description provided for @listingNotFound.
  ///
  /// In en, this message translates to:
  /// **'Listing not found'**
  String get listingNotFound;

  /// No description provided for @listingPaused.
  ///
  /// In en, this message translates to:
  /// **'Listing paused'**
  String get listingPaused;

  /// No description provided for @listingQuota.
  ///
  /// In en, this message translates to:
  /// **'Listing quota'**
  String get listingQuota;

  /// No description provided for @listingRenewed.
  ///
  /// In en, this message translates to:
  /// **'Listing renewed'**
  String get listingRenewed;

  /// No description provided for @listingRules.
  ///
  /// In en, this message translates to:
  /// **'Listing rules'**
  String get listingRules;

  /// No description provided for @listings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get listings;

  /// No description provided for @listingsAndMessagesInYourLanguage.
  ///
  /// In en, this message translates to:
  /// **'Listings and messages in your language'**
  String get listingsAndMessagesInYourLanguage;

  /// No description provided for @listingsCloseToTheMarketPriceGetMoreMessagesAndYouCanChangeThePriceAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Listings close to the market price get more messages and you can change the price any time'**
  String get listingsCloseToTheMarketPriceGetMoreMessagesAndYouCanChangeThePriceAnyTime;

  /// No description provided for @listingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing} other{{count} listings}}'**
  String listingsCount(int count);

  /// No description provided for @listingsInTheDrawnArea.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing in the drawn area} other{{count} listings in the drawn area}}'**
  String listingsInTheDrawnArea(int count);

  /// No description provided for @listingsPricesTaxesAndCurrencyDependOnTheCountry.
  ///
  /// In en, this message translates to:
  /// **'Listings, prices, rules and costs follow the country.'**
  String get listingsPricesTaxesAndCurrencyDependOnTheCountry;

  /// No description provided for @listingStats.
  ///
  /// In en, this message translates to:
  /// **'Listing stats'**
  String get listingStats;

  /// No description provided for @listingStatus.
  ///
  /// In en, this message translates to:
  /// **'Listing status'**
  String get listingStatus;

  /// No description provided for @listingsUsed.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} listings used'**
  String listingsUsed(String used, String limit);

  /// No description provided for @listingsWith10PhotosOrMoreGetMoreViews.
  ///
  /// In en, this message translates to:
  /// **'Listings with 10 photos or more get more views.'**
  String get listingsWith10PhotosOrMoreGetMoreViews;

  /// No description provided for @listingsWithGoodPhotosGetThreeTimesMoreMessages.
  ///
  /// In en, this message translates to:
  /// **'Listings with good photos get three times more messages.'**
  String get listingsWithGoodPhotosGetThreeTimesMoreMessages;

  /// No description provided for @listingsWithYourFilters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing with your filters} other{{count} listings with your filters}}'**
  String listingsWithYourFilters(int count);

  /// No description provided for @listingTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing title'**
  String get listingTitle;

  /// No description provided for @listingType.
  ///
  /// In en, this message translates to:
  /// **'Listing type'**
  String get listingType;

  /// No description provided for @listingViews.
  ///
  /// In en, this message translates to:
  /// **'Listing views'**
  String get listingViews;

  /// No description provided for @listMyOwnProperty.
  ///
  /// In en, this message translates to:
  /// **'List my own property'**
  String get listMyOwnProperty;

  /// No description provided for @listOfListings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{List of 1 listing} other{List of {count} listings}}'**
  String listOfListings(int count);

  /// No description provided for @listSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get listSeparator;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get listView;

  /// No description provided for @loanAmount.
  ///
  /// In en, this message translates to:
  /// **'Loan amount'**
  String get loanAmount;

  /// No description provided for @loanAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Loan and payment'**
  String get loanAndPayment;

  /// No description provided for @loanPreApproval.
  ///
  /// In en, this message translates to:
  /// **'Loan pre-approval'**
  String get loanPreApproval;

  /// No description provided for @loanTermYears.
  ///
  /// In en, this message translates to:
  /// **'Loan term: {years} years'**
  String loanTermYears(String years);

  /// No description provided for @locationAndSurroundings.
  ///
  /// In en, this message translates to:
  /// **'Location and surroundings'**
  String get locationAndSurroundings;

  /// No description provided for @locationInTheBackground.
  ///
  /// In en, this message translates to:
  /// **'Location in the background'**
  String get locationInTheBackground;

  /// No description provided for @logoAndPastWork.
  ///
  /// In en, this message translates to:
  /// **'Logo and past work'**
  String get logoAndPastWork;

  /// No description provided for @longAndShortTerm.
  ///
  /// In en, this message translates to:
  /// **'Long and short term'**
  String get longAndShortTerm;

  /// No description provided for @longTermRent.
  ///
  /// In en, this message translates to:
  /// **'Long-term rent'**
  String get longTermRent;

  /// No description provided for @lookingForWorkOrAnExpert.
  ///
  /// In en, this message translates to:
  /// **'Looking for work or an expert'**
  String get lookingForWorkOrAnExpert;

  /// No description provided for @lowestPricePerArea.
  ///
  /// In en, this message translates to:
  /// **'Lowest price per area'**
  String get lowestPricePerArea;

  /// No description provided for @m2.
  ///
  /// In en, this message translates to:
  /// **'{area} m²'**
  String m2(String area);

  /// No description provided for @madeAPriceOffer.
  ///
  /// In en, this message translates to:
  /// **'Made a price offer'**
  String get madeAPriceOffer;

  /// No description provided for @mainClauses.
  ///
  /// In en, this message translates to:
  /// **'Main clauses'**
  String get mainClauses;

  /// No description provided for @makeAnOffer.
  ///
  /// In en, this message translates to:
  /// **'Make an offer'**
  String get makeAnOffer;

  /// No description provided for @makePriceOffers.
  ///
  /// In en, this message translates to:
  /// **'Make price offers'**
  String get makePriceOffers;

  /// No description provided for @manageListingsAndClients.
  ///
  /// In en, this message translates to:
  /// **'Manage listings and clients'**
  String get manageListingsAndClients;

  /// No description provided for @managementFee.
  ///
  /// In en, this message translates to:
  /// **'Management fee'**
  String get managementFee;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get manager;

  /// No description provided for @managersRunEverythingIncludingPaymentsAndMembers.
  ///
  /// In en, this message translates to:
  /// **'Managers run everything, including payments and members.'**
  String get managersRunEverythingIncludingPaymentsAndMembers;

  /// No description provided for @manageThePlan.
  ///
  /// In en, this message translates to:
  /// **'Manage the plan'**
  String get manageThePlan;

  /// No description provided for @markAsReceived.
  ///
  /// In en, this message translates to:
  /// **'Mark as received'**
  String get markAsReceived;

  /// No description provided for @markAsSoldOrRented.
  ///
  /// In en, this message translates to:
  /// **'Mark as sold or rented'**
  String get markAsSoldOrRented;

  /// No description provided for @markedAsPaid.
  ///
  /// In en, this message translates to:
  /// **'Marked as paid'**
  String get markedAsPaid;

  /// No description provided for @markedAsSoldOrRented.
  ///
  /// In en, this message translates to:
  /// **'Marked as sold or rented'**
  String get markedAsSoldOrRented;

  /// No description provided for @marketAndCurrency.
  ///
  /// In en, this message translates to:
  /// **'Market and currency'**
  String get marketAndCurrency;

  /// No description provided for @markStageDone.
  ///
  /// In en, this message translates to:
  /// **'Mark “{stage}” done'**
  String markStageDone(String stage);

  /// No description provided for @match.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String match(String percent);

  /// No description provided for @materialOrder.
  ///
  /// In en, this message translates to:
  /// **'Material order'**
  String get materialOrder;

  /// No description provided for @materialsAndSupply.
  ///
  /// In en, this message translates to:
  /// **'Materials and supply'**
  String get materialsAndSupply;

  /// No description provided for @materialsToday.
  ///
  /// In en, this message translates to:
  /// **'Materials today'**
  String get materialsToday;

  /// No description provided for @maximum.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get maximum;

  /// No description provided for @maybe.
  ///
  /// In en, this message translates to:
  /// **'Maybe'**
  String get maybe;

  /// No description provided for @measuredFromThePin.
  ///
  /// In en, this message translates to:
  /// **'Measured from the pin'**
  String get measuredFromThePin;

  /// No description provided for @membersOfLimit.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} members'**
  String membersOfLimit(String used, String limit);

  /// No description provided for @messageAnAgentFromAnyListingTheConversationShowsHere.
  ///
  /// In en, this message translates to:
  /// **'Message an agent from any listing; the conversation shows here.'**
  String get messageAnAgentFromAnyListingTheConversationShowsHere;

  /// No description provided for @messageTheAgent.
  ///
  /// In en, this message translates to:
  /// **'Message the agent'**
  String get messageTheAgent;

  /// No description provided for @messageTheBuyer.
  ///
  /// In en, this message translates to:
  /// **'Message the buyer'**
  String get messageTheBuyer;

  /// No description provided for @messageTheHost.
  ///
  /// In en, this message translates to:
  /// **'Message the host'**
  String get messageTheHost;

  /// No description provided for @messageTheLawyer.
  ///
  /// In en, this message translates to:
  /// **'Message the lawyer'**
  String get messageTheLawyer;

  /// No description provided for @messageTheOwner.
  ///
  /// In en, this message translates to:
  /// **'Message the owner'**
  String get messageTheOwner;

  /// No description provided for @messageThePro.
  ///
  /// In en, this message translates to:
  /// **'Message the pro'**
  String get messageThePro;

  /// No description provided for @messageTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Message the seller'**
  String get messageTheSeller;

  /// No description provided for @messageToTheClient.
  ///
  /// In en, this message translates to:
  /// **'Message to the client'**
  String get messageToTheClient;

  /// No description provided for @messageToTheEmployer.
  ///
  /// In en, this message translates to:
  /// **'Message to the employer'**
  String get messageToTheEmployer;

  /// No description provided for @messageToTheHostOptional.
  ///
  /// In en, this message translates to:
  /// **'Message to the host (optional)'**
  String get messageToTheHostOptional;

  /// No description provided for @messageToTheOwner.
  ///
  /// In en, this message translates to:
  /// **'Message to the owner'**
  String get messageToTheOwner;

  /// No description provided for @messageToTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Message to the seller'**
  String get messageToTheSeller;

  /// No description provided for @messenger.
  ///
  /// In en, this message translates to:
  /// **'Messenger'**
  String get messenger;

  /// No description provided for @metersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} m'**
  String metersCount(String count);

  /// No description provided for @metersShort.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get metersShort;

  /// No description provided for @millionShort.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get millionShort;

  /// No description provided for @minimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get minimum;

  /// No description provided for @minimumTerm.
  ///
  /// In en, this message translates to:
  /// **'Minimum term'**
  String get minimumTerm;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String minutesAgo(int count);

  /// No description provided for @monthlyIncomeOptional.
  ///
  /// In en, this message translates to:
  /// **'Monthly income (optional)'**
  String get monthlyIncomeOptional;

  /// No description provided for @monthlyPayment.
  ///
  /// In en, this message translates to:
  /// **'Monthly payment'**
  String get monthlyPayment;

  /// No description provided for @monthlyRentForAYearOrMore.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent, for a year or more'**
  String get monthlyRentForAYearOrMore;

  /// No description provided for @monthlyServiceCharge.
  ///
  /// In en, this message translates to:
  /// **'Monthly service charge'**
  String get monthlyServiceCharge;

  /// No description provided for @monthsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String monthsCount(int count);

  /// No description provided for @monthsText.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get monthsText;

  /// No description provided for @moreThanLastWeek.
  ///
  /// In en, this message translates to:
  /// **'{percent} more than last week'**
  String moreThanLastWeek(String percent);

  /// No description provided for @moreWaysToShowIt.
  ///
  /// In en, this message translates to:
  /// **'More ways to show it'**
  String get moreWaysToShowIt;

  /// No description provided for @mortgageLawyerAndValuer.
  ///
  /// In en, this message translates to:
  /// **'Mortgage, lawyer and valuer'**
  String get mortgageLawyerAndValuer;

  /// No description provided for @mortgageRegistration.
  ///
  /// In en, this message translates to:
  /// **'Mortgage registration'**
  String get mortgageRegistration;

  /// No description provided for @mostExpensiveFirst.
  ///
  /// In en, this message translates to:
  /// **'Most expensive first'**
  String get mostExpensiveFirst;

  /// No description provided for @mostSearchedDistrictsIn.
  ///
  /// In en, this message translates to:
  /// **'Most searched districts in {city}'**
  String mostSearchedDistrictsIn(String city);

  /// No description provided for @moveInDate.
  ///
  /// In en, this message translates to:
  /// **'Move-in date'**
  String get moveInDate;

  /// No description provided for @moveOut.
  ///
  /// In en, this message translates to:
  /// **'Move out'**
  String get moveOut;

  /// No description provided for @moveToStage.
  ///
  /// In en, this message translates to:
  /// **'Move to {stage}'**
  String moveToStage(String stage);

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccount;

  /// No description provided for @myActivity.
  ///
  /// In en, this message translates to:
  /// **'My activity'**
  String get myActivity;

  /// No description provided for @myAds.
  ///
  /// In en, this message translates to:
  /// **'My ads'**
  String get myAds;

  /// No description provided for @myData.
  ///
  /// In en, this message translates to:
  /// **'My data'**
  String get myData;

  /// No description provided for @myDeals.
  ///
  /// In en, this message translates to:
  /// **'My deals'**
  String get myDeals;

  /// No description provided for @myListings.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get myListings;

  /// No description provided for @myListingsAndTheirReview.
  ///
  /// In en, this message translates to:
  /// **'My listings and their review'**
  String get myListingsAndTheirReview;

  /// No description provided for @myOpenings.
  ///
  /// In en, this message translates to:
  /// **'My openings'**
  String get myOpenings;

  /// No description provided for @myPlan.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get myPlan;

  /// No description provided for @myPlansChanged.
  ///
  /// In en, this message translates to:
  /// **'My plans changed'**
  String get myPlansChanged;

  /// No description provided for @myProperties.
  ///
  /// In en, this message translates to:
  /// **'My properties'**
  String get myProperties;

  /// No description provided for @myRequests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRequests;

  /// No description provided for @myRequestsForPrices.
  ///
  /// In en, this message translates to:
  /// **'My requests for prices'**
  String get myRequestsForPrices;

  /// No description provided for @myTenancy.
  ///
  /// In en, this message translates to:
  /// **'My tenancy'**
  String get myTenancy;

  /// No description provided for @myVisits.
  ///
  /// In en, this message translates to:
  /// **'My visits'**
  String get myVisits;

  /// No description provided for @nameTheKindOfHomeTheAreaAndItsBestFeatureInAFewWords.
  ///
  /// In en, this message translates to:
  /// **'Name the kind of home the area and its best feature in a few words'**
  String get nameTheKindOfHomeTheAreaAndItsBestFeatureInAFewWords;

  /// No description provided for @nearbyPropertiesAndDirectionsToVisits.
  ///
  /// In en, this message translates to:
  /// **'Nearby properties and directions to visits'**
  String get nearbyPropertiesAndDirectionsToVisits;

  /// No description provided for @neededToMakeOffersPostListingsAndPromote.
  ///
  /// In en, this message translates to:
  /// **'Needed to make offers, post listings and promote.'**
  String get neededToMakeOffersPostListingsAndPromote;

  /// No description provided for @needsATruckWithACrane.
  ///
  /// In en, this message translates to:
  /// **'Needs a truck with a crane'**
  String get needsATruckWithACrane;

  /// No description provided for @negotiable.
  ///
  /// In en, this message translates to:
  /// **'Negotiable'**
  String get negotiable;

  /// No description provided for @negotiation.
  ///
  /// In en, this message translates to:
  /// **'Negotiation'**
  String get negotiation;

  /// No description provided for @netArea.
  ///
  /// In en, this message translates to:
  /// **'Net area'**
  String get netArea;

  /// No description provided for @netIncomeAYear.
  ///
  /// In en, this message translates to:
  /// **'Net income a year'**
  String get netIncomeAYear;

  /// No description provided for @netYield.
  ///
  /// In en, this message translates to:
  /// **'Net yield'**
  String get netYield;

  /// No description provided for @neverMissAChance.
  ///
  /// In en, this message translates to:
  /// **'Never miss a chance'**
  String get neverMissAChance;

  /// No description provided for @newApplications.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newApplications;

  /// No description provided for @newBookingRequest.
  ///
  /// In en, this message translates to:
  /// **'New booking request'**
  String get newBookingRequest;

  /// No description provided for @newBranch.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get newBranch;

  /// No description provided for @newCount.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String newCount(int count);

  /// No description provided for @newDateProposed.
  ///
  /// In en, this message translates to:
  /// **'New date proposed: {date}'**
  String newDateProposed(String date);

  /// No description provided for @newLeads.
  ///
  /// In en, this message translates to:
  /// **'New leads'**
  String get newLeads;

  /// No description provided for @newListing.
  ///
  /// In en, this message translates to:
  /// **'New listing'**
  String get newListing;

  /// No description provided for @newListingAlert.
  ///
  /// In en, this message translates to:
  /// **'New listing alert'**
  String get newListingAlert;

  /// No description provided for @newListingsForSavedSearches.
  ///
  /// In en, this message translates to:
  /// **'New listings for saved searches'**
  String get newListingsForSavedSearches;

  /// No description provided for @newListingsForYourSearches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new listing for your searches} other{{count} new listings for your searches}}'**
  String newListingsForYourSearches(int count);

  /// No description provided for @newListingsInYourFavoriteCities.
  ///
  /// In en, this message translates to:
  /// **'New listings in your favorite cities'**
  String get newListingsInYourFavoriteCities;

  /// No description provided for @newNotificationsAppearHere.
  ///
  /// In en, this message translates to:
  /// **'New notifications appear here.'**
  String get newNotificationsAppearHere;

  /// No description provided for @newOpening.
  ///
  /// In en, this message translates to:
  /// **'New opening'**
  String get newOpening;

  /// No description provided for @newPromotion.
  ///
  /// In en, this message translates to:
  /// **'New promotion'**
  String get newPromotion;

  /// No description provided for @newReport.
  ///
  /// In en, this message translates to:
  /// **'New report · {time}'**
  String newReport(String time);

  /// No description provided for @newRequests.
  ///
  /// In en, this message translates to:
  /// **'New requests'**
  String get newRequests;

  /// No description provided for @newsAndTips.
  ///
  /// In en, this message translates to:
  /// **'News and tips'**
  String get newsAndTips;

  /// No description provided for @newText.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newText;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @nextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get nextPage;

  /// No description provided for @nextRent.
  ///
  /// In en, this message translates to:
  /// **'Next rent'**
  String get nextRent;

  /// No description provided for @nextRoom.
  ///
  /// In en, this message translates to:
  /// **'Next room'**
  String get nextRoom;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next: {step}'**
  String nextStep(String step);

  /// No description provided for @nextSteps.
  ///
  /// In en, this message translates to:
  /// **'Next steps'**
  String get nextSteps;

  /// No description provided for @nextVisit.
  ///
  /// In en, this message translates to:
  /// **'Next visit: {time}'**
  String nextVisit(String time);

  /// No description provided for @niceToHave.
  ///
  /// In en, this message translates to:
  /// **'Nice to have'**
  String get niceToHave;

  /// No description provided for @nightlyWeeklyAndMonthly.
  ///
  /// In en, this message translates to:
  /// **'Nightly, weekly and monthly'**
  String get nightlyWeeklyAndMonthly;

  /// No description provided for @nightsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}}'**
  String nightsCount(int count);

  /// No description provided for @nightsTotal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night · {amount}} other{{count} nights · {amount}}}'**
  String nightsTotal(int count, String amount);

  /// No description provided for @noActiveListings.
  ///
  /// In en, this message translates to:
  /// **'No active listings'**
  String get noActiveListings;

  /// No description provided for @noAdvisorOfThisKindInYourAreaYet.
  ///
  /// In en, this message translates to:
  /// **'No advisor of this kind in your area yet'**
  String get noAdvisorOfThisKindInYourAreaYet;

  /// No description provided for @noAgentYet.
  ///
  /// In en, this message translates to:
  /// **'No agent yet'**
  String get noAgentYet;

  /// No description provided for @noAnswerFoundWriteToUs.
  ///
  /// In en, this message translates to:
  /// **'No answer found. Write to us.'**
  String get noAnswerFoundWriteToUs;

  /// No description provided for @nobodyAtThisStage.
  ///
  /// In en, this message translates to:
  /// **'Nobody at this stage'**
  String get nobodyAtThisStage;

  /// No description provided for @noChange.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get noChange;

  /// No description provided for @noChargeThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No charge this month'**
  String get noChargeThisMonth;

  /// No description provided for @noCityMeansTheWholeCountry.
  ///
  /// In en, this message translates to:
  /// **'No city means the whole country.'**
  String get noCityMeansTheWholeCountry;

  /// No description provided for @noDealsYet.
  ///
  /// In en, this message translates to:
  /// **'No deals yet'**
  String get noDealsYet;

  /// No description provided for @noDocumentsYet.
  ///
  /// In en, this message translates to:
  /// **'No documents yet'**
  String get noDocumentsYet;

  /// No description provided for @noFreeTimeThisDay.
  ///
  /// In en, this message translates to:
  /// **'No free time this day'**
  String get noFreeTimeThisDay;

  /// No description provided for @noLeadsInThisStage.
  ///
  /// In en, this message translates to:
  /// **'No leads in this stage'**
  String get noLeadsInThisStage;

  /// No description provided for @noListingsWithinAKilometre.
  ///
  /// In en, this message translates to:
  /// **'No listings within a kilometre of you'**
  String get noListingsWithinAKilometre;

  /// No description provided for @noListingsWithTheseFilters.
  ///
  /// In en, this message translates to:
  /// **'No listings with these filters'**
  String get noListingsWithTheseFilters;

  /// No description provided for @noLongerActive.
  ///
  /// In en, this message translates to:
  /// **'No longer active'**
  String get noLongerActive;

  /// No description provided for @noMarketFiguresYet.
  ///
  /// In en, this message translates to:
  /// **'No market figures yet'**
  String get noMarketFiguresYet;

  /// No description provided for @noMaterialsInYourStoreYet.
  ///
  /// In en, this message translates to:
  /// **'No materials in your store yet'**
  String get noMaterialsInYourStoreYet;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @noMunicipalWaterOrTaxDebtMayBeLeftOnTheHome.
  ///
  /// In en, this message translates to:
  /// **'No municipal, water or tax debt may be left on the home.'**
  String get noMunicipalWaterOrTaxDebtMayBeLeftOnTheHome;

  /// No description provided for @noNewRequests.
  ///
  /// In en, this message translates to:
  /// **'No new requests'**
  String get noNewRequests;

  /// No description provided for @noNoticesYet.
  ///
  /// In en, this message translates to:
  /// **'No notices yet'**
  String get noNoticesYet;

  /// No description provided for @noNotificationsHere.
  ///
  /// In en, this message translates to:
  /// **'No notifications here'**
  String get noNotificationsHere;

  /// No description provided for @noOffersYet.
  ///
  /// In en, this message translates to:
  /// **'No offers yet'**
  String get noOffersYet;

  /// No description provided for @noOneMessagesOnly.
  ///
  /// In en, this message translates to:
  /// **'No one (messages only)'**
  String get noOneMessagesOnly;

  /// No description provided for @noOpeningsForThisGoalInYourAreaYet.
  ///
  /// In en, this message translates to:
  /// **'No openings for this goal in your area yet'**
  String get noOpeningsForThisGoalInYourAreaYet;

  /// No description provided for @noOpeningsFound.
  ///
  /// In en, this message translates to:
  /// **'No openings found'**
  String get noOpeningsFound;

  /// No description provided for @noOpeningsYet.
  ///
  /// In en, this message translates to:
  /// **'No openings yet'**
  String get noOpeningsYet;

  /// No description provided for @noPastVisits.
  ///
  /// In en, this message translates to:
  /// **'No past visits'**
  String get noPastVisits;

  /// No description provided for @noPaymentsYet.
  ///
  /// In en, this message translates to:
  /// **'No payments yet'**
  String get noPaymentsYet;

  /// No description provided for @noPhotosYet.
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get noPhotosYet;

  /// No description provided for @noPriceIsSetForThisPlacementYet.
  ///
  /// In en, this message translates to:
  /// **'No price is set for this placement yet.'**
  String get noPriceIsSetForThisPlacementYet;

  /// No description provided for @noPricesYet.
  ///
  /// In en, this message translates to:
  /// **'No prices yet'**
  String get noPricesYet;

  /// No description provided for @noProFoundHere.
  ///
  /// In en, this message translates to:
  /// **'No pro found here'**
  String get noProFoundHere;

  /// No description provided for @noProjectsFound.
  ///
  /// In en, this message translates to:
  /// **'No projects found'**
  String get noProjectsFound;

  /// No description provided for @noProOfThisKindInYourCityYet.
  ///
  /// In en, this message translates to:
  /// **'No pro of this kind in your city yet.'**
  String get noProOfThisKindInYourCityYet;

  /// No description provided for @noReceiptsYet.
  ///
  /// In en, this message translates to:
  /// **'No receipts yet'**
  String get noReceiptsYet;

  /// No description provided for @noReportYet.
  ///
  /// In en, this message translates to:
  /// **'No report yet'**
  String get noReportYet;

  /// No description provided for @noRequestsYet.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get noRequestsYet;

  /// No description provided for @noResultFor.
  ///
  /// In en, this message translates to:
  /// **'No result for “{query}”'**
  String noResultFor(String query);

  /// No description provided for @noServiceFoundFor.
  ///
  /// In en, this message translates to:
  /// **'No service found for “{query}”'**
  String noServiceFoundFor(String query);

  /// No description provided for @noSunglassesOrHatTurnYourHeadSlowlyWhenAsked.
  ///
  /// In en, this message translates to:
  /// **'No sunglasses or hat; turn your head slowly when asked.'**
  String get noSunglassesOrHatTurnYourHeadSlowlyWhenAsked;

  /// No description provided for @noSupplierInYourCityYet.
  ///
  /// In en, this message translates to:
  /// **'No supplier in your city yet.'**
  String get noSupplierInYourCityYet;

  /// No description provided for @noSupplierInYourCountryYet.
  ///
  /// In en, this message translates to:
  /// **'No supplier in your country yet'**
  String get noSupplierInYourCountryYet;

  /// No description provided for @noSupplierYet.
  ///
  /// In en, this message translates to:
  /// **'No supplier yet'**
  String get noSupplierYet;

  /// No description provided for @notAddedYet.
  ///
  /// In en, this message translates to:
  /// **'Not added yet'**
  String get notAddedYet;

  /// No description provided for @notChosen.
  ///
  /// In en, this message translates to:
  /// **'Not chosen'**
  String get notChosen;

  /// No description provided for @noteForTheAgent.
  ///
  /// In en, this message translates to:
  /// **'Note for the agent'**
  String get noteForTheAgent;

  /// No description provided for @noteForTheSuppliersOptional.
  ///
  /// In en, this message translates to:
  /// **'Note for the suppliers (optional)'**
  String get noteForTheSuppliersOptional;

  /// No description provided for @notFreeOnTheseDates.
  ///
  /// In en, this message translates to:
  /// **'Not free on these dates'**
  String get notFreeOnTheseDates;

  /// No description provided for @notGiven.
  ///
  /// In en, this message translates to:
  /// **'Not given'**
  String get notGiven;

  /// No description provided for @nothingFoundWithin2Km.
  ///
  /// In en, this message translates to:
  /// **'Nothing found within 2 km'**
  String get nothingFoundWithin2Km;

  /// No description provided for @nothingFreeForTheseDates.
  ///
  /// In en, this message translates to:
  /// **'Nothing free for these dates'**
  String get nothingFreeForTheseDates;

  /// No description provided for @nothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get nothingHere;

  /// No description provided for @nothingLeftForToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing left for today'**
  String get nothingLeftForToday;

  /// No description provided for @nothingSavedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet'**
  String get nothingSavedYet;

  /// No description provided for @notices.
  ///
  /// In en, this message translates to:
  /// **'Notices'**
  String get notices;

  /// No description provided for @notificationsAreOffOnThisPhone.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off on this phone'**
  String get notificationsAreOffOnThisPhone;

  /// No description provided for @notifyMe.
  ///
  /// In en, this message translates to:
  /// **'Notify me'**
  String get notifyMe;

  /// No description provided for @notifyMeWhenASimilarOneComes.
  ///
  /// In en, this message translates to:
  /// **'Notify me when a similar one comes'**
  String get notifyMeWhenASimilarOneComes;

  /// No description provided for @notOnAtlas.
  ///
  /// In en, this message translates to:
  /// **'Not on Atlas'**
  String get notOnAtlas;

  /// No description provided for @notPaidYet.
  ///
  /// In en, this message translates to:
  /// **'Not paid yet'**
  String get notPaidYet;

  /// No description provided for @notRented.
  ///
  /// In en, this message translates to:
  /// **'Not rented'**
  String get notRented;

  /// No description provided for @notSetYet.
  ///
  /// In en, this message translates to:
  /// **'Not set yet'**
  String get notSetYet;

  /// No description provided for @notSignedYet.
  ///
  /// In en, this message translates to:
  /// **'Not signed yet'**
  String get notSignedYet;

  /// No description provided for @notStartedYet.
  ///
  /// In en, this message translates to:
  /// **'Not started yet'**
  String get notStartedYet;

  /// No description provided for @notSure.
  ///
  /// In en, this message translates to:
  /// **'Not sure'**
  String get notSure;

  /// No description provided for @notUploadedYet.
  ///
  /// In en, this message translates to:
  /// **'Not uploaded yet'**
  String get notUploadedYet;

  /// No description provided for @noUpcomingVisits.
  ///
  /// In en, this message translates to:
  /// **'No upcoming visits'**
  String get noUpcomingVisits;

  /// No description provided for @noWorkPhotosYet.
  ///
  /// In en, this message translates to:
  /// **'No work photos yet'**
  String get noWorkPhotosYet;

  /// No description provided for @nowStage.
  ///
  /// In en, this message translates to:
  /// **'Now: {stage}'**
  String nowStage(String stage);

  /// No description provided for @nowYouCan.
  ///
  /// In en, this message translates to:
  /// **'Now you can'**
  String get nowYouCan;

  /// No description provided for @numberOfPeople.
  ///
  /// In en, this message translates to:
  /// **'Number of people'**
  String get numberOfPeople;

  /// No description provided for @occupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get occupation;

  /// No description provided for @offer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get offer;

  /// No description provided for @offered.
  ///
  /// In en, this message translates to:
  /// **'Offered'**
  String get offered;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offers;

  /// No description provided for @offerValidFor.
  ///
  /// In en, this message translates to:
  /// **'Offer valid for'**
  String get offerValidFor;

  /// No description provided for @officialSalePricesAreNotAvailableInThisCountryYetTheChartUsesAtlasListings.
  ///
  /// In en, this message translates to:
  /// **'Official sale prices are not available in this country yet. The chart uses Atlas listings.'**
  String get officialSalePricesAreNotAvailableInThisCountryYetTheChartUsesAtlasListings;

  /// No description provided for @onADate.
  ///
  /// In en, this message translates to:
  /// **'On a date'**
  String get onADate;

  /// No description provided for @onceADay.
  ///
  /// In en, this message translates to:
  /// **'once a day'**
  String get onceADay;

  /// No description provided for @onceAWeek.
  ///
  /// In en, this message translates to:
  /// **'once a week'**
  String get onceAWeek;

  /// No description provided for @oneActiveListingInEachField.
  ///
  /// In en, this message translates to:
  /// **'One active listing in each field'**
  String get oneActiveListingInEachField;

  /// No description provided for @oneActiveListingInEachFieldIsFree.
  ///
  /// In en, this message translates to:
  /// **'One active listing in each field is free.'**
  String get oneActiveListingInEachFieldIsFree;

  /// No description provided for @oneFreeListingInEachField.
  ///
  /// In en, this message translates to:
  /// **'One free listing in each field'**
  String get oneFreeListingInEachField;

  /// No description provided for @oneFreeListingInEveryField.
  ///
  /// In en, this message translates to:
  /// **'One free listing in every field'**
  String get oneFreeListingInEveryField;

  /// No description provided for @oneMoreListingFor30Days.
  ///
  /// In en, this message translates to:
  /// **'One more listing for 30 days'**
  String get oneMoreListingFor30Days;

  /// No description provided for @oneYear.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get oneYear;

  /// No description provided for @onFloorOf.
  ///
  /// In en, this message translates to:
  /// **'On floor {floor} of {floors}.'**
  String onFloorOf(String floor, String floors);

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @onlineContractAndSafeDeposit.
  ///
  /// In en, this message translates to:
  /// **'Online contract and safe deposit'**
  String get onlineContractAndSafeDeposit;

  /// No description provided for @onlyGuestsWhoStayedCanWriteAReview.
  ///
  /// In en, this message translates to:
  /// **'Only guests who stayed can write a review, within 14 days of leaving.'**
  String get onlyGuestsWhoStayedCanWriteAReview;

  /// No description provided for @onlyInForYou.
  ///
  /// In en, this message translates to:
  /// **'only in “For you”'**
  String get onlyInForYou;

  /// No description provided for @onlyOnYourPhoneNoPictureIsSavedOrSent.
  ///
  /// In en, this message translates to:
  /// **'Only on your phone; no picture is saved or sent'**
  String get onlyOnYourPhoneNoPictureIsSavedOrSent;

  /// No description provided for @onlyProjectsWithABankGuarantee.
  ///
  /// In en, this message translates to:
  /// **'Only projects with a bank guarantee'**
  String get onlyProjectsWithABankGuarantee;

  /// No description provided for @onlyTheAtlasReviewersSeeYourDocumentsBuyersSeeOnlyTheVerifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Only the Atlas reviewers see your documents; buyers see only the verified badge.'**
  String get onlyTheAtlasReviewersSeeYourDocumentsBuyersSeeOnlyTheVerifiedBadge;

  /// No description provided for @onlyTheAtlasReviewTeamSeesThesePhotosOthersSeeOnlyTheVerifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Only the Atlas review team sees these photos; others see only the verified badge.'**
  String get onlyTheAtlasReviewTeamSeesThesePhotosOthersSeeOnlyTheVerifiedBadge;

  /// No description provided for @onlyTheOwnerSeesYourApplicationAndFiles.
  ///
  /// In en, this message translates to:
  /// **'Only the owner sees your application and files.'**
  String get onlyTheOwnerSeesYourApplicationAndFiles;

  /// No description provided for @onlyThisAdvisorSeesYourQuestionAndPhone.
  ///
  /// In en, this message translates to:
  /// **'Only this advisor sees your question and phone.'**
  String get onlyThisAdvisorSeesYourQuestionAndPhone;

  /// No description provided for @onlyThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Only this device'**
  String get onlyThisDevice;

  /// No description provided for @onlyThisEmployerSeesYourResumeAndMessage.
  ///
  /// In en, this message translates to:
  /// **'Only this employer sees your resume and message.'**
  String get onlyThisEmployerSeesYourResumeAndMessage;

  /// No description provided for @onlyUrgentNotificationsComeThen.
  ///
  /// In en, this message translates to:
  /// **'Only urgent notifications come then.'**
  String get onlyUrgentNotificationsComeThen;

  /// No description provided for @onlyVerified.
  ///
  /// In en, this message translates to:
  /// **'Only verified'**
  String get onlyVerified;

  /// No description provided for @onlyVerifiedListings.
  ///
  /// In en, this message translates to:
  /// **'Only verified listings'**
  String get onlyVerifiedListings;

  /// No description provided for @onlyWhenYouBuyWithALoanTheBankHoldsARightOnTheDeedUntilItIsRepaid.
  ///
  /// In en, this message translates to:
  /// **'Only when you buy with a loan; the bank holds a right on the deed until it is repaid.'**
  String get onlyWhenYouBuyWithALoanTheBankHoldsARightOnTheDeedUntilItIsRepaid;

  /// No description provided for @onlyWithARegisteredLicence.
  ///
  /// In en, this message translates to:
  /// **'Only with a registered licence'**
  String get onlyWithARegisteredLicence;

  /// No description provided for @onSchedule.
  ///
  /// In en, this message translates to:
  /// **'On schedule'**
  String get onSchedule;

  /// No description provided for @onTheMap.
  ///
  /// In en, this message translates to:
  /// **'On the map'**
  String get onTheMap;

  /// No description provided for @onTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get onTheWay;

  /// No description provided for @onTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get onTime;

  /// No description provided for @onTimePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% delivered on time'**
  String onTimePercent(String percent);

  /// No description provided for @openAProfessionalProfile.
  ///
  /// In en, this message translates to:
  /// **'Open a professional profile'**
  String get openAProfessionalProfile;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get opening;

  /// No description provided for @openingsNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'{count} openings, newest first'**
  String openingsNewestFirst(String count);

  /// No description provided for @openingsWithPayGetMoreApplicants.
  ///
  /// In en, this message translates to:
  /// **'Openings with pay get more applicants.'**
  String get openingsWithPayGetMoreApplicants;

  /// No description provided for @openTheConversation.
  ///
  /// In en, this message translates to:
  /// **'Open the conversation'**
  String get openTheConversation;

  /// No description provided for @opportunities.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get opportunities;

  /// No description provided for @orderAccepted.
  ///
  /// In en, this message translates to:
  /// **'Order accepted'**
  String get orderAccepted;

  /// No description provided for @orderCode.
  ///
  /// In en, this message translates to:
  /// **'Order {code}'**
  String orderCode(String code);

  /// No description provided for @orderNow.
  ///
  /// In en, this message translates to:
  /// **'Order now'**
  String get orderNow;

  /// No description provided for @originalText.
  ///
  /// In en, this message translates to:
  /// **'Original text'**
  String get originalText;

  /// No description provided for @orOfferANewPrice.
  ///
  /// In en, this message translates to:
  /// **'Or offer a new price'**
  String get orOfferANewPrice;

  /// No description provided for @otherLanguages.
  ///
  /// In en, this message translates to:
  /// **'Other languages'**
  String get otherLanguages;

  /// No description provided for @ourTeamChecksForPhoneNumbersAndWatermarks.
  ///
  /// In en, this message translates to:
  /// **'Our team checks for phone numbers and watermarks.'**
  String get ourTeamChecksForPhoneNumbersAndWatermarks;

  /// No description provided for @ourTeamChecksItSoonTrackingNumber.
  ///
  /// In en, this message translates to:
  /// **'Our team checks it soon. Tracking number: {number}'**
  String ourTeamChecksItSoonTrackingNumber(String number);

  /// No description provided for @ownershipAndPropertyDetailsHaveBeenChecked.
  ///
  /// In en, this message translates to:
  /// **'Ownership and property details have been checked'**
  String get ownershipAndPropertyDetailsHaveBeenChecked;

  /// No description provided for @ownershipVerified.
  ///
  /// In en, this message translates to:
  /// **'Ownership verified'**
  String get ownershipVerified;

  /// No description provided for @ownersPowerOfAttorney.
  ///
  /// In en, this message translates to:
  /// **'Owner\'s power of attorney'**
  String get ownersPowerOfAttorney;

  /// No description provided for @packing.
  ///
  /// In en, this message translates to:
  /// **'Packing'**
  String get packing;

  /// No description provided for @paidAutomaticallyOnTheDay.
  ///
  /// In en, this message translates to:
  /// **'Paid automatically on the day.'**
  String get paidAutomaticallyOnTheDay;

  /// No description provided for @paidFor.
  ///
  /// In en, this message translates to:
  /// **'{amount} paid for {item}'**
  String paidFor(String amount, String item);

  /// No description provided for @panel.
  ///
  /// In en, this message translates to:
  /// **'Panel'**
  String get panel;

  /// No description provided for @passwordSaved.
  ///
  /// In en, this message translates to:
  /// **'Password saved'**
  String get passwordSaved;

  /// No description provided for @pastWork.
  ///
  /// In en, this message translates to:
  /// **'Past work'**
  String get pastWork;

  /// No description provided for @pauseOrCloseTheOtherListingOfThisField.
  ///
  /// In en, this message translates to:
  /// **'Pause or close the other listing of this field.'**
  String get pauseOrCloseTheOtherListingOfThisField;

  /// No description provided for @pauseTheListing.
  ///
  /// In en, this message translates to:
  /// **'Pause the listing'**
  String get pauseTheListing;

  /// No description provided for @payAgain.
  ///
  /// In en, this message translates to:
  /// **'Pay again'**
  String get payAgain;

  /// No description provided for @payASmallListingFeeOrUseAPlanToPublishIt.
  ///
  /// In en, this message translates to:
  /// **'Pay a small listing fee or use a plan to publish it.'**
  String get payASmallListingFeeOrUseAPlanToPublishIt;

  /// No description provided for @payFrom.
  ///
  /// In en, this message translates to:
  /// **'Pay from'**
  String get payFrom;

  /// No description provided for @paymentCompleted.
  ///
  /// In en, this message translates to:
  /// **'Payment completed'**
  String get paymentCompleted;

  /// No description provided for @paymentPlan.
  ///
  /// In en, this message translates to:
  /// **'Payment plan'**
  String get paymentPlan;

  /// No description provided for @paymentPlanOfUnit.
  ///
  /// In en, this message translates to:
  /// **'Payment plan of unit {unit}'**
  String paymentPlanOfUnit(String unit);

  /// No description provided for @paymentsAndSubscription.
  ///
  /// In en, this message translates to:
  /// **'Payments and subscription'**
  String get paymentsAndSubscription;

  /// No description provided for @paymentsAndWallet.
  ///
  /// In en, this message translates to:
  /// **'Payments and wallet'**
  String get paymentsAndWallet;

  /// No description provided for @paymentSchedule.
  ///
  /// In en, this message translates to:
  /// **'Payment schedule'**
  String get paymentSchedule;

  /// No description provided for @paymentsSecurityAndChangesToTheRulesAlwaysReachYou.
  ///
  /// In en, this message translates to:
  /// **'Payments, security and changes to the rules always reach you.'**
  String get paymentsSecurityAndChangesToTheRulesAlwaysReachYou;

  /// No description provided for @paysOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Pays on delivery'**
  String get paysOnDelivery;

  /// No description provided for @payTheOwnerDirectlyByTheDay.
  ///
  /// In en, this message translates to:
  /// **'Pay the owner directly by the day.'**
  String get payTheOwnerDirectlyByTheDay;

  /// No description provided for @payTo.
  ///
  /// In en, this message translates to:
  /// **'Pay to'**
  String get payTo;

  /// No description provided for @payWithin7DaysOrListingsAboveTheFreeOnesArePaused.
  ///
  /// In en, this message translates to:
  /// **'Pay within 7 days, or listings above the free ones are paused.'**
  String get payWithin7DaysOrListingsAboveTheFreeOnesArePaused;

  /// No description provided for @peopleCount.
  ///
  /// In en, this message translates to:
  /// **'{count} people'**
  String peopleCount(int count);

  /// No description provided for @peopleIHaveMessaged.
  ///
  /// In en, this message translates to:
  /// **'People I have messaged'**
  String get peopleIHaveMessaged;

  /// No description provided for @peopleInTheDeal.
  ///
  /// In en, this message translates to:
  /// **'People in the deal'**
  String get peopleInTheDeal;

  /// No description provided for @per.
  ///
  /// In en, this message translates to:
  /// **'per {unit}'**
  String per(String unit);

  /// No description provided for @percentBack.
  ///
  /// In en, this message translates to:
  /// **'{percent}% back'**
  String percentBack(String percent);

  /// No description provided for @percentBuilt.
  ///
  /// In en, this message translates to:
  /// **'{percent} built'**
  String percentBuilt(String percent);

  /// No description provided for @percentLessThanTheAreaAverage.
  ///
  /// In en, this message translates to:
  /// **'{percent} less than the area average'**
  String percentLessThanTheAreaAverage(String percent);

  /// No description provided for @percentMoreThanTheAreaAverage.
  ///
  /// In en, this message translates to:
  /// **'{percent} more than the area average'**
  String percentMoreThanTheAreaAverage(String percent);

  /// No description provided for @percentUnderTheAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'{percent} under the asking price'**
  String percentUnderTheAskingPrice(String percent);

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'{amount} per day'**
  String perDay(String amount);

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get perMonth;

  /// No description provided for @perSquareMeter.
  ///
  /// In en, this message translates to:
  /// **'per m²'**
  String get perSquareMeter;

  /// No description provided for @petsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Pets allowed'**
  String get petsAllowed;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @photoOfTheDocument.
  ///
  /// In en, this message translates to:
  /// **'Photo of the document'**
  String get photoOfTheDocument;

  /// No description provided for @photoOptional.
  ///
  /// In en, this message translates to:
  /// **'Photo (optional)'**
  String get photoOptional;

  /// No description provided for @photoReport.
  ///
  /// In en, this message translates to:
  /// **'Photo report'**
  String get photoReport;

  /// No description provided for @photos360.
  ///
  /// In en, this message translates to:
  /// **'360° photos'**
  String get photos360;

  /// No description provided for @photosAndVideo.
  ///
  /// In en, this message translates to:
  /// **'Photos and video'**
  String get photosAndVideo;

  /// No description provided for @photosAreLandscape.
  ///
  /// In en, this message translates to:
  /// **'Photos are landscape'**
  String get photosAreLandscape;

  /// No description provided for @photosAreSharpEnough.
  ///
  /// In en, this message translates to:
  /// **'Photos are sharp enough'**
  String get photosAreSharpEnough;

  /// No description provided for @photosCount.
  ///
  /// In en, this message translates to:
  /// **'Photos ({count})'**
  String photosCount(int count);

  /// No description provided for @photosOfAtLeast.
  ///
  /// In en, this message translates to:
  /// **'{count} photos of at least {min}'**
  String photosOfAtLeast(String count, String min);

  /// No description provided for @photosOfTheLastReport.
  ///
  /// In en, this message translates to:
  /// **'Photos of the last report'**
  String get photosOfTheLastReport;

  /// No description provided for @pick2To4Listings.
  ///
  /// In en, this message translates to:
  /// **'Pick 2 to 4 listings'**
  String get pick2To4Listings;

  /// No description provided for @piece.
  ///
  /// In en, this message translates to:
  /// **'piece'**
  String get piece;

  /// No description provided for @placement.
  ///
  /// In en, this message translates to:
  /// **'Placement'**
  String get placement;

  /// No description provided for @placesCountTotalPriceWithAllCosts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place · total price for {nights} nights, all in} other{{count} places · total price for {nights} nights, all in}}'**
  String placesCountTotalPriceWithAllCosts(int count, int nights);

  /// No description provided for @planAndWallet.
  ///
  /// In en, this message translates to:
  /// **'Plan and wallet'**
  String get planAndWallet;

  /// No description provided for @planName.
  ///
  /// In en, this message translates to:
  /// **'{plan} plan'**
  String planName(String plan);

  /// No description provided for @plansAndPrices.
  ///
  /// In en, this message translates to:
  /// **'Plans and prices'**
  String get plansAndPrices;

  /// No description provided for @plateNumber.
  ///
  /// In en, this message translates to:
  /// **'Plate number'**
  String get plateNumber;

  /// No description provided for @pleaseSendClearerPhotos.
  ///
  /// In en, this message translates to:
  /// **'Please send clearer photos.'**
  String get pleaseSendClearerPhotos;

  /// No description provided for @plumbingElectricalAirConditioningAndPainting.
  ///
  /// In en, this message translates to:
  /// **'Plumbing, electrical, air conditioning and painting'**
  String get plumbingElectricalAirConditioningAndPainting;

  /// No description provided for @pointTheCameraAtTheStreetPricesAndDistancesOfNearbyListingsShowOnTheBuildings.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the street; prices and distances of nearby listings show on the buildings.'**
  String get pointTheCameraAtTheStreetPricesAndDistancesOfNearbyListingsShowOnTheBuildings;

  /// No description provided for @pool.
  ///
  /// In en, this message translates to:
  /// **'Pool'**
  String get pool;

  /// No description provided for @popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popular;

  /// No description provided for @possible.
  ///
  /// In en, this message translates to:
  /// **'Possible'**
  String get possible;

  /// No description provided for @possibleRentPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Possible rent per month'**
  String get possibleRentPerMonth;

  /// No description provided for @postAJob.
  ///
  /// In en, this message translates to:
  /// **'Post a job'**
  String get postAJob;

  /// No description provided for @postAListing.
  ///
  /// In en, this message translates to:
  /// **'Post a listing'**
  String get postAListing;

  /// No description provided for @postANewListing.
  ///
  /// In en, this message translates to:
  /// **'Post a new listing'**
  String get postANewListing;

  /// No description provided for @postListings.
  ///
  /// In en, this message translates to:
  /// **'Post listings'**
  String get postListings;

  /// No description provided for @postYourFirstListing.
  ///
  /// In en, this message translates to:
  /// **'Post your first listing'**
  String get postYourFirstListing;

  /// No description provided for @powerOfAttorneyToTheLawyerForTheTransferDay.
  ///
  /// In en, this message translates to:
  /// **'Power of attorney to the lawyer for the transfer day'**
  String get powerOfAttorneyToTheLawyerForTheTransferDay;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @presaleAndProjects.
  ///
  /// In en, this message translates to:
  /// **'Presale and projects'**
  String get presaleAndProjects;

  /// No description provided for @presaleAndProjectsUnderConstruction.
  ///
  /// In en, this message translates to:
  /// **'Presale and projects under construction'**
  String get presaleAndProjectsUnderConstruction;

  /// No description provided for @presaleMeans.
  ///
  /// In en, this message translates to:
  /// **'Presale means…'**
  String get presaleMeans;

  /// No description provided for @presaleProjects.
  ///
  /// In en, this message translates to:
  /// **'Presale projects'**
  String get presaleProjects;

  /// No description provided for @presaleProjectsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} presale projects'**
  String presaleProjectsCount(String count);

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @previousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get previousPage;

  /// No description provided for @priceAlertsAreOff.
  ///
  /// In en, this message translates to:
  /// **'Price alerts are off'**
  String get priceAlertsAreOff;

  /// No description provided for @priceAndCosts.
  ///
  /// In en, this message translates to:
  /// **'Price and costs'**
  String get priceAndCosts;

  /// No description provided for @priceChangeAlert.
  ///
  /// In en, this message translates to:
  /// **'Price change alert'**
  String get priceChangeAlert;

  /// No description provided for @priceChanged.
  ///
  /// In en, this message translates to:
  /// **'Price changed'**
  String get priceChanged;

  /// No description provided for @priceChangesOfSavedListings.
  ///
  /// In en, this message translates to:
  /// **'Price changes of saved listings'**
  String get priceChangesOfSavedListings;

  /// No description provided for @priceDetails.
  ///
  /// In en, this message translates to:
  /// **'Price details'**
  String get priceDetails;

  /// No description provided for @priceDropped.
  ///
  /// In en, this message translates to:
  /// **'Price dropped'**
  String get priceDropped;

  /// No description provided for @priceDropsInYourSaves.
  ///
  /// In en, this message translates to:
  /// **'Price drops in your saves'**
  String get priceDropsInYourSaves;

  /// No description provided for @priceGrowth.
  ///
  /// In en, this message translates to:
  /// **'Price growth'**
  String get priceGrowth;

  /// No description provided for @priceInOtherCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Price in other currencies'**
  String get priceInOtherCurrencies;

  /// No description provided for @priceInTheMarket.
  ///
  /// In en, this message translates to:
  /// **'Price in the market'**
  String get priceInTheMarket;

  /// No description provided for @priceOffers.
  ///
  /// In en, this message translates to:
  /// **'Price offers'**
  String get priceOffers;

  /// No description provided for @pricePaid.
  ///
  /// In en, this message translates to:
  /// **'Price paid'**
  String get pricePaid;

  /// No description provided for @pricePerArea.
  ///
  /// In en, this message translates to:
  /// **'{price} per {unit}'**
  String pricePerArea(String price, String unit);

  /// No description provided for @pricePerUnit.
  ///
  /// In en, this message translates to:
  /// **'Price per unit'**
  String get pricePerUnit;

  /// No description provided for @priceQuotesOrdersAndDelivery.
  ///
  /// In en, this message translates to:
  /// **'Price quotes, orders and delivery'**
  String get priceQuotesOrdersAndDelivery;

  /// No description provided for @pricesAreFixedBeforeYouBookYouPayTheProDirectlyAfterTheWork.
  ///
  /// In en, this message translates to:
  /// **'Prices are fixed before you book. You pay the pro directly after the work.'**
  String get pricesAreFixedBeforeYouBookYouPayTheProDirectlyAfterTheWork;

  /// No description provided for @pricesArrivedOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} prices arrived'**
  String pricesArrivedOf(int count, int total);

  /// No description provided for @pricesIn.
  ///
  /// In en, this message translates to:
  /// **'Prices in {currency}'**
  String pricesIn(String currency);

  /// No description provided for @pricesIncludeVat.
  ///
  /// In en, this message translates to:
  /// **'Prices include VAT.'**
  String get pricesIncludeVat;

  /// No description provided for @pricesInThisAreaFellPercentInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'Prices in this area fell {percent} in this period.'**
  String pricesInThisAreaFellPercentInThisPeriod(String percent);

  /// No description provided for @pricesInThisAreaRosePercentInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'Prices in this area rose {percent} in this period.'**
  String pricesInThisAreaRosePercentInThisPeriod(String percent);

  /// No description provided for @priceWithThisPlan.
  ///
  /// In en, this message translates to:
  /// **'Price with this plan'**
  String get priceWithThisPlan;

  /// No description provided for @pricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get pricing;

  /// No description provided for @printableCopy.
  ///
  /// In en, this message translates to:
  /// **'Printable copy'**
  String get printableCopy;

  /// No description provided for @privacyAndSecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy and security'**
  String get privacyAndSecurity;

  /// No description provided for @pro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get pro;

  /// No description provided for @professionalism.
  ///
  /// In en, this message translates to:
  /// **'Professionalism'**
  String get professionalism;

  /// No description provided for @professionalPanel.
  ///
  /// In en, this message translates to:
  /// **'Professional panel'**
  String get professionalPanel;

  /// No description provided for @professionalProfile.
  ///
  /// In en, this message translates to:
  /// **'Professional profile'**
  String get professionalProfile;

  /// No description provided for @professionals.
  ///
  /// In en, this message translates to:
  /// **'Professionals'**
  String get professionals;

  /// No description provided for @projectListings.
  ///
  /// In en, this message translates to:
  /// **'Project listings'**
  String get projectListings;

  /// No description provided for @projectsAndDeliveryRecord.
  ///
  /// In en, this message translates to:
  /// **'Projects and delivery record'**
  String get projectsAndDeliveryRecord;

  /// No description provided for @projectsAndPresale.
  ///
  /// In en, this message translates to:
  /// **'Projects and presale'**
  String get projectsAndPresale;

  /// No description provided for @projectsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 project} other{{count} projects}}'**
  String projectsCount(int count);

  /// No description provided for @projectsOnTimeLate.
  ///
  /// In en, this message translates to:
  /// **'Projects on time: {onTime} · late: {late}'**
  String projectsOnTimeLate(String onTime, String late);

  /// No description provided for @promote.
  ///
  /// In en, this message translates to:
  /// **'Promote'**
  String get promote;

  /// No description provided for @promoteAgain.
  ///
  /// In en, this message translates to:
  /// **'Promote again'**
  String get promoteAgain;

  /// No description provided for @promoteTheListing.
  ///
  /// In en, this message translates to:
  /// **'Promote the listing'**
  String get promoteTheListing;

  /// No description provided for @promotion.
  ///
  /// In en, this message translates to:
  /// **'Promotion'**
  String get promotion;

  /// No description provided for @promotionAndProfessionalWork.
  ///
  /// In en, this message translates to:
  /// **'Promotion and professional work'**
  String get promotionAndProfessionalWork;

  /// No description provided for @promotionRefund.
  ///
  /// In en, this message translates to:
  /// **'Promotion refund'**
  String get promotionRefund;

  /// No description provided for @promotionStopped.
  ///
  /// In en, this message translates to:
  /// **'Promotion stopped'**
  String get promotionStopped;

  /// No description provided for @proofOfIncomeOptional.
  ///
  /// In en, this message translates to:
  /// **'Proof of income (optional)'**
  String get proofOfIncomeOptional;

  /// No description provided for @properties.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} property} other{{count} properties}}'**
  String properties(int count);

  /// No description provided for @propertiesThatQualifyForResidencyInThisCountry.
  ///
  /// In en, this message translates to:
  /// **'Properties that qualify for residency in this country'**
  String get propertiesThatQualifyForResidencyInThisCountry;

  /// No description provided for @propertiesToCompare.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 property to compare} other{{count} properties to compare}}'**
  String propertiesToCompare(int count);

  /// No description provided for @property.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get property;

  /// No description provided for @propertyDetails.
  ///
  /// In en, this message translates to:
  /// **'Property details'**
  String get propertyDetails;

  /// No description provided for @propertyRepairsAndServices.
  ///
  /// In en, this message translates to:
  /// **'Property repairs and services'**
  String get propertyRepairsAndServices;

  /// No description provided for @propertyServices.
  ///
  /// In en, this message translates to:
  /// **'Property services'**
  String get propertyServices;

  /// No description provided for @proposeANewDate.
  ///
  /// In en, this message translates to:
  /// **'Propose a new date'**
  String get proposeANewDate;

  /// No description provided for @prosUsuallyAnswerWithinTwoDaysWeTellYouWhenAPriceArrives.
  ///
  /// In en, this message translates to:
  /// **'Pros usually answer within two days. We tell you when a price arrives.'**
  String get prosUsuallyAnswerWithinTwoDaysWeTellYouWhenAPriceArrives;

  /// No description provided for @proveYouMayPostIt.
  ///
  /// In en, this message translates to:
  /// **'Prove you may post it'**
  String get proveYouMayPostIt;

  /// No description provided for @publicPage.
  ///
  /// In en, this message translates to:
  /// **'Public page'**
  String get publicPage;

  /// No description provided for @publishAgain.
  ///
  /// In en, this message translates to:
  /// **'Publish again'**
  String get publishAgain;

  /// No description provided for @publishAListingOrOpenAProfessionalProfileToPromoteIt.
  ///
  /// In en, this message translates to:
  /// **'Publish a listing or open a professional profile to promote it.'**
  String get publishAListingOrOpenAProfessionalProfileToPromoteIt;

  /// No description provided for @publishFor.
  ///
  /// In en, this message translates to:
  /// **'Publish for {amount}'**
  String publishFor(String amount);

  /// No description provided for @publishThisListing.
  ///
  /// In en, this message translates to:
  /// **'Publish this listing'**
  String get publishThisListing;

  /// No description provided for @purchaseAdvisors.
  ///
  /// In en, this message translates to:
  /// **'Purchase advisors'**
  String get purchaseAdvisors;

  /// No description provided for @putItOnADarkSurfaceInGoodLightWithAllFourCornersInTheFrame.
  ///
  /// In en, this message translates to:
  /// **'Put it on a dark surface in good light, with all four corners in the frame.'**
  String get putItOnADarkSurfaceInGoodLightWithAllFourCornersInTheFrame;

  /// No description provided for @putThePinOnYourBuilding.
  ///
  /// In en, this message translates to:
  /// **'Put the pin on your building.'**
  String get putThePinOnYourBuilding;

  /// No description provided for @putThePinToMeasureDistances.
  ///
  /// In en, this message translates to:
  /// **'Put the pin to measure distances.'**
  String get putThePinToMeasureDistances;

  /// No description provided for @qrCode.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get qrCode;

  /// No description provided for @qualityOfWork.
  ///
  /// In en, this message translates to:
  /// **'Quality of work'**
  String get qualityOfWork;

  /// No description provided for @quietFrom.
  ///
  /// In en, this message translates to:
  /// **'Quiet from'**
  String get quietFrom;

  /// No description provided for @quietUntil.
  ///
  /// In en, this message translates to:
  /// **'Quiet until'**
  String get quietUntil;

  /// No description provided for @rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rank;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @readable.
  ///
  /// In en, this message translates to:
  /// **'Readable'**
  String get readable;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @readReceipts.
  ///
  /// In en, this message translates to:
  /// **'Read receipts'**
  String get readReceipts;

  /// No description provided for @readTheContract.
  ///
  /// In en, this message translates to:
  /// **'Read the contract'**
  String get readTheContract;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @readyToMoveIn.
  ///
  /// In en, this message translates to:
  /// **'Ready to move in'**
  String get readyToMoveIn;

  /// No description provided for @realEstateAgent.
  ///
  /// In en, this message translates to:
  /// **'Real estate agent'**
  String get realEstateAgent;

  /// No description provided for @reasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get reasonOptional;

  /// No description provided for @receipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get receipts;

  /// No description provided for @receiptsAndWallet.
  ///
  /// In en, this message translates to:
  /// **'Receipts and wallet'**
  String get receiptsAndWallet;

  /// No description provided for @recentSalesNearby.
  ///
  /// In en, this message translates to:
  /// **'Recent sales nearby'**
  String get recentSalesNearby;

  /// No description provided for @recentSearches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get recentSearches;

  /// No description provided for @reduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotion;

  /// No description provided for @registeredSaleContract.
  ///
  /// In en, this message translates to:
  /// **'Registered sale contract'**
  String get registeredSaleContract;

  /// No description provided for @registrationNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Registration number (optional)'**
  String get registrationNumberOptional;

  /// No description provided for @rejectTheOffer.
  ///
  /// In en, this message translates to:
  /// **'Reject the offer'**
  String get rejectTheOffer;

  /// No description provided for @releasedToTheOwner.
  ///
  /// In en, this message translates to:
  /// **'Released to the owner'**
  String get releasedToTheOwner;

  /// No description provided for @releasedToTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Released to the seller'**
  String get releasedToTheSeller;

  /// No description provided for @removedFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get removedFromSaved;

  /// No description provided for @removeFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get removeFromSaved;

  /// No description provided for @removeFromTheTeam.
  ///
  /// In en, this message translates to:
  /// **'Remove from the team'**
  String get removeFromTheTeam;

  /// No description provided for @removeTheBranch.
  ///
  /// In en, this message translates to:
  /// **'Remove the branch?'**
  String get removeTheBranch;

  /// No description provided for @removeThisProperty.
  ///
  /// In en, this message translates to:
  /// **'Remove this property?'**
  String get removeThisProperty;

  /// No description provided for @renewAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Renew automatically'**
  String get renewAutomatically;

  /// No description provided for @renewCount.
  ///
  /// In en, this message translates to:
  /// **'Renew {count}'**
  String renewCount(String count);

  /// No description provided for @renewed.
  ///
  /// In en, this message translates to:
  /// **'Renewed'**
  String get renewed;

  /// No description provided for @renewsOn.
  ///
  /// In en, this message translates to:
  /// **'Renews on {date}'**
  String renewsOn(String date);

  /// No description provided for @rentalHome.
  ///
  /// In en, this message translates to:
  /// **'Rental home'**
  String get rentalHome;

  /// No description provided for @rentalIncome.
  ///
  /// In en, this message translates to:
  /// **'Rental income'**
  String get rentalIncome;

  /// No description provided for @rentalYield.
  ///
  /// In en, this message translates to:
  /// **'Rental yield'**
  String get rentalYield;

  /// No description provided for @rentalYieldAndAreaPriceGrowth.
  ///
  /// In en, this message translates to:
  /// **'Rental yield and area price growth'**
  String get rentalYieldAndAreaPriceGrowth;

  /// No description provided for @rentAMonth.
  ///
  /// In en, this message translates to:
  /// **'Rent a month'**
  String get rentAMonth;

  /// No description provided for @rentAndRepairs.
  ///
  /// In en, this message translates to:
  /// **'Rent and repairs'**
  String get rentAndRepairs;

  /// No description provided for @rentApplication.
  ///
  /// In en, this message translates to:
  /// **'Rent application'**
  String get rentApplication;

  /// No description provided for @rentDeposit.
  ///
  /// In en, this message translates to:
  /// **'Rent deposit'**
  String get rentDeposit;

  /// No description provided for @rentedAmountAMonth.
  ///
  /// In en, this message translates to:
  /// **'Rented, {amount} a month'**
  String rentedAmountAMonth(String amount);

  /// No description provided for @rentedOut.
  ///
  /// In en, this message translates to:
  /// **'Rented out'**
  String get rentedOut;

  /// No description provided for @rentOf12Months.
  ///
  /// In en, this message translates to:
  /// **'Rent of 12 months'**
  String get rentOf12Months;

  /// No description provided for @rentOrStay.
  ///
  /// In en, this message translates to:
  /// **'Rent or stay'**
  String get rentOrStay;

  /// No description provided for @rentPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Rent per month'**
  String get rentPerMonth;

  /// No description provided for @repairRequest.
  ///
  /// In en, this message translates to:
  /// **'Repair request'**
  String get repairRequest;

  /// No description provided for @repairsAndMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Repairs and maintenance'**
  String get repairsAndMaintenance;

  /// No description provided for @repairsHalfAPercentOfThePrice.
  ///
  /// In en, this message translates to:
  /// **'Repairs, half a percent of the price'**
  String get repairsHalfAPercentOfThePrice;

  /// No description provided for @reportAProblemInTheSharedParts.
  ///
  /// In en, this message translates to:
  /// **'Report a problem in the shared parts'**
  String get reportAProblemInTheSharedParts;

  /// No description provided for @reportAProblemInThisListing.
  ///
  /// In en, this message translates to:
  /// **'Report a problem in this listing'**
  String get reportAProblemInThisListing;

  /// No description provided for @reportThisJob.
  ///
  /// In en, this message translates to:
  /// **'Report this job'**
  String get reportThisJob;

  /// No description provided for @requestAQuote.
  ///
  /// In en, this message translates to:
  /// **'Request a quote'**
  String get requestAQuote;

  /// No description provided for @requestAViewing.
  ///
  /// In en, this message translates to:
  /// **'Request a viewing'**
  String get requestAViewing;

  /// No description provided for @requestsForPrices.
  ///
  /// In en, this message translates to:
  /// **'Requests for prices'**
  String get requestsForPrices;

  /// No description provided for @reservationContractAndDeposit.
  ///
  /// In en, this message translates to:
  /// **'Reservation contract and deposit'**
  String get reservationContractAndDeposit;

  /// No description provided for @reservationDeposit.
  ///
  /// In en, this message translates to:
  /// **'Reservation deposit'**
  String get reservationDeposit;

  /// No description provided for @reserveTheUnit.
  ///
  /// In en, this message translates to:
  /// **'Reserve the unit'**
  String get reserveTheUnit;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetYourPassword;

  /// No description provided for @residency.
  ///
  /// In en, this message translates to:
  /// **'Residency'**
  String get residency;

  /// No description provided for @residencyByBuyingProperty.
  ///
  /// In en, this message translates to:
  /// **'Residency by buying property'**
  String get residencyByBuyingProperty;

  /// No description provided for @residencyEligible.
  ///
  /// In en, this message translates to:
  /// **'Residency eligible'**
  String get residencyEligible;

  /// No description provided for @resultsFor.
  ///
  /// In en, this message translates to:
  /// **'Results for “{query}”'**
  String resultsFor(String query);

  /// No description provided for @resumePdf.
  ///
  /// In en, this message translates to:
  /// **'Resume (PDF)'**
  String get resumePdf;

  /// No description provided for @reviewAndAnswer.
  ///
  /// In en, this message translates to:
  /// **'Review and answer'**
  String get reviewAndAnswer;

  /// No description provided for @reviewing.
  ///
  /// In en, this message translates to:
  /// **'Reviewing'**
  String get reviewing;

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String reviewsCount(int count);

  /// No description provided for @reviewsOfGuests.
  ///
  /// In en, this message translates to:
  /// **'Reviews of guests'**
  String get reviewsOfGuests;

  /// No description provided for @rightAway.
  ///
  /// In en, this message translates to:
  /// **'right away'**
  String get rightAway;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @roll.
  ///
  /// In en, this message translates to:
  /// **'roll'**
  String get roll;

  /// No description provided for @roomNumber.
  ///
  /// In en, this message translates to:
  /// **'Room {number}'**
  String roomNumber(int number);

  /// No description provided for @roomsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 room} other{{count} rooms}}'**
  String roomsCount(int count);

  /// No description provided for @roughBudgetOptional.
  ///
  /// In en, this message translates to:
  /// **'Rough budget (optional)'**
  String get roughBudgetOptional;

  /// No description provided for @rulesCanChangeAskALawyerBeforeYouBuy.
  ///
  /// In en, this message translates to:
  /// **'Rules can change. Ask a lawyer before you buy.'**
  String get rulesCanChangeAskALawyerBeforeYouBuy;

  /// No description provided for @safetyTip.
  ///
  /// In en, this message translates to:
  /// **'Safety tip'**
  String get safetyTip;

  /// No description provided for @sale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get sale;

  /// No description provided for @saleContract.
  ///
  /// In en, this message translates to:
  /// **'Sale contract'**
  String get saleContract;

  /// No description provided for @saleContractAndRegistration.
  ///
  /// In en, this message translates to:
  /// **'Sale contract and registration'**
  String get saleContractAndRegistration;

  /// No description provided for @sampleInterestRate.
  ///
  /// In en, this message translates to:
  /// **'Sample interest rate: {rate}'**
  String sampleInterestRate(String rate);

  /// No description provided for @saveAndAlert.
  ///
  /// In en, this message translates to:
  /// **'Save and alert'**
  String get saveAndAlert;

  /// No description provided for @saveAndPriceAlerts.
  ///
  /// In en, this message translates to:
  /// **'Save and price alerts'**
  String get saveAndPriceAlerts;

  /// No description provided for @saveAndSendForReview.
  ///
  /// In en, this message translates to:
  /// **'Save and send for review'**
  String get saveAndSendForReview;

  /// No description provided for @saveAndTurnOnTheAlert.
  ///
  /// In en, this message translates to:
  /// **'Save and turn on the alert'**
  String get saveAndTurnOnTheAlert;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraft;

  /// No description provided for @savedSearch.
  ///
  /// In en, this message translates to:
  /// **'Saved search'**
  String get savedSearch;

  /// No description provided for @savedSearches.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get savedSearches;

  /// No description provided for @savedYouWillHearWhenThePriceDrops.
  ///
  /// In en, this message translates to:
  /// **'Saved. You will hear when the price drops.'**
  String get savedYouWillHearWhenThePriceDrops;

  /// No description provided for @saves.
  ///
  /// In en, this message translates to:
  /// **'Saves'**
  String get saves;

  /// No description provided for @saveSearch.
  ///
  /// In en, this message translates to:
  /// **'Save search'**
  String get saveSearch;

  /// No description provided for @saveSearchesAndListingsToSeeTheirNewsHere.
  ///
  /// In en, this message translates to:
  /// **'Save searches and listings to see their news here.'**
  String get saveSearchesAndListingsToSeeTheirNewsHere;

  /// No description provided for @saveTheNewTime.
  ///
  /// In en, this message translates to:
  /// **'Save the new time'**
  String get saveTheNewTime;

  /// No description provided for @sawThePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Saw the phone number'**
  String get sawThePhoneNumber;

  /// No description provided for @scheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduled;

  /// No description provided for @searchAnAddress.
  ///
  /// In en, this message translates to:
  /// **'Search an address'**
  String get searchAnAddress;

  /// No description provided for @searchByNameOrCity.
  ///
  /// In en, this message translates to:
  /// **'Search by name or city'**
  String get searchByNameOrCity;

  /// No description provided for @searches.
  ///
  /// In en, this message translates to:
  /// **'Searches'**
  String get searches;

  /// No description provided for @searchInMessages.
  ///
  /// In en, this message translates to:
  /// **'Search in messages'**
  String get searchInMessages;

  /// No description provided for @searchJobs.
  ///
  /// In en, this message translates to:
  /// **'Search jobs'**
  String get searchJobs;

  /// No description provided for @searchMaterials.
  ///
  /// In en, this message translates to:
  /// **'Search materials'**
  String get searchMaterials;

  /// No description provided for @searchName.
  ///
  /// In en, this message translates to:
  /// **'Search name'**
  String get searchName;

  /// No description provided for @searchOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Search on the map'**
  String get searchOnTheMap;

  /// No description provided for @searchProperties.
  ///
  /// In en, this message translates to:
  /// **'Search properties'**
  String get searchProperties;

  /// No description provided for @searchSaved.
  ///
  /// In en, this message translates to:
  /// **'Search saved'**
  String get searchSaved;

  /// No description provided for @searchServices.
  ///
  /// In en, this message translates to:
  /// **'Search services'**
  String get searchServices;

  /// No description provided for @searchTheQuestions.
  ///
  /// In en, this message translates to:
  /// **'Search the questions'**
  String get searchTheQuestions;

  /// No description provided for @secureDeposit.
  ///
  /// In en, this message translates to:
  /// **'Secure deposit'**
  String get secureDeposit;

  /// No description provided for @seeIn360.
  ///
  /// In en, this message translates to:
  /// **'See in 360°'**
  String get seeIn360;

  /// No description provided for @seeInForYou.
  ///
  /// In en, this message translates to:
  /// **'See in “For you”'**
  String get seeInForYou;

  /// No description provided for @seePropertiesAroundYouWithTheCamera.
  ///
  /// In en, this message translates to:
  /// **'See properties around you with the camera'**
  String get seePropertiesAroundYouWithTheCamera;

  /// No description provided for @seeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get seeResults;

  /// No description provided for @seeSimilarHomesForRent.
  ///
  /// In en, this message translates to:
  /// **'See similar homes for rent'**
  String get seeSimilarHomesForRent;

  /// No description provided for @seeTheDeliveryRecord.
  ///
  /// In en, this message translates to:
  /// **'See the delivery record'**
  String get seeTheDeliveryRecord;

  /// No description provided for @seeTheDeposit.
  ///
  /// In en, this message translates to:
  /// **'See the deposit'**
  String get seeTheDeposit;

  /// No description provided for @seeTheOffers.
  ///
  /// In en, this message translates to:
  /// **'See the offers'**
  String get seeTheOffers;

  /// No description provided for @seeThePlans.
  ///
  /// In en, this message translates to:
  /// **'See the plans'**
  String get seeThePlans;

  /// No description provided for @seeTheProject.
  ///
  /// In en, this message translates to:
  /// **'See the project'**
  String get seeTheProject;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @selectedUnit.
  ///
  /// In en, this message translates to:
  /// **'Selected unit'**
  String get selectedUnit;

  /// No description provided for @selfie.
  ///
  /// In en, this message translates to:
  /// **'Selfie'**
  String get selfie;

  /// No description provided for @seller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get seller;

  /// No description provided for @sellersCounterOffer.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s counter-offer'**
  String get sellersCounterOffer;

  /// No description provided for @sellersOnlyAcceptOffersFromBuyersWithAVerifiedIdentityItTakesAFewMinutes.
  ///
  /// In en, this message translates to:
  /// **'Sellers only accept offers from buyers with a verified identity. It takes a few minutes.'**
  String get sellersOnlyAcceptOffersFromBuyersWithAVerifiedIdentityItTakesAFewMinutes;

  /// No description provided for @sellOrLetOut.
  ///
  /// In en, this message translates to:
  /// **'Sell or let out'**
  String get sellOrLetOut;

  /// No description provided for @sellOrRentOutYourOwnProperty.
  ///
  /// In en, this message translates to:
  /// **'Sell or rent out your own property.'**
  String get sellOrRentOutYourOwnProperty;

  /// No description provided for @sellToProjects.
  ///
  /// In en, this message translates to:
  /// **'Sell to projects'**
  String get sellToProjects;

  /// No description provided for @sellYourPropertyToABuyer.
  ///
  /// In en, this message translates to:
  /// **'Sell your property to a buyer'**
  String get sellYourPropertyToABuyer;

  /// No description provided for @sendAgainOrChangeTheEmail.
  ///
  /// In en, this message translates to:
  /// **'Send again or change the email'**
  String get sendAgainOrChangeTheEmail;

  /// No description provided for @sendAMessage.
  ///
  /// In en, this message translates to:
  /// **'Send a message'**
  String get sendAMessage;

  /// No description provided for @sendAPrice.
  ///
  /// In en, this message translates to:
  /// **'Send a price'**
  String get sendAPrice;

  /// No description provided for @sendARequestForPricesAndPeopleWhoDoThisWorkWillAnswer.
  ///
  /// In en, this message translates to:
  /// **'Send a request for prices and people who do this work will answer.'**
  String get sendARequestForPricesAndPeopleWhoDoThisWorkWillAnswer;

  /// No description provided for @sendForReview.
  ///
  /// In en, this message translates to:
  /// **'Send for review'**
  String get sendForReview;

  /// No description provided for @sendInvitation.
  ///
  /// In en, this message translates to:
  /// **'Send invitation'**
  String get sendInvitation;

  /// No description provided for @sendOffer.
  ///
  /// In en, this message translates to:
  /// **'Send offer'**
  String get sendOffer;

  /// No description provided for @sendOfferOf.
  ///
  /// In en, this message translates to:
  /// **'Send offer of {amount}'**
  String sendOfferOf(String amount);

  /// No description provided for @sendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get sendReport;

  /// No description provided for @sendResetCode.
  ///
  /// In en, this message translates to:
  /// **'Send reset code'**
  String get sendResetCode;

  /// No description provided for @sendTheApplication.
  ///
  /// In en, this message translates to:
  /// **'Send the application'**
  String get sendTheApplication;

  /// No description provided for @sendTheBookingRequest.
  ///
  /// In en, this message translates to:
  /// **'Send the booking request'**
  String get sendTheBookingRequest;

  /// No description provided for @sendThePrice.
  ///
  /// In en, this message translates to:
  /// **'Send the price'**
  String get sendThePrice;

  /// No description provided for @sendTheProfileFirstThenAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Send the profile first, then add photos.'**
  String get sendTheProfileFirstThenAddPhotos;

  /// No description provided for @sendTheRequestTo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Send the request} =1{Send the request to 1 pro} other{Send the request to {count} pros}}'**
  String sendTheRequestTo(int count);

  /// No description provided for @sendVisitRequest.
  ///
  /// In en, this message translates to:
  /// **'Send visit request'**
  String get sendVisitRequest;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @sentAMessage.
  ///
  /// In en, this message translates to:
  /// **'Sent a message'**
  String get sentAMessage;

  /// No description provided for @sentForReview.
  ///
  /// In en, this message translates to:
  /// **'Sent for review'**
  String get sentForReview;

  /// No description provided for @sentOn.
  ///
  /// In en, this message translates to:
  /// **'Sent on {date}'**
  String sentOn(String date);

  /// No description provided for @separateFromTheUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Separate from the unit price'**
  String get separateFromTheUnitPrice;

  /// No description provided for @serviceCharge.
  ///
  /// In en, this message translates to:
  /// **'Service charge'**
  String get serviceCharge;

  /// No description provided for @serviceChargePerMonth.
  ///
  /// In en, this message translates to:
  /// **'Service charge per month'**
  String get serviceChargePerMonth;

  /// No description provided for @serviceChargesAndNotices.
  ///
  /// In en, this message translates to:
  /// **'Service charges and notices'**
  String get serviceChargesAndNotices;

  /// No description provided for @serviceChargesAndRepairRequests.
  ///
  /// In en, this message translates to:
  /// **'Service charges and repair requests'**
  String get serviceChargesAndRepairRequests;

  /// No description provided for @serviceFee.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get serviceFee;

  /// No description provided for @servicesAndConstruction.
  ///
  /// In en, this message translates to:
  /// **'Services and construction'**
  String get servicesAndConstruction;

  /// No description provided for @servicesAndMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Services and maintenance'**
  String get servicesAndMaintenance;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @setAPassword.
  ///
  /// In en, this message translates to:
  /// **'Set a password'**
  String get setAPassword;

  /// No description provided for @setTheNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Set the new password'**
  String get setTheNewPassword;

  /// No description provided for @settingsAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Settings and support'**
  String get settingsAndSupport;

  /// No description provided for @setUpAtlasForYourself.
  ///
  /// In en, this message translates to:
  /// **'Set up Atlas for yourself'**
  String get setUpAtlasForYourself;

  /// No description provided for @setYourInterests.
  ///
  /// In en, this message translates to:
  /// **'Set your interests'**
  String get setYourInterests;

  /// No description provided for @shareThisListing.
  ///
  /// In en, this message translates to:
  /// **'Share this listing'**
  String get shareThisListing;

  /// No description provided for @shopOfficeWarehouseAndHotel.
  ///
  /// In en, this message translates to:
  /// **'Shop, office, warehouse and hotel'**
  String get shopOfficeWarehouseAndHotel;

  /// No description provided for @shortestContract.
  ///
  /// In en, this message translates to:
  /// **'Shortest contract'**
  String get shortestContract;

  /// No description provided for @shortestStay.
  ///
  /// In en, this message translates to:
  /// **'Shortest stay'**
  String get shortestStay;

  /// No description provided for @shortStays.
  ///
  /// In en, this message translates to:
  /// **'Short stays'**
  String get shortStays;

  /// No description provided for @shortStaysByTheBeach.
  ///
  /// In en, this message translates to:
  /// **'Short stays by the beach'**
  String get shortStaysByTheBeach;

  /// No description provided for @showAllOf.
  ///
  /// In en, this message translates to:
  /// **'Show all of {place}'**
  String showAllOf(String place);

  /// No description provided for @showAnApproximateLocation.
  ///
  /// In en, this message translates to:
  /// **'Show an approximate location'**
  String get showAnApproximateLocation;

  /// No description provided for @showCountListings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 listing} other{Show {count} listings}}'**
  String showCountListings(int count);

  /// No description provided for @showInAnotherCurrency.
  ///
  /// In en, this message translates to:
  /// **'Show in another currency'**
  String get showInAnotherCurrency;

  /// No description provided for @showItFirstToMoreBuyers.
  ///
  /// In en, this message translates to:
  /// **'Show it first to more buyers'**
  String get showItFirstToMoreBuyers;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @showListings.
  ///
  /// In en, this message translates to:
  /// **'Show listings'**
  String get showListings;

  /// No description provided for @showListingsInDistricts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show listings · 1 district} other{Show listings · {count} districts}}'**
  String showListingsInDistricts(int count);

  /// No description provided for @shownOnlyAfterAVisitIsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Shown only after a visit is confirmed'**
  String get shownOnlyAfterAVisitIsConfirmed;

  /// No description provided for @showPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Show phone number'**
  String get showPhoneNumber;

  /// No description provided for @showTheOriginalText.
  ///
  /// In en, this message translates to:
  /// **'Show the original text'**
  String get showTheOriginalText;

  /// No description provided for @showTheTranslation.
  ///
  /// In en, this message translates to:
  /// **'Show the translation'**
  String get showTheTranslation;

  /// No description provided for @signatures.
  ///
  /// In en, this message translates to:
  /// **'Signatures'**
  String get signatures;

  /// No description provided for @signDigitally.
  ///
  /// In en, this message translates to:
  /// **'Sign digitally'**
  String get signDigitally;

  /// No description provided for @signedInDevices.
  ///
  /// In en, this message translates to:
  /// **'Signed-in devices'**
  String get signedInDevices;

  /// No description provided for @signedOn.
  ///
  /// In en, this message translates to:
  /// **'Signed on {date}'**
  String signedOn(String date);

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signingDate.
  ///
  /// In en, this message translates to:
  /// **'Signing date'**
  String get signingDate;

  /// No description provided for @signingInIsNotRequiredYouCanSeeEverythingAsAGuest.
  ///
  /// In en, this message translates to:
  /// **'Signing in is not required; you can see everything as a guest.'**
  String get signingInIsNotRequiredYouCanSeeEverythingAsAGuest;

  /// No description provided for @signingTheContract.
  ///
  /// In en, this message translates to:
  /// **'Signing the contract'**
  String get signingTheContract;

  /// No description provided for @signInOrCreateAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account'**
  String get signInOrCreateAnAccount;

  /// No description provided for @signInToHearAboutPriceDropsNewListingsAgentRepliesAndVisitReminders.
  ///
  /// In en, this message translates to:
  /// **'Sign in to hear about price drops, new listings, agent replies and visit reminders.'**
  String get signInToHearAboutPriceDropsNewListingsAgentRepliesAndVisitReminders;

  /// No description provided for @signInWithGoogleOrAppleUsingThisSameEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google or Apple using this same email.'**
  String get signInWithGoogleOrAppleUsingThisSameEmail;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signTheContract.
  ///
  /// In en, this message translates to:
  /// **'Sign the contract?'**
  String get signTheContract;

  /// No description provided for @signTheTenancyContractAndPayTheDeposit.
  ///
  /// In en, this message translates to:
  /// **'Sign the tenancy contract and pay the deposit.'**
  String get signTheTenancyContractAndPayTheDeposit;

  /// No description provided for @similar.
  ///
  /// In en, this message translates to:
  /// **'Similar'**
  String get similar;

  /// No description provided for @similarDeals.
  ///
  /// In en, this message translates to:
  /// **'Similar deals'**
  String get similarDeals;

  /// No description provided for @similarListings.
  ///
  /// In en, this message translates to:
  /// **'Similar listings'**
  String get similarListings;

  /// No description provided for @similarToListingsYouSaw.
  ///
  /// In en, this message translates to:
  /// **'Similar to listings you saw'**
  String get similarToListingsYouSaw;

  /// No description provided for @sinceYear.
  ///
  /// In en, this message translates to:
  /// **'Since {year}'**
  String sinceYear(String year);

  /// No description provided for @small.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get small;

  /// No description provided for @sold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get sold;

  /// No description provided for @soldOrClosed.
  ///
  /// In en, this message translates to:
  /// **'Sold or closed'**
  String get soldOrClosed;

  /// No description provided for @soldOrRented.
  ///
  /// In en, this message translates to:
  /// **'Sold or rented'**
  String get soldOrRented;

  /// No description provided for @someClearPhotosTheSizeAndFloorThePriceAndTermsAndTheOwnershipDocument.
  ///
  /// In en, this message translates to:
  /// **'Some clear photos the size and floor the price and terms and the ownership document'**
  String get someClearPhotosTheSizeAndFloorThePriceAndTermsAndTheOwnershipDocument;

  /// No description provided for @someCountriesTaxAFirstHomeLessThanAnInvestment.
  ///
  /// In en, this message translates to:
  /// **'Some countries tax a first home less than an investment.'**
  String get someCountriesTaxAFirstHomeLessThanAnInvestment;

  /// No description provided for @somePhotosAreSmallAndMayLookBlurry.
  ///
  /// In en, this message translates to:
  /// **'Some photos are small and may look blurry'**
  String get somePhotosAreSmallAndMayLookBlurry;

  /// No description provided for @somePhotosAreUprightLandscapePhotosLookBetter.
  ///
  /// In en, this message translates to:
  /// **'Some photos are upright; landscape photos look better'**
  String get somePhotosAreUprightLandscapePhotosLookBetter;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort: {order}'**
  String sort(String order);

  /// No description provided for @spent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get spent;

  /// No description provided for @squareFoot.
  ///
  /// In en, this message translates to:
  /// **'Square foot'**
  String get squareFoot;

  /// No description provided for @squareFootShort.
  ///
  /// In en, this message translates to:
  /// **'ft²'**
  String get squareFootShort;

  /// No description provided for @squareMeter.
  ///
  /// In en, this message translates to:
  /// **'Square metre'**
  String get squareMeter;

  /// No description provided for @squareMeterShort.
  ///
  /// In en, this message translates to:
  /// **'m²'**
  String get squareMeterShort;

  /// No description provided for @stage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get stage;

  /// No description provided for @stageInstallmentsAreDueOnlyAfterTheSupervisingEngineerApprovesTheStage.
  ///
  /// In en, this message translates to:
  /// **'Stage installments are due only after the supervising engineer approves the stage.'**
  String get stageInstallmentsAreDueOnlyAfterTheSupervisingEngineerApprovesTheStage;

  /// No description provided for @stageInstallmentsMoveWithTheBuildSoYouPayLater.
  ///
  /// In en, this message translates to:
  /// **'Stage installments move with the build, so you pay later.'**
  String get stageInstallmentsMoveWithTheBuildSoYouPayLater;

  /// No description provided for @stages.
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get stages;

  /// No description provided for @stagesDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} stages done'**
  String stagesDoneOf(int count, int total);

  /// No description provided for @stagesOfTheWork.
  ///
  /// In en, this message translates to:
  /// **'Stages of the work'**
  String get stagesOfTheWork;

  /// No description provided for @standInTheMiddleOfTheRoomAtChestHeight.
  ///
  /// In en, this message translates to:
  /// **'Stand in the middle of the room, at chest height.'**
  String get standInTheMiddleOfTheRoomAtChestHeight;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @startTheDealProcess.
  ///
  /// In en, this message translates to:
  /// **'Start the deal process'**
  String get startTheDealProcess;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @stillNeeded.
  ///
  /// In en, this message translates to:
  /// **'Still needed: {items}'**
  String stillNeeded(String items);

  /// No description provided for @stopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get stopped;

  /// No description provided for @stopThePromotion.
  ///
  /// In en, this message translates to:
  /// **'Stop the promotion?'**
  String get stopThePromotion;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @streetNumberAndUnit.
  ///
  /// In en, this message translates to:
  /// **'Street, number and unit'**
  String get streetNumberAndUnit;

  /// No description provided for @studio.
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get studio;

  /// No description provided for @subscribeTo.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to {plan}'**
  String subscribeTo(String plan);

  /// No description provided for @subscriptionAndBilling.
  ///
  /// In en, this message translates to:
  /// **'Subscription and billing'**
  String get subscriptionAndBilling;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @supplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get supplier;

  /// No description provided for @suppliersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 supplier} other{{count} suppliers}}'**
  String suppliersCount(int count);

  /// No description provided for @suppliersToAsk.
  ///
  /// In en, this message translates to:
  /// **'Suppliers to ask'**
  String get suppliersToAsk;

  /// No description provided for @supplyingMaterials.
  ///
  /// In en, this message translates to:
  /// **'Supplying materials'**
  String get supplyingMaterials;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @supportAndHelp.
  ///
  /// In en, this message translates to:
  /// **'Support and help'**
  String get supportAndHelp;

  /// No description provided for @suspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get suspended;

  /// No description provided for @takeAgain.
  ///
  /// In en, this message translates to:
  /// **'Take again'**
  String get takeAgain;

  /// No description provided for @takeOnePhotoInEveryRoom.
  ///
  /// In en, this message translates to:
  /// **'Take one photo in every room.'**
  String get takeOnePhotoInEveryRoom;

  /// No description provided for @takeThemInDaylightHoldThePhoneLevelAndLeaveOutPhoneNumbersAndLogos.
  ///
  /// In en, this message translates to:
  /// **'Take them in daylight hold the phone level and leave out phone numbers and logos'**
  String get takeThemInDaylightHoldThePhoneLevelAndLeaveOutPhoneNumbersAndLogos;

  /// No description provided for @takeThePriceBack.
  ///
  /// In en, this message translates to:
  /// **'Take the price back'**
  String get takeThePriceBack;

  /// No description provided for @takingFurnitureApartAndBack.
  ///
  /// In en, this message translates to:
  /// **'Taking furniture apart and back'**
  String get takingFurnitureApartAndBack;

  /// No description provided for @talkToAnAgentAndBookAVisitInPersonOrByVideo.
  ///
  /// In en, this message translates to:
  /// **'Talk to an agent and book a visit in person or by video.'**
  String get talkToAnAgentAndBookAVisitInPersonOrByVideo;

  /// No description provided for @tapAFreeNightToCloseIt.
  ///
  /// In en, this message translates to:
  /// **'Tap a free night to close it, or a closed one to open it.'**
  String get tapAFreeNightToCloseIt;

  /// No description provided for @tapAPhotoToMoveItOrMakeItTheCover.
  ///
  /// In en, this message translates to:
  /// **'Tap a photo to move it or make it the cover.'**
  String get tapAPhotoToMoveItOrMakeItTheCover;

  /// No description provided for @tapTheHeartOnAListingToKeepItHere.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a listing to keep it here.'**
  String get tapTheHeartOnAListingToKeepItHere;

  /// No description provided for @tapTheMapOnYourBuilding.
  ///
  /// In en, this message translates to:
  /// **'Tap the map on your building'**
  String get tapTheMapOnYourBuilding;

  /// No description provided for @teamAndBranches.
  ///
  /// In en, this message translates to:
  /// **'Team and branches'**
  String get teamAndBranches;

  /// No description provided for @technicalInspection.
  ///
  /// In en, this message translates to:
  /// **'Technical inspection'**
  String get technicalInspection;

  /// No description provided for @tellMeAboutNewReports.
  ///
  /// In en, this message translates to:
  /// **'Tell me about new reports'**
  String get tellMeAboutNewReports;

  /// No description provided for @tellMeIfThePriceDrops.
  ///
  /// In en, this message translates to:
  /// **'Tell me if the price drops'**
  String get tellMeIfThePriceDrops;

  /// No description provided for @tellOthersHowItWent.
  ///
  /// In en, this message translates to:
  /// **'Tell others how it went.'**
  String get tellOthersHowItWent;

  /// No description provided for @tenancy.
  ///
  /// In en, this message translates to:
  /// **'Tenancy'**
  String get tenancy;

  /// No description provided for @tenancyContract.
  ///
  /// In en, this message translates to:
  /// **'Tenancy contract'**
  String get tenancyContract;

  /// No description provided for @termsAndPolicies.
  ///
  /// In en, this message translates to:
  /// **'Terms and policies'**
  String get termsAndPolicies;

  /// No description provided for @termsOfSale.
  ///
  /// In en, this message translates to:
  /// **'Terms of sale'**
  String get termsOfSale;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @thankYouForTheReport.
  ///
  /// In en, this message translates to:
  /// **'Thank you for the report'**
  String get thankYouForTheReport;

  /// No description provided for @thankYouForYourReview.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your review'**
  String get thankYouForYourReview;

  /// No description provided for @theAdvertiserDoesNotAnswer.
  ///
  /// In en, this message translates to:
  /// **'The advertiser does not answer'**
  String get theAdvertiserDoesNotAnswer;

  /// No description provided for @theAdvertiserPrefersMessages.
  ///
  /// In en, this message translates to:
  /// **'The advertiser prefers messages.'**
  String get theAdvertiserPrefersMessages;

  /// No description provided for @theAgentIsToldAndTheTimeIsFreedForOthers.
  ///
  /// In en, this message translates to:
  /// **'The agent is told, and the time is freed for others.'**
  String get theAgentIsToldAndTheTimeIsFreedForOthers;

  /// No description provided for @theAgentUsuallyAnswersWithinAnHourWeTellYouAsSoonAsTheyConfirm.
  ///
  /// In en, this message translates to:
  /// **'The agent usually answers within an hour. We tell you as soon as they confirm.'**
  String get theAgentUsuallyAnswersWithinAnHourWeTellYouAsSoonAsTheyConfirm;

  /// No description provided for @theAgreedPrice.
  ///
  /// In en, this message translates to:
  /// **'The agreed price'**
  String get theAgreedPrice;

  /// No description provided for @theBankPaysTheLoanAndYouPayTheRest.
  ///
  /// In en, this message translates to:
  /// **'The bank pays the loan and you pay the rest.'**
  String get theBankPaysTheLoanAndYouPayTheRest;

  /// No description provided for @theBestValueOfEachRowIsGreenAndBold.
  ///
  /// In en, this message translates to:
  /// **'The best value of each row is green and bold.'**
  String get theBestValueOfEachRowIsGreenAndBold;

  /// No description provided for @theBuildingHasALift.
  ///
  /// In en, this message translates to:
  /// **'The building has a lift'**
  String get theBuildingHasALift;

  /// No description provided for @theBuildingManagerFixesTheSharedParts.
  ///
  /// In en, this message translates to:
  /// **'The building manager fixes the shared parts.'**
  String get theBuildingManagerFixesTheSharedParts;

  /// No description provided for @theBuildIsBehindSchedule.
  ///
  /// In en, this message translates to:
  /// **'The build is behind schedule'**
  String get theBuildIsBehindSchedule;

  /// No description provided for @theBuildTimeAndThePenaltyForDelay.
  ///
  /// In en, this message translates to:
  /// **'The build time and the penalty for delay'**
  String get theBuildTimeAndThePenaltyForDelay;

  /// No description provided for @theBusinessNameNeedsAtLeast3Letters.
  ///
  /// In en, this message translates to:
  /// **'The business name needs at least 3 letters.'**
  String get theBusinessNameNeedsAtLeast3Letters;

  /// No description provided for @theContractIsBeingPrepared.
  ///
  /// In en, this message translates to:
  /// **'The contract is being prepared'**
  String get theContractIsBeingPrepared;

  /// No description provided for @theContractIsRegisteredAtTheLandRegistry.
  ///
  /// In en, this message translates to:
  /// **'The contract is registered at the land registry.'**
  String get theContractIsRegisteredAtTheLandRegistry;

  /// No description provided for @theDailyPriceIsTheAverageOfThePricesSuppliersSetTodayExtremePricesAreLeftOut.
  ///
  /// In en, this message translates to:
  /// **'The daily price is the average of the prices suppliers set today; extreme prices are left out.'**
  String get theDailyPriceIsTheAverageOfThePricesSuppliersSetTodayExtremePricesAreLeftOut;

  /// No description provided for @theDealIsComplete.
  ///
  /// In en, this message translates to:
  /// **'The deal is complete'**
  String get theDealIsComplete;

  /// No description provided for @theDescriptionCanHaveAtMostCharacters.
  ///
  /// In en, this message translates to:
  /// **'The description can have at most {count} characters.'**
  String theDescriptionCanHaveAtMostCharacters(String count);

  /// No description provided for @theDescriptionIsTranslatedForBuyersInOtherLanguages.
  ///
  /// In en, this message translates to:
  /// **'The description is translated for buyers in other languages.'**
  String get theDescriptionIsTranslatedForBuyersInOtherLanguages;

  /// No description provided for @theDeveloperHasNotAddedAPaymentPlanYet.
  ///
  /// In en, this message translates to:
  /// **'The developer has not added a payment plan yet.'**
  String get theDeveloperHasNotAddedAPaymentPlanYet;

  /// No description provided for @theDraftIsSavedByItselfSoYouCanGoOnFromYourPhoneLater.
  ///
  /// In en, this message translates to:
  /// **'The draft is saved by itself so you can go on from your phone later'**
  String get theDraftIsSavedByItselfSoYouCanGoOnFromYourPhoneLater;

  /// No description provided for @theEmailComesFromHowYouSignInAndCannotBeChangedHere.
  ///
  /// In en, this message translates to:
  /// **'The email comes from how you sign in and cannot be changed here.'**
  String get theEmailComesFromHowYouSignInAndCannotBeChangedHere;

  /// No description provided for @theEnglishAndGreekTextsAreTheBindingOnesQuestionsTo.
  ///
  /// In en, this message translates to:
  /// **'The English and Greek texts are the binding ones. Questions to {email}.'**
  String theEnglishAndGreekTextsAreTheBindingOnesQuestionsTo(String email);

  /// No description provided for @theExactAddressIsSharedAfterTheVisitIsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The exact address is shared after the visit is confirmed.'**
  String get theExactAddressIsSharedAfterTheVisitIsConfirmed;

  /// No description provided for @theExpectedPayMustBeBetween500And20000.
  ///
  /// In en, this message translates to:
  /// **'The expected pay must be between 500 and 20,000.'**
  String get theExpectedPayMustBeBetween500And20000;

  /// No description provided for @theFirstNameNeedsAtLeast2Letters.
  ///
  /// In en, this message translates to:
  /// **'The first name needs at least 2 letters.'**
  String get theFirstNameNeedsAtLeast2Letters;

  /// No description provided for @theFloorCannotBeAboveTheNumberOfFloors.
  ///
  /// In en, this message translates to:
  /// **'The floor cannot be above the number of floors.'**
  String get theFloorCannotBeAboveTheNumberOfFloors;

  /// No description provided for @theFreeListingOfThisFieldIs.
  ///
  /// In en, this message translates to:
  /// **'The free listing of this field is “{listing}”.'**
  String theFreeListingOfThisFieldIs(String listing);

  /// No description provided for @theFurnitureStaysInTheHome.
  ///
  /// In en, this message translates to:
  /// **'The furniture stays in the home.'**
  String get theFurnitureStaysInTheHome;

  /// No description provided for @theGuideForThisCountryIsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'The guide for this country is coming soon'**
  String get theGuideForThisCountryIsComingSoon;

  /// No description provided for @theHighestPayCannotBeLessThanTheLowest.
  ///
  /// In en, this message translates to:
  /// **'The highest pay cannot be less than the lowest.'**
  String get theHighestPayCannotBeLessThanTheLowest;

  /// No description provided for @theHostAnswersWithin24Hours.
  ///
  /// In en, this message translates to:
  /// **'The host answers within 24 hours.'**
  String get theHostAnswersWithin24Hours;

  /// No description provided for @theHostAskedMeToCancel.
  ///
  /// In en, this message translates to:
  /// **'The host asked me to cancel'**
  String get theHostAskedMeToCancel;

  /// No description provided for @theHostHasNotSetVisitTimesYet.
  ///
  /// In en, this message translates to:
  /// **'The host has not set visit times yet.'**
  String get theHostHasNotSetVisitTimesYet;

  /// No description provided for @theInformationIsTrueAndIAcceptTheListingRules.
  ///
  /// In en, this message translates to:
  /// **'The information is true and I accept the listing rules.'**
  String get theInformationIsTrueAndIAcceptTheListingRules;

  /// No description provided for @theInvitationIsOpenFor7Days.
  ///
  /// In en, this message translates to:
  /// **'The invitation is open for 7 days.'**
  String get theInvitationIsOpenFor7Days;

  /// No description provided for @theirListingsAndLeadsStayWithTheBusiness.
  ///
  /// In en, this message translates to:
  /// **'Their listings and leads stay with the business.'**
  String get theirListingsAndLeadsStayWithTheBusiness;

  /// No description provided for @theKeysAreNotHandedOverYet.
  ///
  /// In en, this message translates to:
  /// **'The keys are not handed over yet'**
  String get theKeysAreNotHandedOverYet;

  /// No description provided for @theKeysWereHandedOver.
  ///
  /// In en, this message translates to:
  /// **'The keys were handed over'**
  String get theKeysWereHandedOver;

  /// No description provided for @theLandlordPaysForRepairsThatAreNotCausedByTheTenant.
  ///
  /// In en, this message translates to:
  /// **'The landlord pays for repairs that are not caused by the tenant.'**
  String get theLandlordPaysForRepairsThatAreNotCausedByTheTenant;

  /// No description provided for @theLastNameNeedsAtLeast2Letters.
  ///
  /// In en, this message translates to:
  /// **'The last name needs at least 2 letters.'**
  String get theLastNameNeedsAtLeast2Letters;

  /// No description provided for @theLegalCheckFindsAProblem.
  ///
  /// In en, this message translates to:
  /// **'The legal check finds a problem'**
  String get theLegalCheckFindsAProblem;

  /// No description provided for @theMatchComesFromLanguageExperienceAndWorkPermitAndOnlySortsTheListTheDecisionIsYours.
  ///
  /// In en, this message translates to:
  /// **'The match comes from language, experience and work permit and only sorts the list; the decision is yours.'**
  String get theMatchComesFromLanguageExperienceAndWorkPermitAndOnlySortsTheListTheDecisionIsYours;

  /// No description provided for @theMoneyWaitsThereUntilTheConditionIsMet.
  ///
  /// In en, this message translates to:
  /// **'The money waits there until the condition is met.'**
  String get theMoneyWaitsThereUntilTheConditionIsMet;

  /// No description provided for @theNegotiationEndsYouCanMakeANewOfferLater.
  ///
  /// In en, this message translates to:
  /// **'The negotiation ends. You can make a new offer later.'**
  String get theNegotiationEndsYouCanMakeANewOfferLater;

  /// No description provided for @theNetAreaCannotBeMoreThanTheGrossArea.
  ///
  /// In en, this message translates to:
  /// **'The net area cannot be more than the gross area.'**
  String get theNetAreaCannotBeMoreThanTheGrossArea;

  /// No description provided for @theNewDeedIsIssuedInYourName.
  ///
  /// In en, this message translates to:
  /// **'The new deed is issued in your name.'**
  String get theNewDeedIsIssuedInYourName;

  /// No description provided for @thenItIsReleasedOrGivenBackInFull.
  ///
  /// In en, this message translates to:
  /// **'Then it is released, or given back in full.'**
  String get thenItIsReleasedOrGivenBackInFull;

  /// No description provided for @theNumbersAreShownToManagersAndAgents.
  ///
  /// In en, this message translates to:
  /// **'The numbers are shown to managers and agents.'**
  String get theNumbersAreShownToManagersAndAgents;

  /// No description provided for @theOfferIsValidUntil.
  ///
  /// In en, this message translates to:
  /// **'The offer is valid until {time}.'**
  String theOfferIsValidUntil(String time);

  /// No description provided for @theOfferStandsIfAnInspectionFindsNoSeriousProblem.
  ///
  /// In en, this message translates to:
  /// **'The offer stands if an inspection finds no serious problem.'**
  String get theOfferStandsIfAnInspectionFindsNoSeriousProblem;

  /// No description provided for @theOfferStandsIfTheBankApprovesTheLoan.
  ///
  /// In en, this message translates to:
  /// **'The offer stands if the bank approves the loan.'**
  String get theOfferStandsIfTheBankApprovesTheLoan;

  /// No description provided for @theOfferWasAccepted.
  ///
  /// In en, this message translates to:
  /// **'The offer was accepted'**
  String get theOfferWasAccepted;

  /// No description provided for @theOfferWasRejected.
  ///
  /// In en, this message translates to:
  /// **'The offer was rejected'**
  String get theOfferWasRejected;

  /// No description provided for @theOtherSideDoesNotSignInTime.
  ///
  /// In en, this message translates to:
  /// **'The other side does not sign in time'**
  String get theOtherSideDoesNotSignInTime;

  /// No description provided for @theOwnerAcceptedYourApplication.
  ///
  /// In en, this message translates to:
  /// **'The owner accepted your application'**
  String get theOwnerAcceptedYourApplication;

  /// No description provided for @theOwnerDeclinedYourApplication.
  ///
  /// In en, this message translates to:
  /// **'The owner declined your application'**
  String get theOwnerDeclinedYourApplication;

  /// No description provided for @theOwnerUsuallyAnswersWithinTwoDays.
  ///
  /// In en, this message translates to:
  /// **'The owner usually answers within two days.'**
  String get theOwnerUsuallyAnswersWithinTwoDays;

  /// No description provided for @theOwnerWasTold.
  ///
  /// In en, this message translates to:
  /// **'The owner was told'**
  String get theOwnerWasTold;

  /// No description provided for @thePanelOfSuppliersComesWithTheProfessionalPlan.
  ///
  /// In en, this message translates to:
  /// **'The panel of suppliers comes with the professional plan.'**
  String get thePanelOfSuppliersComesWithTheProfessionalPlan;

  /// No description provided for @thePasswordNeedsAtLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'The password needs at least 8 characters.'**
  String get thePasswordNeedsAtLeast8Characters;

  /// No description provided for @thePaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment failed'**
  String get thePaymentFailed;

  /// No description provided for @thePaymentWasNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'The payment was not completed.'**
  String get thePaymentWasNotCompleted;

  /// No description provided for @thePhotosAreNotOfThisProperty.
  ///
  /// In en, this message translates to:
  /// **'The photos are not of this property'**
  String get thePhotosAreNotOfThisProperty;

  /// No description provided for @thePlanRenewsByItselfYouCanCancelAnyTime.
  ///
  /// In en, this message translates to:
  /// **'The plan renews by itself; you can cancel any time.'**
  String get thePlanRenewsByItselfYouCanCancelAnyTime;

  /// No description provided for @thePlanStaysActiveUntilThenListingsAboveTheFreeOnesArePaused.
  ///
  /// In en, this message translates to:
  /// **'The plan stays active until {date}, then listings above the free ones are paused.'**
  String thePlanStaysActiveUntilThenListingsAboveTheFreeOnesArePaused(String date);

  /// No description provided for @thePriceInTheMarket.
  ///
  /// In en, this message translates to:
  /// **'The price in the market'**
  String get thePriceInTheMarket;

  /// No description provided for @thePriceIsTooHigh.
  ///
  /// In en, this message translates to:
  /// **'The price is too high'**
  String get thePriceIsTooHigh;

  /// No description provided for @thereAreNotEnoughListingsInThisAreaForAChartYet.
  ///
  /// In en, this message translates to:
  /// **'There are not enough listings in this area for a chart yet.'**
  String get thereAreNotEnoughListingsInThisAreaForAChartYet;

  /// No description provided for @thereAreNotEnoughSimilarListingsHereForASuggestion.
  ///
  /// In en, this message translates to:
  /// **'There are not enough similar listings here for a suggestion.'**
  String get thereAreNotEnoughSimilarListingsHereForASuggestion;

  /// No description provided for @theReceiptIsInYourWalletAndYourEmail.
  ///
  /// In en, this message translates to:
  /// **'The receipt is in your wallet and your email.'**
  String get theReceiptIsInYourWalletAndYourEmail;

  /// No description provided for @thereIsAProblemWithOrder.
  ///
  /// In en, this message translates to:
  /// **'There is a problem with order {code}.'**
  String thereIsAProblemWithOrder(String code);

  /// No description provided for @theRenewalFailed.
  ///
  /// In en, this message translates to:
  /// **'The renewal failed'**
  String get theRenewalFailed;

  /// No description provided for @theRentIsLate.
  ///
  /// In en, this message translates to:
  /// **'The rent is late'**
  String get theRentIsLate;

  /// No description provided for @theRepairerMayComeInWhenIAmNotHome.
  ///
  /// In en, this message translates to:
  /// **'The repairer may come in when I am not home'**
  String get theRepairerMayComeInWhenIAmNotHome;

  /// No description provided for @theRestIsPaidTheTransferIsSignedAndTheKeysAreHandedOver.
  ///
  /// In en, this message translates to:
  /// **'The rest is paid, the transfer is signed and the keys are handed over.'**
  String get theRestIsPaidTheTransferIsSignedAndTheKeysAreHandedOver;

  /// No description provided for @theReviewerAskedForChanges.
  ///
  /// In en, this message translates to:
  /// **'The reviewer asked for changes'**
  String get theReviewerAskedForChanges;

  /// No description provided for @theSellerMadeACounterOffer.
  ///
  /// In en, this message translates to:
  /// **'The seller made a counter-offer'**
  String get theSellerMadeACounterOffer;

  /// No description provided for @theServiceChargePaysForTheSharedPartsOfTheBuildingCleaningTheLiftLightsAndInsurance.
  ///
  /// In en, this message translates to:
  /// **'The service charge pays for the shared parts of the building: cleaning, the lift, lights and insurance.'**
  String get theServiceChargePaysForTheSharedPartsOfTheBuildingCleaningTheLiftLightsAndInsurance;

  /// No description provided for @theServiceFeeIsNotRefundedIfTheHostCancelsYouGetEverythingBack.
  ///
  /// In en, this message translates to:
  /// **'The service fee is not refunded. If the host cancels, you get everything back.'**
  String get theServiceFeeIsNotRefundedIfTheHostCancelsYouGetEverythingBack;

  /// No description provided for @theShareOfEachSideAndWhichFlatsAreYours.
  ///
  /// In en, this message translates to:
  /// **'The share of each side and which flats are yours'**
  String get theShareOfEachSideAndWhichFlatsAreYours;

  /// No description provided for @theShortestStayIsNights.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The shortest stay is 1 night.} other{The shortest stay is {count} nights.}}'**
  String theShortestStayIsNights(int count);

  /// No description provided for @theTaxesAndFeesOfThisCountryAreNotSetYet.
  ///
  /// In en, this message translates to:
  /// **'The taxes and fees of this country are not set yet.'**
  String get theTaxesAndFeesOfThisCountryAreNotSetYet;

  /// No description provided for @theTitleCanHaveAtMostCharacters.
  ///
  /// In en, this message translates to:
  /// **'The title can have at most {count} characters.'**
  String theTitleCanHaveAtMostCharacters(String count);

  /// No description provided for @theTitleDeedIsIssuedInYourName.
  ///
  /// In en, this message translates to:
  /// **'The title deed is issued in your name.'**
  String get theTitleDeedIsIssuedInYourName;

  /// No description provided for @theValueIsEstimatedEachMonthFromSimilarHomesInTheSameArea.
  ///
  /// In en, this message translates to:
  /// **'The value is estimated each month from similar homes in the same area.'**
  String get theValueIsEstimatedEachMonthFromSimilarHomesInTheSameArea;

  /// No description provided for @theVisitIsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The visit is confirmed'**
  String get theVisitIsConfirmed;

  /// No description provided for @theVisitTimeChanged.
  ///
  /// In en, this message translates to:
  /// **'The visit time changed'**
  String get theVisitTimeChanged;

  /// No description provided for @theVisitWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'The visit was cancelled'**
  String get theVisitWasCancelled;

  /// No description provided for @theVisitWasDeclined.
  ///
  /// In en, this message translates to:
  /// **'The visit was declined'**
  String get theVisitWasDeclined;

  /// No description provided for @theWalletBalanceIsNotEnoughForThis.
  ///
  /// In en, this message translates to:
  /// **'The wallet balance is not enough for this.'**
  String get theWalletBalanceIsNotEnoughForThis;

  /// No description provided for @theWalletCanHoldAtMost.
  ///
  /// In en, this message translates to:
  /// **'The wallet can hold at most €{amount}.'**
  String theWalletCanHoldAtMost(String amount);

  /// No description provided for @theWalletIsLowYouCanPayByCard.
  ///
  /// In en, this message translates to:
  /// **'The wallet is low; you can pay by card.'**
  String get theWalletIsLowYouCanPayByCard;

  /// No description provided for @theWalletOnlyPaysInsideAtlasItCannotBeWithdrawnOrSent.
  ///
  /// In en, this message translates to:
  /// **'The wallet only pays inside Atlas; it cannot be withdrawn or sent.'**
  String get theWalletOnlyPaysInsideAtlasItCannotBeWithdrawnOrSent;

  /// No description provided for @theWholeWorldOfPropertyInOneApp.
  ///
  /// In en, this message translates to:
  /// **'The whole world of property in one app'**
  String get theWholeWorldOfPropertyInOneApp;

  /// No description provided for @theWholeWorldOfPropertyInOnePlace.
  ///
  /// In en, this message translates to:
  /// **'The whole world of property, in one place'**
  String get theWholeWorldOfPropertyInOnePlace;

  /// No description provided for @theWorkIsBehindSchedule.
  ///
  /// In en, this message translates to:
  /// **'The work is behind schedule'**
  String get theWorkIsBehindSchedule;

  /// No description provided for @theWorkWasDelivered.
  ///
  /// In en, this message translates to:
  /// **'The work was delivered'**
  String get theWorkWasDelivered;

  /// No description provided for @theYearRowByRow.
  ///
  /// In en, this message translates to:
  /// **'The year, row by row'**
  String get theYearRowByRow;

  /// No description provided for @thisBookingHasEnded.
  ///
  /// In en, this message translates to:
  /// **'This booking has ended'**
  String get thisBookingHasEnded;

  /// No description provided for @thisEmailIsNotValid.
  ///
  /// In en, this message translates to:
  /// **'This email is not valid'**
  String get thisEmailIsNotValid;

  /// No description provided for @thisIsAnEstimateAndDoesNotReplaceAdviceFromABankOrALawyer.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate and does not replace advice from a bank or a lawyer.'**
  String get thisIsAnEstimateAndDoesNotReplaceAdviceFromABankOrALawyer;

  /// No description provided for @thisListingHasNoFloorPlanYet.
  ///
  /// In en, this message translates to:
  /// **'This listing has no floor plan yet.'**
  String get thisListingHasNoFloorPlanYet;

  /// No description provided for @thisListingIsFree.
  ///
  /// In en, this message translates to:
  /// **'This listing is free'**
  String get thisListingIsFree;

  /// No description provided for @thisNegotiationHasEnded.
  ///
  /// In en, this message translates to:
  /// **'This negotiation has ended.'**
  String get thisNegotiationHasEnded;

  /// No description provided for @thisPartOfAtlasIsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This part of Atlas is coming soon.'**
  String get thisPartOfAtlasIsComingSoon;

  /// No description provided for @thisProjectHasNoBankGuaranteeAskTheDeveloperHowPaymentsAreProtected.
  ///
  /// In en, this message translates to:
  /// **'This project has no bank guarantee. Ask the developer how payments are protected.'**
  String get thisProjectHasNoBankGuaranteeAskTheDeveloperHowPaymentsAreProtected;

  /// No description provided for @thisPropertysHistory.
  ///
  /// In en, this message translates to:
  /// **'This property\'s history'**
  String get thisPropertysHistory;

  /// No description provided for @thisPropertyWasSold.
  ///
  /// In en, this message translates to:
  /// **'This property was sold'**
  String get thisPropertyWasSold;

  /// No description provided for @thisSignInMethodIsNotAvailableYet.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not available yet.'**
  String get thisSignInMethodIsNotAvailableYet;

  /// No description provided for @thisTextIsBeingPrepared.
  ///
  /// In en, this message translates to:
  /// **'This text is being prepared'**
  String get thisTextIsBeingPrepared;

  /// No description provided for @thisViewNeedsTheCameraAndLocation.
  ///
  /// In en, this message translates to:
  /// **'This view needs the camera and location'**
  String get thisViewNeedsTheCameraAndLocation;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @thousandShort.
  ///
  /// In en, this message translates to:
  /// **'K'**
  String get thousandShort;

  /// No description provided for @threeChoicesShapeTheRestOfTheForm.
  ///
  /// In en, this message translates to:
  /// **'Three choices shape the rest of the form.'**
  String get threeChoicesShapeTheRestOfTheForm;

  /// No description provided for @threeDimensionalOrVideoVisit.
  ///
  /// In en, this message translates to:
  /// **'3D or video visit'**
  String get threeDimensionalOrVideoVisit;

  /// No description provided for @threeSixty.
  ///
  /// In en, this message translates to:
  /// **'360°'**
  String get threeSixty;

  /// No description provided for @throughOurPaymentPartner.
  ///
  /// In en, this message translates to:
  /// **'Through our payment partner'**
  String get throughOurPaymentPartner;

  /// No description provided for @tidiness.
  ///
  /// In en, this message translates to:
  /// **'Tidiness'**
  String get tidiness;

  /// No description provided for @timesAreInTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Times are in {zone}'**
  String timesAreInTimeZone(String zone);

  /// No description provided for @titleDeed.
  ///
  /// In en, this message translates to:
  /// **'Title deed'**
  String get titleDeed;

  /// No description provided for @titleDeedIssued.
  ///
  /// In en, this message translates to:
  /// **'Title deed issued'**
  String get titleDeedIssued;

  /// No description provided for @titleTransfer.
  ///
  /// In en, this message translates to:
  /// **'Title transfer'**
  String get titleTransfer;

  /// No description provided for @toApplyForAJob.
  ///
  /// In en, this message translates to:
  /// **'to apply for a job'**
  String get toApplyForAJob;

  /// No description provided for @toApplyToRent.
  ///
  /// In en, this message translates to:
  /// **'to apply to rent'**
  String get toApplyToRent;

  /// No description provided for @toAskAnAdvisor.
  ///
  /// In en, this message translates to:
  /// **'to ask an advisor'**
  String get toAskAnAdvisor;

  /// No description provided for @toAskForPrices.
  ///
  /// In en, this message translates to:
  /// **'to ask for prices'**
  String get toAskForPrices;

  /// No description provided for @toBookAVisit.
  ///
  /// In en, this message translates to:
  /// **'to book a visit'**
  String get toBookAVisit;

  /// No description provided for @todaysMaterialPrices.
  ///
  /// In en, this message translates to:
  /// **'Today\'s material prices'**
  String get todaysMaterialPrices;

  /// No description provided for @todaysPricePerUnit.
  ///
  /// In en, this message translates to:
  /// **'Today\'s price per unit'**
  String get todaysPricePerUnit;

  /// No description provided for @todaysPrices.
  ///
  /// In en, this message translates to:
  /// **'Today\'s prices'**
  String get todaysPrices;

  /// No description provided for @todaysPriceWasSaved.
  ///
  /// In en, this message translates to:
  /// **'Today\'s price was saved'**
  String get todaysPriceWasSaved;

  /// No description provided for @todaysTasksCount.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tasks ({count})'**
  String todaysTasksCount(int count);

  /// No description provided for @toFindListingsWithinAKilometreOfYou.
  ///
  /// In en, this message translates to:
  /// **'To find listings within a kilometre of you'**
  String get toFindListingsWithinAKilometreOfYou;

  /// No description provided for @toFollowYourProperties.
  ///
  /// In en, this message translates to:
  /// **'to follow your properties'**
  String get toFollowYourProperties;

  /// No description provided for @toGetJobAlerts.
  ///
  /// In en, this message translates to:
  /// **'to get job alerts'**
  String get toGetJobAlerts;

  /// No description provided for @toGetMovingPrices.
  ///
  /// In en, this message translates to:
  /// **'to get moving prices'**
  String get toGetMovingPrices;

  /// No description provided for @toMakeAnOffer.
  ///
  /// In en, this message translates to:
  /// **'to make an offer'**
  String get toMakeAnOffer;

  /// No description provided for @toMakeAProfessionalProfile.
  ///
  /// In en, this message translates to:
  /// **'to make a professional profile'**
  String get toMakeAProfessionalProfile;

  /// No description provided for @ton.
  ///
  /// In en, this message translates to:
  /// **'ton'**
  String get ton;

  /// No description provided for @tookTheirPriceBack.
  ///
  /// In en, this message translates to:
  /// **'Took their price back'**
  String get tookTheirPriceBack;

  /// No description provided for @topContractors.
  ///
  /// In en, this message translates to:
  /// **'Top contractors'**
  String get topContractors;

  /// No description provided for @topOfSearchResults.
  ///
  /// In en, this message translates to:
  /// **'Top of search results'**
  String get topOfSearchResults;

  /// No description provided for @toPostAJob.
  ///
  /// In en, this message translates to:
  /// **'to post a job'**
  String get toPostAJob;

  /// No description provided for @toPostAListing.
  ///
  /// In en, this message translates to:
  /// **'To post a listing'**
  String get toPostAListing;

  /// No description provided for @topUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get topUp;

  /// No description provided for @topUpAmount.
  ///
  /// In en, this message translates to:
  /// **'Top up {amount}'**
  String topUpAmount(String amount);

  /// No description provided for @topUps.
  ///
  /// In en, this message translates to:
  /// **'Top-ups'**
  String get topUps;

  /// No description provided for @topUpTheWallet.
  ///
  /// In en, this message translates to:
  /// **'Top up the wallet'**
  String get topUpTheWallet;

  /// No description provided for @toReportARepair.
  ///
  /// In en, this message translates to:
  /// **'to report a repair'**
  String get toReportARepair;

  /// No description provided for @toReserveToday.
  ///
  /// In en, this message translates to:
  /// **'To reserve today'**
  String get toReserveToday;

  /// No description provided for @toSaveASearch.
  ///
  /// In en, this message translates to:
  /// **'To save a search'**
  String get toSaveASearch;

  /// No description provided for @toSaveThisListing.
  ///
  /// In en, this message translates to:
  /// **'to save this listing'**
  String get toSaveThisListing;

  /// No description provided for @toSeeYourAccount.
  ///
  /// In en, this message translates to:
  /// **'To see your account'**
  String get toSeeYourAccount;

  /// No description provided for @toSeeYourMessages.
  ///
  /// In en, this message translates to:
  /// **'To see your messages'**
  String get toSeeYourMessages;

  /// No description provided for @toSendAMessage.
  ///
  /// In en, this message translates to:
  /// **'to send a message'**
  String get toSendAMessage;

  /// No description provided for @totalIncludingVat.
  ///
  /// In en, this message translates to:
  /// **'Total including VAT'**
  String get totalIncludingVat;

  /// No description provided for @totalInterest.
  ///
  /// In en, this message translates to:
  /// **'Total interest'**
  String get totalInterest;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total price'**
  String get totalPrice;

  /// No description provided for @toUnit.
  ///
  /// In en, this message translates to:
  /// **'To ({unit})'**
  String toUnit(String unit);

  /// No description provided for @toWriteAReview.
  ///
  /// In en, this message translates to:
  /// **'to write a review'**
  String get toWriteAReview;

  /// No description provided for @toWriteToSupport.
  ///
  /// In en, this message translates to:
  /// **'to write to support'**
  String get toWriteToSupport;

  /// No description provided for @toWriteToTheBusiness.
  ///
  /// In en, this message translates to:
  /// **'to write to the business'**
  String get toWriteToTheBusiness;

  /// No description provided for @transferDay.
  ///
  /// In en, this message translates to:
  /// **'Transfer day'**
  String get transferDay;

  /// No description provided for @translateAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Translate automatically'**
  String get translateAutomatically;

  /// No description provided for @translated.
  ///
  /// In en, this message translates to:
  /// **'Translated · see original'**
  String get translated;

  /// No description provided for @translateMessagesAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Translate messages automatically'**
  String get translateMessagesAutomatically;

  /// No description provided for @translateTheDescription.
  ///
  /// In en, this message translates to:
  /// **'Translate the description'**
  String get translateTheDescription;

  /// No description provided for @truckWithACrane.
  ///
  /// In en, this message translates to:
  /// **'Truck with a crane'**
  String get truckWithACrane;

  /// No description provided for @tryAnotherWordOrSearchAllListings.
  ///
  /// In en, this message translates to:
  /// **'Try another word or search all listings.'**
  String get tryAnotherWordOrSearchAllListings;

  /// No description provided for @turn.
  ///
  /// In en, this message translates to:
  /// **'Turn'**
  String get turn;

  /// No description provided for @turnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get turnOff;

  /// No description provided for @turnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// No description provided for @turnOnAccessForAtlasInYourPhoneSettingsUntilThenYouCanSeeNearbyListingsOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Turn on access for Atlas in your phone settings. Until then you can see nearby listings on the map.'**
  String get turnOnAccessForAtlasInYourPhoneSettingsUntilThenYouCanSeeNearbyListingsOnTheMap;

  /// No description provided for @turnOnEveryLightAndOpenTheCurtains.
  ///
  /// In en, this message translates to:
  /// **'Turn on every light and open the curtains.'**
  String get turnOnEveryLightAndOpenTheCurtains;

  /// No description provided for @turnOnTheJobAlertToHearOfNewOnes.
  ///
  /// In en, this message translates to:
  /// **'Turn on the job alert to hear of new ones.'**
  String get turnOnTheJobAlertToHearOfNewOnes;

  /// No description provided for @turnThemOnToHearAboutMessagesAndVisits.
  ///
  /// In en, this message translates to:
  /// **'Turn them on to hear about messages and visits.'**
  String get turnThemOnToHearAboutMessagesAndVisits;

  /// No description provided for @twelveMonths.
  ///
  /// In en, this message translates to:
  /// **'Twelve months'**
  String get twelveMonths;

  /// No description provided for @twoBedroomFlatWithASeaView.
  ///
  /// In en, this message translates to:
  /// **'Two-bedroom flat with a sea view'**
  String get twoBedroomFlatWithASeaView;

  /// No description provided for @twoMonthsFree.
  ///
  /// In en, this message translates to:
  /// **'2 months free'**
  String get twoMonthsFree;

  /// No description provided for @twoYears.
  ///
  /// In en, this message translates to:
  /// **'2 years'**
  String get twoYears;

  /// No description provided for @typeOfDeal.
  ///
  /// In en, this message translates to:
  /// **'Type of deal'**
  String get typeOfDeal;

  /// No description provided for @typeOfDocument.
  ///
  /// In en, this message translates to:
  /// **'Type of document'**
  String get typeOfDocument;

  /// No description provided for @typeOfListing.
  ///
  /// In en, this message translates to:
  /// **'Type of listing'**
  String get typeOfListing;

  /// No description provided for @typeOfProperty.
  ///
  /// In en, this message translates to:
  /// **'Type of property'**
  String get typeOfProperty;

  /// No description provided for @typeOfWork.
  ///
  /// In en, this message translates to:
  /// **'Type of work'**
  String get typeOfWork;

  /// No description provided for @typeWordToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type “{word}” to confirm'**
  String typeWordToConfirm(String word);

  /// No description provided for @underConstruction.
  ///
  /// In en, this message translates to:
  /// **'Under construction'**
  String get underConstruction;

  /// No description provided for @unitCode.
  ///
  /// In en, this message translates to:
  /// **'Unit {code}'**
  String unitCode(String code);

  /// No description provided for @units.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units;

  /// No description provided for @unitTypes.
  ///
  /// In en, this message translates to:
  /// **'Unit types'**
  String get unitTypes;

  /// No description provided for @unknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get unknownDevice;

  /// No description provided for @unlikely.
  ///
  /// In en, this message translates to:
  /// **'Unlikely'**
  String get unlikely;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// No description provided for @untitledListing.
  ///
  /// In en, this message translates to:
  /// **'Untitled listing'**
  String get untitledListing;

  /// No description provided for @upcomingVisits.
  ///
  /// In en, this message translates to:
  /// **'Upcoming visits'**
  String get upcomingVisits;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @updatedTime.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String updatedTime(String time);

  /// No description provided for @uploadAgain.
  ///
  /// In en, this message translates to:
  /// **'Upload again'**
  String get uploadAgain;

  /// No description provided for @uploadingCount.
  ///
  /// In en, this message translates to:
  /// **'Uploading {count}…'**
  String uploadingCount(String count);

  /// No description provided for @uploadTheOwnershipDocument.
  ///
  /// In en, this message translates to:
  /// **'Upload the ownership document'**
  String get uploadTheOwnershipDocument;

  /// No description provided for @upToPrice.
  ///
  /// In en, this message translates to:
  /// **'Up to {price}'**
  String upToPrice(String price);

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @usage.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get usage;

  /// No description provided for @use8To100CharactersWithALetterADigitAndASymbol.
  ///
  /// In en, this message translates to:
  /// **'Use 8 to 100 characters with a letter, a digit and a symbol'**
  String get use8To100CharactersWithALetterADigitAndASymbol;

  /// No description provided for @useA360CameraOrThePanoramaModeOfYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Use a 360° camera or the panorama mode of your phone.'**
  String get useA360CameraOrThePanoramaModeOfYourPhone;

  /// No description provided for @useMyCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useMyCurrentLocation;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocation;

  /// No description provided for @usuallyReviewedInUnder2Hours.
  ///
  /// In en, this message translates to:
  /// **'Usually reviewed in under 2 hours'**
  String get usuallyReviewedInUnder2Hours;

  /// No description provided for @usualPricePerNight.
  ///
  /// In en, this message translates to:
  /// **'Usual price per night'**
  String get usualPricePerNight;

  /// No description provided for @valueForMoney.
  ///
  /// In en, this message translates to:
  /// **'Value for money'**
  String get valueForMoney;

  /// No description provided for @valuer.
  ///
  /// In en, this message translates to:
  /// **'Valuer'**
  String get valuer;

  /// No description provided for @vatNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT number'**
  String get vatNumber;

  /// No description provided for @vatStampDutyAndTheLawyerArePaidSeparately.
  ///
  /// In en, this message translates to:
  /// **'VAT, stamp duty and the lawyer are paid separately.'**
  String get vatStampDutyAndTheLawyerArePaidSeparately;

  /// No description provided for @verifiedAndLicensed.
  ///
  /// In en, this message translates to:
  /// **'Verified and licensed'**
  String get verifiedAndLicensed;

  /// No description provided for @verifiedByAtlas.
  ///
  /// In en, this message translates to:
  /// **'Verified by Atlas'**
  String get verifiedByAtlas;

  /// No description provided for @verifiedListingsAreTrustedMore.
  ///
  /// In en, this message translates to:
  /// **'Verified listings are trusted more'**
  String get verifiedListingsAreTrustedMore;

  /// No description provided for @verifiedListingsGetMoreMessagesAndKeepScamsAway.
  ///
  /// In en, this message translates to:
  /// **'Verified listings get more messages and keep scams away.'**
  String get verifiedListingsGetMoreMessagesAndKeepScamsAway;

  /// No description provided for @verifiedListingsWithClearPricesMapVirtualToursAndTheFullCostOfBuying.
  ///
  /// In en, this message translates to:
  /// **'Verified listings with clear prices, a map, virtual tours and the full cost of buying.'**
  String get verifiedListingsWithClearPricesMapVirtualToursAndTheFullCostOfBuying;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @verifyIdentity.
  ///
  /// In en, this message translates to:
  /// **'Verify identity'**
  String get verifyIdentity;

  /// No description provided for @verifyingTakesAbout2MinutesAndIsNeededTo.
  ///
  /// In en, this message translates to:
  /// **'Verifying takes about 2 minutes and is needed to:'**
  String get verifyingTakesAbout2MinutesAndIsNeededTo;

  /// No description provided for @verifyYourIdentity.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity'**
  String get verifyYourIdentity;

  /// No description provided for @verifyYourIdentityFirst.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity first'**
  String get verifyYourIdentityFirst;

  /// No description provided for @versionNumber.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionNumber(String version);

  /// No description provided for @veryLikely.
  ///
  /// In en, this message translates to:
  /// **'Very likely'**
  String get veryLikely;

  /// No description provided for @videoVisit.
  ///
  /// In en, this message translates to:
  /// **'Video visit'**
  String get videoVisit;

  /// No description provided for @viewers.
  ///
  /// In en, this message translates to:
  /// **'Viewers'**
  String get viewers;

  /// No description provided for @viewersOnlySeeThePanel.
  ///
  /// In en, this message translates to:
  /// **'Viewers only see the panel; they cannot change anything.'**
  String get viewersOnlySeeThePanel;

  /// No description provided for @viewOnly.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get viewOnly;

  /// No description provided for @viewsAndSaves.
  ///
  /// In en, this message translates to:
  /// **'{views} views · {saves} saves'**
  String viewsAndSaves(String views, String saves);

  /// No description provided for @viewsIn30Days.
  ///
  /// In en, this message translates to:
  /// **'Views in 30 days'**
  String get viewsIn30Days;

  /// No description provided for @viewsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Views per day'**
  String get viewsPerDay;

  /// No description provided for @viewsPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Views per week'**
  String get viewsPerWeek;

  /// No description provided for @viewsSavesMessages.
  ///
  /// In en, this message translates to:
  /// **'{views} views · {saves} saves · {messages} messages'**
  String viewsSavesMessages(String views, String saves, String messages);

  /// No description provided for @viewTheListing.
  ///
  /// In en, this message translates to:
  /// **'View the listing'**
  String get viewTheListing;

  /// No description provided for @virtualTour.
  ///
  /// In en, this message translates to:
  /// **'Virtual tour'**
  String get virtualTour;

  /// No description provided for @virtualTour360.
  ///
  /// In en, this message translates to:
  /// **'Virtual tour 360°'**
  String get virtualTour360;

  /// No description provided for @visit.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get visit;

  /// No description provided for @visitDetails.
  ///
  /// In en, this message translates to:
  /// **'Visit details'**
  String get visitDetails;

  /// No description provided for @visitRequested.
  ///
  /// In en, this message translates to:
  /// **'Visit requested'**
  String get visitRequested;

  /// No description provided for @visitRequests.
  ///
  /// In en, this message translates to:
  /// **'Visit requests'**
  String get visitRequests;

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visits;

  /// No description provided for @visitsAndMessages.
  ///
  /// In en, this message translates to:
  /// **'Visits and messages'**
  String get visitsAndMessages;

  /// No description provided for @visitsAreFreeYouCanCancelUpToTwoHoursBefore.
  ///
  /// In en, this message translates to:
  /// **'Visits are free. You can cancel up to 2 hours before.'**
  String get visitsAreFreeYouCanCancelUpToTwoHoursBefore;

  /// No description provided for @waitingForAFee.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a fee'**
  String get waitingForAFee;

  /// No description provided for @waitingForAnAnswer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an answer'**
  String get waitingForAnAnswer;

  /// No description provided for @waitingForPrices.
  ///
  /// In en, this message translates to:
  /// **'Waiting for prices'**
  String get waitingForPrices;

  /// No description provided for @waitingForPricesWeTellYouWhenOneArrives.
  ///
  /// In en, this message translates to:
  /// **'Waiting for prices. We tell you when one arrives.'**
  String get waitingForPricesWeTellYouWhenOneArrives;

  /// No description provided for @waitingForTheAgent.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the agent'**
  String get waitingForTheAgent;

  /// No description provided for @waitingForTheBuyer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer'**
  String get waitingForTheBuyer;

  /// No description provided for @waitingForTheHost.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the host'**
  String get waitingForTheHost;

  /// No description provided for @waitingForTheirPrice.
  ///
  /// In en, this message translates to:
  /// **'Waiting for their price'**
  String get waitingForTheirPrice;

  /// No description provided for @waitingForTheOwnerToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the owner to confirm'**
  String get waitingForTheOwnerToConfirm;

  /// No description provided for @waitingForTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the seller'**
  String get waitingForTheSeller;

  /// No description provided for @waitingForYourPrice.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your price'**
  String get waitingForYourPrice;

  /// No description provided for @walletBalance.
  ///
  /// In en, this message translates to:
  /// **'Wallet balance'**
  String get walletBalance;

  /// No description provided for @walletBalanceAmount.
  ///
  /// In en, this message translates to:
  /// **'Wallet balance: {amount}'**
  String walletBalanceAmount(String amount);

  /// No description provided for @walletTopUp.
  ///
  /// In en, this message translates to:
  /// **'Wallet top-up'**
  String get walletTopUp;

  /// No description provided for @walls.
  ///
  /// In en, this message translates to:
  /// **'Walls'**
  String get walls;

  /// No description provided for @warm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get warm;

  /// No description provided for @warrantyInMonths.
  ///
  /// In en, this message translates to:
  /// **'Warranty (months)'**
  String get warrantyInMonths;

  /// No description provided for @warrantyMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month warranty} other{{count} months warranty}}'**
  String warrantyMonths(int count);

  /// No description provided for @waysToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Ways to sign in'**
  String get waysToSignIn;

  /// No description provided for @weAnswerInPersianAndEnglish.
  ///
  /// In en, this message translates to:
  /// **'We answer in Persian and English.'**
  String get weAnswerInPersianAndEnglish;

  /// No description provided for @weCanTellYouWhenASimilarPropertyIsListed.
  ///
  /// In en, this message translates to:
  /// **'We can tell you when a similar property is listed.'**
  String get weCanTellYouWhenASimilarPropertyIsListed;

  /// No description provided for @weCheckEveryListingBeforeItIsPublished.
  ///
  /// In en, this message translates to:
  /// **'We check every listing before it is published.'**
  String get weCheckEveryListingBeforeItIsPublished;

  /// No description provided for @weCheckTheLicenceWithinOneWorkingDay.
  ///
  /// In en, this message translates to:
  /// **'We check the licence within one working day.'**
  String get weCheckTheLicenceWithinOneWorkingDay;

  /// No description provided for @weCheckTheOwnershipDocument.
  ///
  /// In en, this message translates to:
  /// **'We check the ownership document'**
  String get weCheckTheOwnershipDocument;

  /// No description provided for @weCheckTheTextAndPhotos.
  ///
  /// In en, this message translates to:
  /// **'We check the text and photos'**
  String get weCheckTheTextAndPhotos;

  /// No description provided for @weCouldNotVerifyYou.
  ///
  /// In en, this message translates to:
  /// **'We could not verify you'**
  String get weCouldNotVerifyYou;

  /// No description provided for @weeklyDiscountPercent.
  ///
  /// In en, this message translates to:
  /// **'Weekly discount (%)'**
  String get weeklyDiscountPercent;

  /// No description provided for @weRemindYouADayAndAnHourBefore.
  ///
  /// In en, this message translates to:
  /// **'We remind you a day and an hour before.'**
  String get weRemindYouADayAndAnHourBefore;

  /// No description provided for @weSendANotificationWhenTheSellerLowersThePrice.
  ///
  /// In en, this message translates to:
  /// **'We send a notification when the seller lowers the price.'**
  String get weSendANotificationWhenTheSellerLowersThePrice;

  /// No description provided for @weTellYouAboutNewOpeningsLikeThese.
  ///
  /// In en, this message translates to:
  /// **'We tell you about new openings like these.'**
  String get weTellYouAboutNewOpeningsLikeThese;

  /// No description provided for @weTellYouByNotificationAndEmailYouDoNotNeedToKeepThisPageOpen.
  ///
  /// In en, this message translates to:
  /// **'We tell you by notification and email; you do not need to keep this page open.'**
  String get weTellYouByNotificationAndEmailYouDoNotNeedToKeepThisPageOpen;

  /// No description provided for @weTellYouWhenAPriceMovesMoreThan5Percent.
  ///
  /// In en, this message translates to:
  /// **'We tell you when a price moves more than 5%.'**
  String get weTellYouWhenAPriceMovesMoreThan5Percent;

  /// No description provided for @weTellYouWhenTheEmployerMovesYourApplication.
  ///
  /// In en, this message translates to:
  /// **'We tell you when the employer moves your application.'**
  String get weTellYouWhenTheEmployerMovesYourApplication;

  /// No description provided for @weTellYouWhenTheStepChanges.
  ///
  /// In en, this message translates to:
  /// **'We tell you when the step changes.'**
  String get weTellYouWhenTheStepChanges;

  /// No description provided for @weWillTellYouAboutNewListingsOf.
  ///
  /// In en, this message translates to:
  /// **'We\'ll tell you about new listings of “{name}” {when}.'**
  String weWillTellYouAboutNewListingsOf(String name, String when);

  /// No description provided for @whatAreYouHereFor.
  ///
  /// In en, this message translates to:
  /// **'What are you here for?'**
  String get whatAreYouHereFor;

  /// No description provided for @whatAreYouPosting.
  ///
  /// In en, this message translates to:
  /// **'What are you posting?'**
  String get whatAreYouPosting;

  /// No description provided for @whatDoPeopleComeToAtlasFor.
  ///
  /// In en, this message translates to:
  /// **'What do people come to Atlas for?'**
  String get whatDoPeopleComeToAtlasFor;

  /// No description provided for @whatDoYouNeed.
  ///
  /// In en, this message translates to:
  /// **'What do you need?'**
  String get whatDoYouNeed;

  /// No description provided for @whatHappened.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get whatHappened;

  /// No description provided for @whatInPlace.
  ///
  /// In en, this message translates to:
  /// **'{what} in {place}'**
  String whatInPlace(String what, String place);

  /// No description provided for @whatIsALead.
  ///
  /// In en, this message translates to:
  /// **'What is a lead?'**
  String get whatIsALead;

  /// No description provided for @whatIsLeftToDo.
  ///
  /// In en, this message translates to:
  /// **'What is left to do?'**
  String get whatIsLeftToDo;

  /// No description provided for @whatIsNearby.
  ///
  /// In en, this message translates to:
  /// **'What is nearby'**
  String get whatIsNearby;

  /// No description provided for @whatIsWrongWithThisListing.
  ///
  /// In en, this message translates to:
  /// **'What is wrong with this listing?'**
  String get whatIsWrongWithThisListing;

  /// No description provided for @whatKind.
  ///
  /// In en, this message translates to:
  /// **'What kind?'**
  String get whatKind;

  /// No description provided for @whatMakesThisPlaceSpecial.
  ///
  /// In en, this message translates to:
  /// **'What makes this place special?'**
  String get whatMakesThisPlaceSpecial;

  /// No description provided for @whatShouldBeDoneWhatStateIsItInNow.
  ///
  /// In en, this message translates to:
  /// **'What should be done? What state is it in now?'**
  String get whatShouldBeDoneWhatStateIsItInNow;

  /// No description provided for @whatTheChargePaysFor.
  ///
  /// In en, this message translates to:
  /// **'What the charge pays for'**
  String get whatTheChargePaysFor;

  /// No description provided for @whatToPromote.
  ///
  /// In en, this message translates to:
  /// **'What to promote'**
  String get whatToPromote;

  /// No description provided for @whatWillYouUseAtlasFor.
  ///
  /// In en, this message translates to:
  /// **'What will you use Atlas for?'**
  String get whatWillYouUseAtlasFor;

  /// No description provided for @whatYouGet.
  ///
  /// In en, this message translates to:
  /// **'What you get'**
  String get whatYouGet;

  /// No description provided for @whatYouGetOnePerLine.
  ///
  /// In en, this message translates to:
  /// **'What you get (one per line)'**
  String get whatYouGetOnePerLine;

  /// No description provided for @whatYouWillNeed.
  ///
  /// In en, this message translates to:
  /// **'What you will need'**
  String get whatYouWillNeed;

  /// No description provided for @whenBothSidesSignTheSaleContract.
  ///
  /// In en, this message translates to:
  /// **'When both sides sign the sale contract'**
  String get whenBothSidesSignTheSaleContract;

  /// No description provided for @whenCanYouStart.
  ///
  /// In en, this message translates to:
  /// **'When can you start?'**
  String get whenCanYouStart;

  /// No description provided for @whenItComesBackInFull.
  ///
  /// In en, this message translates to:
  /// **'When it comes back in full'**
  String get whenItComesBackInFull;

  /// No description provided for @whenItIsPaid.
  ///
  /// In en, this message translates to:
  /// **'When it is paid'**
  String get whenItIsPaid;

  /// No description provided for @whenItReachesTheOwner.
  ///
  /// In en, this message translates to:
  /// **'When it reaches the owner'**
  String get whenItReachesTheOwner;

  /// No description provided for @whenItReachesTheSeller.
  ///
  /// In en, this message translates to:
  /// **'When it reaches the seller'**
  String get whenItReachesTheSeller;

  /// No description provided for @whenToStart.
  ///
  /// In en, this message translates to:
  /// **'When to start'**
  String get whenToStart;

  /// No description provided for @whereAreYouLooking.
  ///
  /// In en, this message translates to:
  /// **'Where are you looking?'**
  String get whereAreYouLooking;

  /// No description provided for @whereAreYouLookingForProperty.
  ///
  /// In en, this message translates to:
  /// **'Where are you looking for property?'**
  String get whereAreYouLookingForProperty;

  /// No description provided for @whereIsTheProblem.
  ///
  /// In en, this message translates to:
  /// **'Where is the problem?'**
  String get whereIsTheProblem;

  /// No description provided for @whereIsTheProperty.
  ///
  /// In en, this message translates to:
  /// **'Where is the property?'**
  String get whereIsTheProperty;

  /// No description provided for @whereIsYourNextHome.
  ///
  /// In en, this message translates to:
  /// **'Where is your next home?'**
  String get whereIsYourNextHome;

  /// No description provided for @whereItShows.
  ///
  /// In en, this message translates to:
  /// **'Where it shows'**
  String get whereItShows;

  /// No description provided for @whoAreYou.
  ///
  /// In en, this message translates to:
  /// **'Who are you?'**
  String get whoAreYou;

  /// No description provided for @wholeCity.
  ///
  /// In en, this message translates to:
  /// **'Whole city'**
  String get wholeCity;

  /// No description provided for @wholeCountry.
  ///
  /// In en, this message translates to:
  /// **'Whole country'**
  String get wholeCountry;

  /// No description provided for @whoPaysThePermitsAndTaxes.
  ///
  /// In en, this message translates to:
  /// **'Who pays the permits and taxes'**
  String get whoPaysThePermitsAndTaxes;

  /// No description provided for @whoSeesMyPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Who sees my phone number'**
  String get whoSeesMyPhoneNumber;

  /// No description provided for @whoToAskOf.
  ///
  /// In en, this message translates to:
  /// **'Who to ask ({count} of {max})'**
  String whoToAskOf(int count, int max);

  /// No description provided for @whyAmISeeingThese.
  ///
  /// In en, this message translates to:
  /// **'Why am I seeing these?'**
  String get whyAmISeeingThese;

  /// No description provided for @whyApproximate.
  ///
  /// In en, this message translates to:
  /// **'Why approximate'**
  String get whyApproximate;

  /// No description provided for @whyAreYouBuying.
  ///
  /// In en, this message translates to:
  /// **'Why are you buying?'**
  String get whyAreYouBuying;

  /// No description provided for @whyAreYouCancelling.
  ///
  /// In en, this message translates to:
  /// **'Why are you cancelling?'**
  String get whyAreYouCancelling;

  /// No description provided for @widenThePriceRangeOrAddNearbyDistrictsWeCanTellYouWhenAMatchingListingComes.
  ///
  /// In en, this message translates to:
  /// **'Widen the price range or add nearby districts. We can tell you when a matching listing comes.'**
  String get widenThePriceRangeOrAddNearbyDistrictsWeCanTellYouWhenAMatchingListingComes;

  /// No description provided for @windowsFace.
  ///
  /// In en, this message translates to:
  /// **'Windows face'**
  String get windowsFace;

  /// No description provided for @withAnAccountSaveListingsGetPriceAlertsAndBookVisits.
  ///
  /// In en, this message translates to:
  /// **'With an account, save listings, get price alerts and book visits.'**
  String get withAnAccountSaveListingsGetPriceAlertsAndBookVisits;

  /// No description provided for @withdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get withdrawn;

  /// No description provided for @withdrawTheOffer.
  ///
  /// In en, this message translates to:
  /// **'Withdraw the offer'**
  String get withdrawTheOffer;

  /// No description provided for @withFeatures.
  ///
  /// In en, this message translates to:
  /// **'With {features}.'**
  String withFeatures(String features);

  /// No description provided for @withinTheMarketRange.
  ///
  /// In en, this message translates to:
  /// **'Within the market range'**
  String get withinTheMarketRange;

  /// No description provided for @withOwners.
  ///
  /// In en, this message translates to:
  /// **'With owners'**
  String get withOwners;

  /// No description provided for @withTheFurniture.
  ///
  /// In en, this message translates to:
  /// **'With the furniture'**
  String get withTheFurniture;

  /// No description provided for @workAndInvestment.
  ///
  /// In en, this message translates to:
  /// **'Work and investment'**
  String get workAndInvestment;

  /// No description provided for @workAndServices.
  ///
  /// In en, this message translates to:
  /// **'Work and services'**
  String get workAndServices;

  /// No description provided for @workAreas.
  ///
  /// In en, this message translates to:
  /// **'Work areas'**
  String get workAreas;

  /// No description provided for @workDone.
  ///
  /// In en, this message translates to:
  /// **'Work done'**
  String get workDone;

  /// No description provided for @workField.
  ///
  /// In en, this message translates to:
  /// **'Work field'**
  String get workField;

  /// No description provided for @workingSince.
  ///
  /// In en, this message translates to:
  /// **'Working since'**
  String get workingSince;

  /// No description provided for @workOutAllCostsAndTheLoan.
  ///
  /// In en, this message translates to:
  /// **'Work out all costs and the loan'**
  String get workOutAllCostsAndTheLoan;

  /// No description provided for @workServicesAndInvestment.
  ///
  /// In en, this message translates to:
  /// **'Work, services and investment'**
  String get workServicesAndInvestment;

  /// No description provided for @worksProject.
  ///
  /// In en, this message translates to:
  /// **'Works project'**
  String get worksProject;

  /// No description provided for @writeALongerDescription.
  ///
  /// In en, this message translates to:
  /// **'Write a longer description'**
  String get writeALongerDescription;

  /// No description provided for @writeAMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get writeAMessage;

  /// No description provided for @writeAName.
  ///
  /// In en, this message translates to:
  /// **'Write a name.'**
  String get writeAName;

  /// No description provided for @writeATitle.
  ///
  /// In en, this message translates to:
  /// **'Write a title.'**
  String get writeATitle;

  /// No description provided for @writeATitleOfAtLeast5Characters.
  ///
  /// In en, this message translates to:
  /// **'Write a title of at least 5 characters.'**
  String get writeATitleOfAtLeast5Characters;

  /// No description provided for @writeAtLeast20Characters.
  ///
  /// In en, this message translates to:
  /// **'Write at least 20 characters.'**
  String get writeAtLeast20Characters;

  /// No description provided for @writeAtLeast30CharactersAboutYourself.
  ///
  /// In en, this message translates to:
  /// **'Write at least 30 characters about yourself.'**
  String get writeAtLeast30CharactersAboutYourself;

  /// No description provided for @writeAtLeastOneRequirement.
  ///
  /// In en, this message translates to:
  /// **'Write at least one requirement.'**
  String get writeAtLeastOneRequirement;

  /// No description provided for @writeItForMe.
  ///
  /// In en, this message translates to:
  /// **'Write it for me'**
  String get writeItForMe;

  /// No description provided for @writeTheLowestPay.
  ///
  /// In en, this message translates to:
  /// **'Write the lowest pay.'**
  String get writeTheLowestPay;

  /// No description provided for @writeWhatIsNotFinished.
  ///
  /// In en, this message translates to:
  /// **'Write what is not finished'**
  String get writeWhatIsNotFinished;

  /// No description provided for @writeWhatIsWrong.
  ///
  /// In en, this message translates to:
  /// **'Write what is wrong.'**
  String get writeWhatIsWrong;

  /// No description provided for @writeYourOccupation.
  ///
  /// In en, this message translates to:
  /// **'Write your occupation.'**
  String get writeYourOccupation;

  /// No description provided for @wrongPriceOrDetails.
  ///
  /// In en, this message translates to:
  /// **'Wrong price or details'**
  String get wrongPriceOrDetails;

  /// No description provided for @yearBuilt.
  ///
  /// In en, this message translates to:
  /// **'Year built'**
  String get yearBuilt;

  /// No description provided for @yearlyCosts.
  ///
  /// In en, this message translates to:
  /// **'Yearly costs'**
  String get yearlyCosts;

  /// No description provided for @yearsOfExperienceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year of experience} other{{count} years of experience}}'**
  String yearsOfExperienceCount(int count);

  /// No description provided for @yearsOfExperienceNeeded.
  ///
  /// In en, this message translates to:
  /// **'Years of experience needed'**
  String get yearsOfExperienceNeeded;

  /// No description provided for @yearsOfWork.
  ///
  /// In en, this message translates to:
  /// **'Years of work'**
  String get yearsOfWork;

  /// No description provided for @yieldAndResidency.
  ///
  /// In en, this message translates to:
  /// **'Yield and residency'**
  String get yieldAndResidency;

  /// No description provided for @yieldCalculator.
  ///
  /// In en, this message translates to:
  /// **'Yield calculator'**
  String get yieldCalculator;

  /// No description provided for @youAgreed.
  ///
  /// In en, this message translates to:
  /// **'You agreed'**
  String get youAgreed;

  /// No description provided for @youApplied.
  ///
  /// In en, this message translates to:
  /// **'You applied · {stage}'**
  String youApplied(String stage);

  /// No description provided for @youAreOnTheFreePlan.
  ///
  /// In en, this message translates to:
  /// **'You are on the free plan'**
  String get youAreOnTheFreePlan;

  /// No description provided for @youAreTheBuyerOrTenant.
  ///
  /// In en, this message translates to:
  /// **'You are the buyer or tenant'**
  String get youAreTheBuyerOrTenant;

  /// No description provided for @youAreTheSellerOrOwner.
  ///
  /// In en, this message translates to:
  /// **'You are the seller or owner'**
  String get youAreTheSellerOrOwner;

  /// No description provided for @youBuyAHomeBeforeItIsBuiltAndPayInStagesAsTheBuildingRises.
  ///
  /// In en, this message translates to:
  /// **'You buy a home before it is built and pay in stages as the building rises.'**
  String get youBuyAHomeBeforeItIsBuiltAndPayInStagesAsTheBuildingRises;

  /// No description provided for @youCanCancelForFreeUpToTwoHoursBeforeTheVisit.
  ///
  /// In en, this message translates to:
  /// **'You can cancel for free up to 2 hours before the visit.'**
  String get youCanCancelForFreeUpToTwoHoursBeforeTheVisit;

  /// No description provided for @youCanChangeItLaterInSettings.
  ///
  /// In en, this message translates to:
  /// **'You can change it later in settings.'**
  String get youCanChangeItLaterInSettings;

  /// No description provided for @youCanChangeTheseLaterInSettingsToo.
  ///
  /// In en, this message translates to:
  /// **'You can change these later in settings too.'**
  String get youCanChangeTheseLaterInSettingsToo;

  /// No description provided for @youCanCompareUpToThreeProperties.
  ///
  /// In en, this message translates to:
  /// **'You can compare up to 3 properties'**
  String get youCanCompareUpToThreeProperties;

  /// No description provided for @youCanReportWithoutAnAccount.
  ///
  /// In en, this message translates to:
  /// **'You can report without an account.'**
  String get youCanReportWithoutAnAccount;

  /// No description provided for @youCanSearchListingCodesTooForExample.
  ///
  /// In en, this message translates to:
  /// **'You can search listing codes too, for example {code}.'**
  String youCanSearchListingCodesTooForExample(String code);

  /// No description provided for @youCanSignInAgainAnyTime.
  ///
  /// In en, this message translates to:
  /// **'You can sign in again any time.'**
  String get youCanSignInAgainAnyTime;

  /// No description provided for @youCanStillKeepIt.
  ///
  /// In en, this message translates to:
  /// **'You can still keep it.'**
  String get youCanStillKeepIt;

  /// No description provided for @youDoNotNeedToBeThereInPerson.
  ///
  /// In en, this message translates to:
  /// **'You do not need to be there in person.'**
  String get youDoNotNeedToBeThereInPerson;

  /// No description provided for @youGetAmount.
  ///
  /// In en, this message translates to:
  /// **'You get {amount}'**
  String youGetAmount(String amount);

  /// No description provided for @youGetTheReports.
  ///
  /// In en, this message translates to:
  /// **'You get the reports'**
  String get youGetTheReports;

  /// No description provided for @youGiveTheLandABuilderBuildsAndYouGetAShareOfTheFlatsInsteadOfMoney.
  ///
  /// In en, this message translates to:
  /// **'You give the land, a builder builds, and you get a share of the flats instead of money.'**
  String get youGiveTheLandABuilderBuildsAndYouGetAShareOfTheFlatsInsteadOfMoney;

  /// No description provided for @youHave30DaysToTakeItBack.
  ///
  /// In en, this message translates to:
  /// **'You have 30 days to take it back.'**
  String get youHave30DaysToTakeItBack;

  /// No description provided for @youHaveAnUnfinishedDraft.
  ///
  /// In en, this message translates to:
  /// **'You have an unfinished draft'**
  String get youHaveAnUnfinishedDraft;

  /// No description provided for @youHaveNoRecentSearches.
  ///
  /// In en, this message translates to:
  /// **'You have no recent searches.'**
  String get youHaveNoRecentSearches;

  /// No description provided for @youHaveNoShortStayPlaceYet.
  ///
  /// In en, this message translates to:
  /// **'You have no short-stay place yet'**
  String get youHaveNoShortStayPlaceYet;

  /// No description provided for @youHaveNoVisitsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no visits yet'**
  String get youHaveNoVisitsYet;

  /// No description provided for @youNeed.
  ///
  /// In en, this message translates to:
  /// **'You need'**
  String get youNeed;

  /// No description provided for @youNeedOnePerLine.
  ///
  /// In en, this message translates to:
  /// **'You need (one per line)'**
  String get youNeedOnePerLine;

  /// No description provided for @youPayTheContractorDirectlyTheyMarkEachPaymentWhenItArrives.
  ///
  /// In en, this message translates to:
  /// **'You pay the contractor directly; they mark each payment when it arrives.'**
  String get youPayTheContractorDirectlyTheyMarkEachPaymentWhenItArrives;

  /// No description provided for @youPayTheDepositIntoASafeAccount.
  ///
  /// In en, this message translates to:
  /// **'You pay the deposit into a safe account.'**
  String get youPayTheDepositIntoASafeAccount;

  /// No description provided for @youPayTheSupplierDirectlyOnDeliveryOrByInvoice.
  ///
  /// In en, this message translates to:
  /// **'You pay the supplier directly, on delivery or by invoice.'**
  String get youPayTheSupplierDirectlyOnDeliveryOrByInvoice;

  /// No description provided for @yourAccountIsBeingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account is being deleted'**
  String get yourAccountIsBeingDeleted;

  /// No description provided for @yourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get yourAnswer;

  /// No description provided for @yourAnswerWasSent.
  ///
  /// In en, this message translates to:
  /// **'Your answer was sent'**
  String get yourAnswerWasSent;

  /// No description provided for @yourApplicationWasSent.
  ///
  /// In en, this message translates to:
  /// **'Your application was sent'**
  String get yourApplicationWasSent;

  /// No description provided for @yourBooking.
  ///
  /// In en, this message translates to:
  /// **'Your booking'**
  String get yourBooking;

  /// No description provided for @yourBookingWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your booking was cancelled'**
  String get yourBookingWasCancelled;

  /// No description provided for @yourBusiness.
  ///
  /// In en, this message translates to:
  /// **'Your business'**
  String get yourBusiness;

  /// No description provided for @yourBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Your business name'**
  String get yourBusinessName;

  /// No description provided for @yourChoice.
  ///
  /// In en, this message translates to:
  /// **'Your choice'**
  String get yourChoice;

  /// No description provided for @yourFirstOpeningIsFree.
  ///
  /// In en, this message translates to:
  /// **'Your first opening is free.'**
  String get yourFirstOpeningIsFree;

  /// No description provided for @yourFirstPromotion.
  ///
  /// In en, this message translates to:
  /// **'Your first promotion'**
  String get yourFirstPromotion;

  /// No description provided for @yourFreeListingHereIsInUse.
  ///
  /// In en, this message translates to:
  /// **'Your free listing here is in use'**
  String get yourFreeListingHereIsInUse;

  /// No description provided for @yourFreeOpeningIsUsedMoreCostAFeeOrComeWithAPlan.
  ///
  /// In en, this message translates to:
  /// **'Your free opening is used. More cost a fee or come with a plan.'**
  String get yourFreeOpeningIsUsedMoreCostAFeeOrComeWithAPlan;

  /// No description provided for @yourIdentityIsNotVerifiedYet.
  ///
  /// In en, this message translates to:
  /// **'Your identity is not verified yet'**
  String get yourIdentityIsNotVerifiedYet;

  /// No description provided for @yourIdentityIsVerified.
  ///
  /// In en, this message translates to:
  /// **'Your identity is verified'**
  String get yourIdentityIsVerified;

  /// No description provided for @yourLand.
  ///
  /// In en, this message translates to:
  /// **'Your land'**
  String get yourLand;

  /// No description provided for @yourListingIsPublishedUsuallyInUnder2Hours.
  ///
  /// In en, this message translates to:
  /// **'Your listing is published, usually in under 2 hours.'**
  String get yourListingIsPublishedUsuallyInUnder2Hours;

  /// No description provided for @yourListingsAreRemovedFromTheResults.
  ///
  /// In en, this message translates to:
  /// **'Your listings are removed from the results.'**
  String get yourListingsAreRemovedFromTheResults;

  /// No description provided for @yourLocationCouldNotBeFound.
  ///
  /// In en, this message translates to:
  /// **'Your location could not be found'**
  String get yourLocationCouldNotBeFound;

  /// No description provided for @yourLocationCouldNotBeRead.
  ///
  /// In en, this message translates to:
  /// **'Your location could not be read.'**
  String get yourLocationCouldNotBeRead;

  /// No description provided for @yourMessagesStayWithTheNameDeletedUser.
  ///
  /// In en, this message translates to:
  /// **'Your messages stay, with the name “Deleted user”.'**
  String get yourMessagesStayWithTheNameDeletedUser;

  /// No description provided for @yourOffer.
  ///
  /// In en, this message translates to:
  /// **'Your offer'**
  String get yourOffer;

  /// No description provided for @yourOpeningIsInReview.
  ///
  /// In en, this message translates to:
  /// **'Your opening is in review'**
  String get yourOpeningIsInReview;

  /// No description provided for @yourOwnValueOptional.
  ///
  /// In en, this message translates to:
  /// **'Your own value (optional)'**
  String get yourOwnValueOptional;

  /// No description provided for @yourPlaces.
  ///
  /// In en, this message translates to:
  /// **'Your places'**
  String get yourPlaces;

  /// No description provided for @yourPrice.
  ///
  /// In en, this message translates to:
  /// **'Your price'**
  String get yourPrice;

  /// No description provided for @yourPriceIsAboveSimilarListingsBringingItCloserBringsMoreMessages.
  ///
  /// In en, this message translates to:
  /// **'Your price is above similar listings; bringing it closer brings more messages.'**
  String get yourPriceIsAboveSimilarListingsBringingItCloserBringsMoreMessages;

  /// No description provided for @yourProfileIsActive.
  ///
  /// In en, this message translates to:
  /// **'Your profile is active'**
  String get yourProfileIsActive;

  /// No description provided for @yourQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get yourQuestion;

  /// No description provided for @yourRent.
  ///
  /// In en, this message translates to:
  /// **'Your rent'**
  String get yourRent;

  /// No description provided for @yourReview.
  ///
  /// In en, this message translates to:
  /// **'Your review'**
  String get yourReview;

  /// No description provided for @yours.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get yours;

  /// No description provided for @yourSavedSearchesAndListings.
  ///
  /// In en, this message translates to:
  /// **'Your saved searches and listings'**
  String get yourSavedSearchesAndListings;

  /// No description provided for @yourSignatureHasTheSameWeightAsOnPaper.
  ///
  /// In en, this message translates to:
  /// **'Your digital signature has the same weight as on paper.'**
  String get yourSignatureHasTheSameWeightAsOnPaper;

  /// No description provided for @yourSignatureWasRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your signature was recorded'**
  String get yourSignatureWasRecorded;

  /// No description provided for @yourStayIsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your stay is confirmed'**
  String get yourStayIsConfirmed;

  /// No description provided for @yourTopUpsAndPaymentsShowHere.
  ///
  /// In en, this message translates to:
  /// **'Your top-ups and payments show here.'**
  String get yourTopUpsAndPaymentsShowHere;

  /// No description provided for @yourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn'**
  String get yourTurn;

  /// No description provided for @yourValue.
  ///
  /// In en, this message translates to:
  /// **'Your value'**
  String get yourValue;

  /// No description provided for @yourVisitRequestWasSent.
  ///
  /// In en, this message translates to:
  /// **'Your visit request was sent'**
  String get yourVisitRequestWasSent;

  /// No description provided for @yourWalletBalanceGoesBackToYourCard.
  ///
  /// In en, this message translates to:
  /// **'Your wallet balance goes back to your card.'**
  String get yourWalletBalanceGoesBackToYourCard;

  /// No description provided for @yourWalletIsToppedUpByWhatIsMissing.
  ///
  /// In en, this message translates to:
  /// **'Your wallet is topped up by what is missing.'**
  String get yourWalletIsToppedUpByWhatIsMissing;

  /// No description provided for @aboutAvaHamrah.
  ///
  /// In en, this message translates to:
  /// **'About AvaHamrah'**
  String get aboutAvaHamrah;

  /// No description provided for @agreementDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Agreement downloaded'**
  String get agreementDownloaded;

  /// No description provided for @allOperators.
  ///
  /// In en, this message translates to:
  /// **'All operators'**
  String get allOperators;

  /// No description provided for @allowedToDrive.
  ///
  /// In en, this message translates to:
  /// **'Allowed to drive'**
  String get allowedToDrive;

  /// No description provided for @amazingCharge.
  ///
  /// In en, this message translates to:
  /// **'Amazing'**
  String get amazingCharge;

  /// No description provided for @amountInRial.
  ///
  /// In en, this message translates to:
  /// **'Amount in rial'**
  String get amountInRial;

  /// No description provided for @areYouSureAboutTheEnteredPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Are you sure about the entered postal code?'**
  String get areYouSureAboutTheEnteredPostalCode;

  /// No description provided for @avaHamrahApplication.
  ///
  /// In en, this message translates to:
  /// **'Ava Hamrah application'**
  String get avaHamrahApplication;

  /// No description provided for @avaHamrahOfficialWebsite.
  ///
  /// In en, this message translates to:
  /// **'AvaHamrah official website'**
  String get avaHamrahOfficialWebsite;

  /// No description provided for @avaHamrahSystem.
  ///
  /// In en, this message translates to:
  /// **'AvaHamrah system'**
  String get avaHamrahSystem;

  /// No description provided for @betweenMinAndMaxRials.
  ///
  /// In en, this message translates to:
  /// **'Between {min} and {max} Rials'**
  String betweenMinAndMaxRials(Object max, Object min);

  /// No description provided for @billIdCheckDigit.
  ///
  /// In en, this message translates to:
  /// **'Bill ID check digit'**
  String get billIdCheckDigit;

  /// No description provided for @billInquiry.
  ///
  /// In en, this message translates to:
  /// **'Bill inquiry'**
  String get billInquiry;

  /// No description provided for @buyAndSell18KGoldOnline.
  ///
  /// In en, this message translates to:
  /// **'Buy and sell 18K gold online'**
  String get buyAndSell18KGoldOnline;

  /// No description provided for @buyingGoldIsClosedRightNow.
  ///
  /// In en, this message translates to:
  /// **'Buying gold is not possible right now'**
  String get buyingGoldIsClosedRightNow;

  /// No description provided for @buyInsurance.
  ///
  /// In en, this message translates to:
  /// **'Buy insurance'**
  String get buyInsurance;

  /// No description provided for @buyItem.
  ///
  /// In en, this message translates to:
  /// **'Buy {item}'**
  String buyItem(Object item);

  /// No description provided for @cached.
  ///
  /// In en, this message translates to:
  /// **'Cached'**
  String get cached;

  /// No description provided for @cardToCard.
  ///
  /// In en, this message translates to:
  /// **'Card to card'**
  String get cardToCard;

  /// No description provided for @charities.
  ///
  /// In en, this message translates to:
  /// **'Charities'**
  String get charities;

  /// No description provided for @charity.
  ///
  /// In en, this message translates to:
  /// **'Charity'**
  String get charity;

  /// No description provided for @charityAmountHint.
  ///
  /// In en, this message translates to:
  /// **'The amount can be a number between {min} and {max} rials'**
  String charityAmountHint(Object min, Object max);

  /// No description provided for @charityChooseAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose amount'**
  String get charityChooseAmount;

  /// No description provided for @charityColorHint.
  ///
  /// In en, this message translates to:
  /// **'Write the colour as #RRGGBB'**
  String get charityColorHint;

  /// No description provided for @charityDonation.
  ///
  /// In en, this message translates to:
  /// **'Charity donation'**
  String get charityDonation;

  /// No description provided for @charityEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose or enter an amount'**
  String get charityEnterAmount;

  /// No description provided for @charityName.
  ///
  /// In en, this message translates to:
  /// **'Charity name'**
  String get charityName;

  /// No description provided for @charitySettlement.
  ///
  /// In en, this message translates to:
  /// **'Charity settlement'**
  String get charitySettlement;

  /// No description provided for @charitySettlementAccount.
  ///
  /// In en, this message translates to:
  /// **'Charity settlement account'**
  String get charitySettlementAccount;

  /// No description provided for @charitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get charitySubtitle;

  /// No description provided for @checkManagement.
  ///
  /// In en, this message translates to:
  /// **'Check management'**
  String get checkManagement;

  /// No description provided for @checkOrderStatus.
  ///
  /// In en, this message translates to:
  /// **'Check order status'**
  String get checkOrderStatus;

  /// No description provided for @civicPartnership.
  ///
  /// In en, this message translates to:
  /// **'Civic Partnership'**
  String get civicPartnership;

  /// No description provided for @companionPackages.
  ///
  /// In en, this message translates to:
  /// **'Companion packages'**
  String get companionPackages;

  /// No description provided for @companyCode.
  ///
  /// In en, this message translates to:
  /// **'Company code'**
  String get companyCode;

  /// No description provided for @completeUserInformation.
  ///
  /// In en, this message translates to:
  /// **'Complete user information'**
  String get completeUserInformation;

  /// No description provided for @confirmationDate.
  ///
  /// In en, this message translates to:
  /// **'Confirmation date'**
  String get confirmationDate;

  /// No description provided for @confirmPurchase.
  ///
  /// In en, this message translates to:
  /// **'Confirm purchase'**
  String get confirmPurchase;

  /// No description provided for @confirmSale.
  ///
  /// In en, this message translates to:
  /// **'Confirm sale'**
  String get confirmSale;

  /// No description provided for @controlDigits.
  ///
  /// In en, this message translates to:
  /// **'Control digits'**
  String get controlDigits;

  /// No description provided for @creditValidation.
  ///
  /// In en, this message translates to:
  /// **'Credit validation'**
  String get creditValidation;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @deviceSerial.
  ///
  /// In en, this message translates to:
  /// **'Device serial'**
  String get deviceSerial;

  /// No description provided for @drivingLicense.
  ///
  /// In en, this message translates to:
  /// **'Driving license'**
  String get drivingLicense;

  /// No description provided for @electricityWaterGas.
  ///
  /// In en, this message translates to:
  /// **'Electricity, water, gas'**
  String get electricityWaterGas;

  /// No description provided for @enterAnAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get enterAnAmount;

  /// No description provided for @entered.
  ///
  /// In en, this message translates to:
  /// **'Entered'**
  String get entered;

  /// No description provided for @enterTheBillIdAndPaymentIdOrScanItsBarcode.
  ///
  /// In en, this message translates to:
  /// **'Enter the bill ID and payment ID or scan its barcode'**
  String get enterTheBillIdAndPaymentIdOrScanItsBarcode;

  /// No description provided for @enterTheDrivingLicenseNumberToInquire.
  ///
  /// In en, this message translates to:
  /// **'Enter the driving license number to inquire'**
  String get enterTheDrivingLicenseNumberToInquire;

  /// No description provided for @enterThePrepaidSimCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter the prepaid SIM card number'**
  String get enterThePrepaidSimCardNumber;

  /// No description provided for @enterYourPostalCodeCorrectlyAndInquire.
  ///
  /// In en, this message translates to:
  /// **'Enter your postal code correctly and inquire.'**
  String get enterYourPostalCodeCorrectlyAndInquire;

  /// No description provided for @errorLoadingBalance.
  ///
  /// In en, this message translates to:
  /// **'Error loading balance'**
  String get errorLoadingBalance;

  /// No description provided for @estimatedAmount.
  ///
  /// In en, this message translates to:
  /// **'Estimated amount'**
  String get estimatedAmount;

  /// No description provided for @estimatedGold.
  ///
  /// In en, this message translates to:
  /// **'Estimated gold'**
  String get estimatedGold;

  /// No description provided for @excitingCharge.
  ///
  /// In en, this message translates to:
  /// **'Exciting (Shoorangiz)'**
  String get excitingCharge;

  /// No description provided for @expected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get expected;

  /// No description provided for @expiresToday.
  ///
  /// In en, this message translates to:
  /// **'Expires today'**
  String get expiresToday;

  /// No description provided for @finalConsumer.
  ///
  /// In en, this message translates to:
  /// **'Final Consumer'**
  String get finalConsumer;

  /// No description provided for @financialRecords.
  ///
  /// In en, this message translates to:
  /// **'Financial records'**
  String get financialRecords;

  /// No description provided for @firstControlDigit.
  ///
  /// In en, this message translates to:
  /// **'First control digit'**
  String get firstControlDigit;

  /// No description provided for @foreigners.
  ///
  /// In en, this message translates to:
  /// **'Foreigners'**
  String get foreigners;

  /// No description provided for @freeway.
  ///
  /// In en, this message translates to:
  /// **'Freeway'**
  String get freeway;

  /// No description provided for @freewayTollsInquiry.
  ///
  /// In en, this message translates to:
  /// **'Freeway tolls inquiry'**
  String get freewayTollsInquiry;

  /// No description provided for @goldPriceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Price unavailable'**
  String get goldPriceUnavailable;

  /// No description provided for @goldPurchasedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Gold purchased successfully'**
  String get goldPurchasedSuccessfully;

  /// No description provided for @goldSoldSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Gold sold successfully'**
  String get goldSoldSuccessfully;

  /// No description provided for @goldTrading.
  ///
  /// In en, this message translates to:
  /// **'Gold trading'**
  String get goldTrading;

  /// No description provided for @goldTransactions.
  ///
  /// In en, this message translates to:
  /// **'Gold transactions'**
  String get goldTransactions;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodNight.
  ///
  /// In en, this message translates to:
  /// **'Good night'**
  String get goodNight;

  /// No description provided for @goodNoon.
  ///
  /// In en, this message translates to:
  /// **'Good noon'**
  String get goodNoon;

  /// No description provided for @hasImage.
  ///
  /// In en, this message translates to:
  /// **'Has image'**
  String get hasImage;

  /// No description provided for @iAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept the app\'s {terms}'**
  String iAcceptTerms(Object terms);

  /// No description provided for @iHaveReadAndAcceptTheAgreement.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the agreement'**
  String get iHaveReadAndAcceptTheAgreement;

  /// No description provided for @informationConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Information confirmation'**
  String get informationConfirmation;

  /// No description provided for @inquire.
  ///
  /// In en, this message translates to:
  /// **'Inquire'**
  String get inquire;

  /// No description provided for @inquireAgain.
  ///
  /// In en, this message translates to:
  /// **'Inquire again'**
  String get inquireAgain;

  /// No description provided for @inquiry.
  ///
  /// In en, this message translates to:
  /// **'Inquiry'**
  String get inquiry;

  /// No description provided for @inquiryCost.
  ///
  /// In en, this message translates to:
  /// **'Inquiry cost'**
  String get inquiryCost;

  /// No description provided for @inquiryDate.
  ///
  /// In en, this message translates to:
  /// **'Inquiry date'**
  String get inquiryDate;

  /// No description provided for @installationDate.
  ///
  /// In en, this message translates to:
  /// **'Installation date'**
  String get installationDate;

  /// No description provided for @instantTransfer.
  ///
  /// In en, this message translates to:
  /// **'Instant transfer'**
  String get instantTransfer;

  /// No description provided for @internet.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get internet;

  /// No description provided for @internetDataPackage.
  ///
  /// In en, this message translates to:
  /// **'Internet data package'**
  String get internetDataPackage;

  /// No description provided for @invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get invalid;

  /// No description provided for @invalidBarcodePleaseEnterTheIdsManually.
  ///
  /// In en, this message translates to:
  /// **'Invalid barcode, please enter the IDs manually'**
  String get invalidBarcodePleaseEnterTheIdsManually;

  /// No description provided for @irancellHamrahEAvalRightel.
  ///
  /// In en, this message translates to:
  /// **'Irancell, Hamrah-e Aval, Rightel'**
  String get irancellHamrahEAvalRightel;

  /// No description provided for @landlinePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Landline phone number'**
  String get landlinePhoneNumber;

  /// No description provided for @legalPerson.
  ///
  /// In en, this message translates to:
  /// **'Legal Person'**
  String get legalPerson;

  /// No description provided for @licenseDetails.
  ///
  /// In en, this message translates to:
  /// **'License details'**
  String get licenseDetails;

  /// No description provided for @licenseHolder.
  ///
  /// In en, this message translates to:
  /// **'License holder'**
  String get licenseHolder;

  /// No description provided for @licenseNegativePointInquiry.
  ///
  /// In en, this message translates to:
  /// **'License negative point inquiry'**
  String get licenseNegativePointInquiry;

  /// No description provided for @licenseStatusInquiry.
  ///
  /// In en, this message translates to:
  /// **'License status inquiry'**
  String get licenseStatusInquiry;

  /// No description provided for @loanPreRequest.
  ///
  /// In en, this message translates to:
  /// **'Loan pre-request'**
  String get loanPreRequest;

  /// No description provided for @loanRequest.
  ///
  /// In en, this message translates to:
  /// **'Loan request'**
  String get loanRequest;

  /// No description provided for @loginSlide1Description.
  ///
  /// In en, this message translates to:
  /// **'Reports, online support and contract signing; all services in one app'**
  String get loginSlide1Description;

  /// No description provided for @loginSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Services for ATM owners'**
  String get loginSlide1Title;

  /// No description provided for @loginSlide2Description.
  ///
  /// In en, this message translates to:
  /// **'All financial and payment services; from top-ups and bills to insurance, travel and car services'**
  String get loginSlide2Description;

  /// No description provided for @loginSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Financial and payment services'**
  String get loginSlide2Title;

  /// No description provided for @loginSlide3Description.
  ///
  /// In en, this message translates to:
  /// **'Licensed by eNamad, the national gateway and payment companies'**
  String get loginSlide3Description;

  /// No description provided for @loginSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Secure, trusted'**
  String get loginSlide3Title;

  /// No description provided for @merchantTitleStoreOrBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Merchant title (store or business name)'**
  String get merchantTitleStoreOrBusinessName;

  /// No description provided for @minimumPurchase.
  ///
  /// In en, this message translates to:
  /// **'Minimum purchase'**
  String get minimumPurchase;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @myGold.
  ///
  /// In en, this message translates to:
  /// **'My gold'**
  String get myGold;

  /// No description provided for @myMerchants.
  ///
  /// In en, this message translates to:
  /// **'My merchants'**
  String get myMerchants;

  /// No description provided for @myPos.
  ///
  /// In en, this message translates to:
  /// **'My POS'**
  String get myPos;

  /// No description provided for @myTerminals.
  ///
  /// In en, this message translates to:
  /// **'My terminals'**
  String get myTerminals;

  /// No description provided for @myVehicle.
  ///
  /// In en, this message translates to:
  /// **'My vehicle'**
  String get myVehicle;

  /// No description provided for @myVehicles.
  ///
  /// In en, this message translates to:
  /// **'My vehicles'**
  String get myVehicles;

  /// No description provided for @negativePointDetails.
  ///
  /// In en, this message translates to:
  /// **'Negative point details'**
  String get negativePointDetails;

  /// No description provided for @negativePoints.
  ///
  /// In en, this message translates to:
  /// **'Negative points'**
  String get negativePoints;

  /// No description provided for @newMerchantAgreement.
  ///
  /// In en, this message translates to:
  /// **'New Merchant Agreement'**
  String get newMerchantAgreement;

  /// No description provided for @normalCharge.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get normalCharge;

  /// No description provided for @noSavedData.
  ///
  /// In en, this message translates to:
  /// **'No saved data'**
  String get noSavedData;

  /// No description provided for @noSimCardRegistered.
  ///
  /// In en, this message translates to:
  /// **'No SIM card registered'**
  String get noSimCardRegistered;

  /// No description provided for @notAllowedToDrive.
  ///
  /// In en, this message translates to:
  /// **'Not allowed to drive'**
  String get notAllowedToDrive;

  /// No description provided for @noTransactionsDone.
  ///
  /// In en, this message translates to:
  /// **'No transactions done.'**
  String get noTransactionsDone;

  /// No description provided for @onlineInquiryOfVehicleViolationsLicenseAndPlate.
  ///
  /// In en, this message translates to:
  /// **'Online inquiry of vehicle violations, license and plate'**
  String get onlineInquiryOfVehicleViolationsLicenseAndPlate;

  /// No description provided for @operatorServiceIsTemporarilyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This operator\'s service is temporarily unavailable, so the purchase may fail. Please try again in a few minutes.'**
  String get operatorServiceIsTemporarilyUnavailable;

  /// No description provided for @package.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get package;

  /// No description provided for @payAndInquire.
  ///
  /// In en, this message translates to:
  /// **'Pay and inquire'**
  String get payAndInquire;

  /// No description provided for @plateHistoryInquiry.
  ///
  /// In en, this message translates to:
  /// **'Plate history inquiry'**
  String get plateHistoryInquiry;

  /// No description provided for @plateSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Plate specifications'**
  String get plateSpecifications;

  /// No description provided for @plateStatusInquiry.
  ///
  /// In en, this message translates to:
  /// **'Plate status inquiry'**
  String get plateStatusInquiry;

  /// No description provided for @plateTrackingCode.
  ///
  /// In en, this message translates to:
  /// **'Plate tracking code'**
  String get plateTrackingCode;

  /// No description provided for @postpaid.
  ///
  /// In en, this message translates to:
  /// **'Postpaid'**
  String get postpaid;

  /// No description provided for @prepaid.
  ///
  /// In en, this message translates to:
  /// **'Prepaid'**
  String get prepaid;

  /// No description provided for @previousInquiryResult.
  ///
  /// In en, this message translates to:
  /// **'Previous inquiry result'**
  String get previousInquiryResult;

  /// No description provided for @printDate.
  ///
  /// In en, this message translates to:
  /// **'Print date'**
  String get printDate;

  /// No description provided for @printTheAgreementSignItAndSendItByPost.
  ///
  /// In en, this message translates to:
  /// **'Print the agreement, sign it and send it by post.'**
  String get printTheAgreementSignItAndSendItByPost;

  /// No description provided for @registerMerchant.
  ///
  /// In en, this message translates to:
  /// **'Register merchant'**
  String get registerMerchant;

  /// No description provided for @registerNewMerchant.
  ///
  /// In en, this message translates to:
  /// **'Register new merchant'**
  String get registerNewMerchant;

  /// No description provided for @reInquiryWithFee.
  ///
  /// In en, this message translates to:
  /// **'Re-inquiry (with fee)'**
  String get reInquiryWithFee;

  /// No description provided for @roaming.
  ///
  /// In en, this message translates to:
  /// **'Roaming'**
  String get roaming;

  /// No description provided for @sayadCheck.
  ///
  /// In en, this message translates to:
  /// **'Sayad check'**
  String get sayadCheck;

  /// No description provided for @secondControlDigit.
  ///
  /// In en, this message translates to:
  /// **'Second control digit'**
  String get secondControlDigit;

  /// No description provided for @selectTheVehicleForInquiry.
  ///
  /// In en, this message translates to:
  /// **'Select the vehicle for {inquiry}'**
  String selectTheVehicleForInquiry(Object inquiry);

  /// No description provided for @sellingGoldIsClosedRightNow.
  ///
  /// In en, this message translates to:
  /// **'Selling gold is not possible right now'**
  String get sellingGoldIsClosedRightNow;

  /// No description provided for @simCard.
  ///
  /// In en, this message translates to:
  /// **'SIM CARD'**
  String get simCard;

  /// No description provided for @simCardCharge.
  ///
  /// In en, this message translates to:
  /// **'SIM card charge'**
  String get simCardCharge;

  /// No description provided for @simType.
  ///
  /// In en, this message translates to:
  /// **'SIM type'**
  String get simType;

  /// No description provided for @startInvoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'Start Invoice Number'**
  String get startInvoiceNumber;

  /// No description provided for @submitRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get submitRequest;

  /// No description provided for @tapToInquire.
  ///
  /// In en, this message translates to:
  /// **'Tap to inquire'**
  String get tapToInquire;

  /// No description provided for @taxAndFees.
  ///
  /// In en, this message translates to:
  /// **'Tax and fees'**
  String get taxAndFees;

  /// No description provided for @taxpayer.
  ///
  /// In en, this message translates to:
  /// **'Taxpayer'**
  String get taxpayer;

  /// No description provided for @taxpayerInformation.
  ///
  /// In en, this message translates to:
  /// **'Taxpayer Information'**
  String get taxpayerInformation;

  /// No description provided for @tdLte.
  ///
  /// In en, this message translates to:
  /// **'TD-LTE'**
  String get tdLte;

  /// No description provided for @terminalNumber.
  ///
  /// In en, this message translates to:
  /// **'Terminal number'**
  String get terminalNumber;

  /// No description provided for @terminalTitle.
  ///
  /// In en, this message translates to:
  /// **'Terminal title'**
  String get terminalTitle;

  /// No description provided for @termsAndRules.
  ///
  /// In en, this message translates to:
  /// **'terms and conditions'**
  String get termsAndRules;

  /// No description provided for @theFinalPriceIsSetAtTheMomentTheOrderIsFilled.
  ///
  /// In en, this message translates to:
  /// **'The final price is set at the moment the order is filled'**
  String get theFinalPriceIsSetAtTheMomentTheOrderIsFilled;

  /// No description provided for @theGoldServiceIsNotAvailableRightNow.
  ///
  /// In en, this message translates to:
  /// **'The gold service is not available right now'**
  String get theGoldServiceIsNotAvailableRightNow;

  /// No description provided for @thereIsNoSavedDataForThisVehicleToGetFreshDataYouMustPayTheInquiryFee.
  ///
  /// In en, this message translates to:
  /// **'There is no saved data for this vehicle. To get fresh data you must pay the inquiry fee.'**
  String get thereIsNoSavedDataForThisVehicleToGetFreshDataYouMustPayTheInquiryFee;

  /// No description provided for @theSupportPasswordWasSentViaSmsToTheNumberRegisteredInTheApp.
  ///
  /// In en, this message translates to:
  /// **'The support password was sent via SMS to the number registered in the app.'**
  String get theSupportPasswordWasSentViaSmsToTheNumberRegisteredInTheApp;

  /// No description provided for @thisServiceWillLaunchSoon.
  ///
  /// In en, this message translates to:
  /// **'This service will launch soon'**
  String get thisServiceWillLaunchSoon;

  /// No description provided for @tollItems.
  ///
  /// In en, this message translates to:
  /// **'Toll items'**
  String get tollItems;

  /// No description provided for @toRegisterAMerchantYourWalletMustHaveAtLeast100000TomansBalance.
  ///
  /// In en, this message translates to:
  /// **'To register a merchant, your wallet must have at least 100,000 Tomans balance.'**
  String get toRegisterAMerchantYourWalletMustHaveAtLeast100000TomansBalance;

  /// No description provided for @totalFreewayTolls.
  ///
  /// In en, this message translates to:
  /// **'Total freeway tolls'**
  String get totalFreewayTolls;

  /// No description provided for @totalViolationAmount.
  ///
  /// In en, this message translates to:
  /// **'Total violation amount'**
  String get totalViolationAmount;

  /// No description provided for @toUseAvaHamrahServicesCompleteYourIdentityInformation.
  ///
  /// In en, this message translates to:
  /// **'To use AvaHamrah services, complete your identity information.'**
  String get toUseAvaHamrahServicesCompleteYourIdentityInformation;

  /// No description provided for @transactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction history'**
  String get transactionHistory;

  /// No description provided for @valid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get valid;

  /// No description provided for @validityAndStatusOfDrivingLicense.
  ///
  /// In en, this message translates to:
  /// **'Validity and status of driving license'**
  String get validityAndStatusOfDrivingLicense;

  /// No description provided for @validityYears.
  ///
  /// In en, this message translates to:
  /// **'Validity years'**
  String get validityYears;

  /// No description provided for @variousInsurances.
  ///
  /// In en, this message translates to:
  /// **'Various insurances'**
  String get variousInsurances;

  /// No description provided for @vehiclePlate.
  ///
  /// In en, this message translates to:
  /// **'Vehicle plate'**
  String get vehiclePlate;

  /// No description provided for @vehiclePlateStatusAndHistory.
  ///
  /// In en, this message translates to:
  /// **'Vehicle plate status and history'**
  String get vehiclePlateStatusAndHistory;

  /// No description provided for @vehicleServices.
  ///
  /// In en, this message translates to:
  /// **'Vehicle services'**
  String get vehicleServices;

  /// No description provided for @vehicleViolationInquiry.
  ///
  /// In en, this message translates to:
  /// **'Vehicle violation inquiry'**
  String get vehicleViolationInquiry;

  /// No description provided for @verificationCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {mobile}'**
  String verificationCodeSentTo(Object mobile);

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @violation.
  ///
  /// In en, this message translates to:
  /// **'Violation'**
  String get violation;

  /// No description provided for @violationItems.
  ///
  /// In en, this message translates to:
  /// **'Violation items'**
  String get violationItems;

  /// No description provided for @violationsPlateAndLicense.
  ///
  /// In en, this message translates to:
  /// **'Violations, plate and license'**
  String get violationsPlateAndLicense;

  /// No description provided for @warnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get warnings;

  /// No description provided for @weeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeks;

  /// No description provided for @womenCharge.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get womenCharge;

  /// No description provided for @wrongPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Wrong Postal Code'**
  String get wrongPostalCode;

  /// No description provided for @youHaveToAcceptTheAgreementToContinue.
  ///
  /// In en, this message translates to:
  /// **'You have to accept the agreement to continue'**
  String get youHaveToAcceptTheAgreementToContinue;

  /// No description provided for @yourGoldBalanceIsNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Your gold balance is not enough'**
  String get yourGoldBalanceIsNotEnough;

  /// No description provided for @yourGoldOrderIsBeingProcessed.
  ///
  /// In en, this message translates to:
  /// **'Your gold order is being processed. Your balance will be updated shortly.'**
  String get yourGoldOrderIsBeingProcessed;

  /// No description provided for @yourRegisteredVehicles.
  ///
  /// In en, this message translates to:
  /// **'Your registered vehicles'**
  String get yourRegisteredVehicles;

  /// No description provided for @yourRequestHasBeenSubmittedAndIsAwaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Your request has been submitted and is awaiting approval.'**
  String get yourRequestHasBeenSubmittedAndIsAwaitingApproval;

  /// No description provided for @yourWalletBalanceIsNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Your wallet balance is not enough'**
  String get yourWalletBalanceIsNotEnough;

  /// No description provided for @youthCharge.
  ///
  /// In en, this message translates to:
  /// **'Youth'**
  String get youthCharge;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @accessTemporarilyDisabled.
  ///
  /// In en, this message translates to:
  /// **'Access temporarily disabled'**
  String get accessTemporarilyDisabled;

  /// No description provided for @addAndCollectTheFee.
  ///
  /// In en, this message translates to:
  /// **'Add and collect the fee'**
  String get addAndCollectTheFee;

  /// No description provided for @addStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Add staff member'**
  String get addStaffMember;

  /// No description provided for @addToReservations.
  ///
  /// In en, this message translates to:
  /// **'Add to reservations'**
  String get addToReservations;

  /// No description provided for @addToTheBlacklist.
  ///
  /// In en, this message translates to:
  /// **'Add to the blacklist'**
  String get addToTheBlacklist;

  /// No description provided for @afterChangingYourPasswordYouWillBeSignedOutOfEveryOtherDevice.
  ///
  /// In en, this message translates to:
  /// **'After changing your password you will be signed out of every other device.'**
  String get afterChangingYourPasswordYouWillBeSignedOutOfEveryOtherDevice;

  /// No description provided for @appliedRate.
  ///
  /// In en, this message translates to:
  /// **'Applied rate'**
  String get appliedRate;

  /// No description provided for @applyDiscount.
  ///
  /// In en, this message translates to:
  /// **'Apply discount'**
  String get applyDiscount;

  /// No description provided for @approximately.
  ///
  /// In en, this message translates to:
  /// **'Approximately'**
  String get approximately;

  /// No description provided for @askYourParkingOwnerOrSupportToResetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Ask your parking owner or support to reset your password.'**
  String get askYourParkingOwnerOrSupportToResetYourPassword;

  /// No description provided for @atLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get atLeast8Characters;

  /// No description provided for @avaPark.
  ///
  /// In en, this message translates to:
  /// **'AvaPark'**
  String get avaPark;

  /// No description provided for @bankCardOnTheDevice.
  ///
  /// In en, this message translates to:
  /// **'Bank card on the device'**
  String get bankCardOnTheDevice;

  /// No description provided for @blacklistCount.
  ///
  /// In en, this message translates to:
  /// **'Blacklist ({count})'**
  String blacklistCount(Object count);

  /// No description provided for @builtInCardReaderFastestWay.
  ///
  /// In en, this message translates to:
  /// **'Built-in card reader · fastest way'**
  String get builtInCardReaderFastestWay;

  /// No description provided for @calculationBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Calculation breakdown'**
  String get calculationBreakdown;

  /// No description provided for @cancelTransaction.
  ///
  /// In en, this message translates to:
  /// **'Cancel transaction'**
  String get cancelTransaction;

  /// No description provided for @cardRead.
  ///
  /// In en, this message translates to:
  /// **'Card read'**
  String get cardRead;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @checkPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Check payment status'**
  String get checkPaymentStatus;

  /// No description provided for @checkPlate.
  ///
  /// In en, this message translates to:
  /// **'Check plate'**
  String get checkPlate;

  /// No description provided for @closeShift.
  ///
  /// In en, this message translates to:
  /// **'Close shift'**
  String get closeShift;

  /// No description provided for @closeShiftAndSettleCash.
  ///
  /// In en, this message translates to:
  /// **'Close shift and settle cash'**
  String get closeShiftAndSettleCash;

  /// No description provided for @codeValidFor.
  ///
  /// In en, this message translates to:
  /// **'Code valid for'**
  String get codeValidFor;

  /// No description provided for @confirmPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm payment'**
  String get confirmPayment;

  /// No description provided for @connectionLost.
  ///
  /// In en, this message translates to:
  /// **'Connection lost'**
  String get connectionLost;

  /// No description provided for @correctTheEntryTime.
  ///
  /// In en, this message translates to:
  /// **'Correct the entry time'**
  String get correctTheEntryTime;

  /// No description provided for @couldNotRenderTheReceipt.
  ///
  /// In en, this message translates to:
  /// **'Could not render the receipt'**
  String get couldNotRenderTheReceipt;

  /// No description provided for @countM.
  ///
  /// In en, this message translates to:
  /// **'{count} m'**
  String countM(Object count);

  /// No description provided for @countParkingSpaces.
  ///
  /// In en, this message translates to:
  /// **'{count} parking spaces'**
  String countParkingSpaces(Object count);

  /// No description provided for @countPeople.
  ///
  /// In en, this message translates to:
  /// **'{count} people'**
  String countPeople(Object count);

  /// No description provided for @countPlates.
  ///
  /// In en, this message translates to:
  /// **'{count} plates'**
  String countPlates(Object count);

  /// No description provided for @countReceiptsAreQueuedForOfflineSending.
  ///
  /// In en, this message translates to:
  /// **'{count} receipts are queued for offline sending'**
  String countReceiptsAreQueuedForOfflineSending(Object count);

  /// No description provided for @countVehiclesAreInsideTheParking.
  ///
  /// In en, this message translates to:
  /// **'{count} vehicles are inside the parking'**
  String countVehiclesAreInsideTheParking(Object count);

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @dailyCapApplied.
  ///
  /// In en, this message translates to:
  /// **'Daily cap applied'**
  String get dailyCapApplied;

  /// No description provided for @dailyEntryLimitForSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Daily entry limit for subscriptions'**
  String get dailyEntryLimitForSubscriptions;

  /// No description provided for @deviceId.
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get deviceId;

  /// No description provided for @durationAfterThatPerMinute.
  ///
  /// In en, this message translates to:
  /// **'{duration} after that (per minute)'**
  String durationAfterThatPerMinute(Object duration);

  /// No description provided for @eachHourAfter.
  ///
  /// In en, this message translates to:
  /// **'Each hour after'**
  String get eachHourAfter;

  /// No description provided for @enterThePlateYouSeeInThePhoto.
  ///
  /// In en, this message translates to:
  /// **'Enter the plate you see in the photo'**
  String get enterThePlateYouSeeInThePhoto;

  /// No description provided for @enterTheTrackingCodeShownByTheTerminalsPaymentApp.
  ///
  /// In en, this message translates to:
  /// **'Enter the tracking code shown by the terminal\'s payment app.'**
  String get enterTheTrackingCodeShownByTheTerminalsPaymentApp;

  /// No description provided for @entriesAndExitsKeepWorkingAndAreStoredOnTheDeviceCardPaymentIsAvailableTheOnlineGatewayIsNot.
  ///
  /// In en, this message translates to:
  /// **'Entries and exits keep working and are stored on the device. Card payment is available, the online gateway is not.'**
  String get entriesAndExitsKeepWorkingAndAreStoredOnTheDeviceCardPaymentIsAvailableTheOnlineGatewayIsNot;

  /// No description provided for @entryAndExitAreRecordedFreeOfCharge.
  ///
  /// In en, this message translates to:
  /// **'Entry and exit are recorded free of charge.'**
  String get entryAndExitAreRecordedFreeOfCharge;

  /// No description provided for @entryReceipt.
  ///
  /// In en, this message translates to:
  /// **'Entry receipt'**
  String get entryReceipt;

  /// No description provided for @entryRegistered.
  ///
  /// In en, this message translates to:
  /// **'Entry registered'**
  String get entryRegistered;

  /// No description provided for @entryTime.
  ///
  /// In en, this message translates to:
  /// **'Entry time'**
  String get entryTime;

  /// No description provided for @exitInvoice.
  ///
  /// In en, this message translates to:
  /// **'Exit invoice'**
  String get exitInvoice;

  /// No description provided for @exitReceipt.
  ///
  /// In en, this message translates to:
  /// **'Exit receipt'**
  String get exitReceipt;

  /// No description provided for @exitTime.
  ///
  /// In en, this message translates to:
  /// **'Exit time'**
  String get exitTime;

  /// No description provided for @expiringSoonCount.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon ({count})'**
  String expiringSoonCount(Object count);

  /// No description provided for @expiryReminderDaysDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'Expiry reminder ({days} days before)'**
  String expiryReminderDaysDaysBefore(Object days);

  /// No description provided for @firstHour.
  ///
  /// In en, this message translates to:
  /// **'First hour'**
  String get firstHour;

  /// No description provided for @firstMinutesMinutes.
  ///
  /// In en, this message translates to:
  /// **'First {minutes} minutes'**
  String firstMinutesMinutes(Object minutes);

  /// No description provided for @freeExit.
  ///
  /// In en, this message translates to:
  /// **'Free exit'**
  String get freeExit;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get good;

  /// No description provided for @hasAnActiveSubscription.
  ///
  /// In en, this message translates to:
  /// **'Has an active subscription'**
  String get hasAnActiveSubscription;

  /// No description provided for @haveAGoodTrip.
  ///
  /// In en, this message translates to:
  /// **'Have a good trip'**
  String get haveAGoodTrip;

  /// No description provided for @holdTheCustomersReceiptUpToTheCamera.
  ///
  /// In en, this message translates to:
  /// **'Hold the customer\'s receipt up to the camera'**
  String get holdTheCustomersReceiptUpToTheCamera;

  /// No description provided for @holidaySurcharge.
  ///
  /// In en, this message translates to:
  /// **'Holiday surcharge'**
  String get holidaySurcharge;

  /// No description provided for @holidayTariffPercent.
  ///
  /// In en, this message translates to:
  /// **'Holiday tariff (+{percent}%)'**
  String holidayTariffPercent(Object percent);

  /// No description provided for @hourly.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get hourly;

  /// No description provided for @hoursHMinutesM.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} m'**
  String hoursHMinutesM(Object hours, Object minutes);

  /// No description provided for @includesANumber.
  ///
  /// In en, this message translates to:
  /// **'Includes a number'**
  String get includesANumber;

  /// No description provided for @includesASpecialCharacter.
  ///
  /// In en, this message translates to:
  /// **'Includes a special character'**
  String get includesASpecialCharacter;

  /// No description provided for @includesUpperAndLowerCase.
  ///
  /// In en, this message translates to:
  /// **'Includes upper and lower case'**
  String get includesUpperAndLowerCase;

  /// No description provided for @insideTheParking.
  ///
  /// In en, this message translates to:
  /// **'Inside the parking'**
  String get insideTheParking;

  /// No description provided for @isOnTheBlacklist.
  ///
  /// In en, this message translates to:
  /// **'Is on the blacklist'**
  String get isOnTheBlacklist;

  /// No description provided for @lastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync'**
  String get lastSync;

  /// No description provided for @logInToStartYourShift.
  ///
  /// In en, this message translates to:
  /// **'Log in to start your shift'**
  String get logInToStartYourShift;

  /// No description provided for @management.
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get management;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @moreThan24Hours.
  ///
  /// In en, this message translates to:
  /// **'More than 24 hours'**
  String get moreThan24Hours;

  /// No description provided for @networkConnected.
  ///
  /// In en, this message translates to:
  /// **'Network connected'**
  String get networkConnected;

  /// No description provided for @nextEntry.
  ///
  /// In en, this message translates to:
  /// **'Next entry'**
  String get nextEntry;

  /// No description provided for @noCardReaderIsAvailableOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'No card reader is available on this device'**
  String get noCardReaderIsAvailableOnThisDevice;

  /// No description provided for @noChargeWillBeTaken.
  ///
  /// In en, this message translates to:
  /// **'No charge will be taken'**
  String get noChargeWillBeTaken;

  /// No description provided for @nonIranianPlate.
  ///
  /// In en, this message translates to:
  /// **'Non-Iranian plate'**
  String get nonIranianPlate;

  /// No description provided for @noOpenEntryWasFoundForThisPlate.
  ///
  /// In en, this message translates to:
  /// **'No open entry was found for this plate'**
  String get noOpenEntryWasFoundForThisPlate;

  /// No description provided for @normalDayRate.
  ///
  /// In en, this message translates to:
  /// **'Normal day rate'**
  String get normalDayRate;

  /// No description provided for @noVehicleIsInsideTheParking.
  ///
  /// In en, this message translates to:
  /// **'No vehicle is inside the parking'**
  String get noVehicleIsInsideTheParking;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @offlineSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Offline subscriptions'**
  String get offlineSubscriptions;

  /// No description provided for @onlinePaymentGateway.
  ///
  /// In en, this message translates to:
  /// **'Online payment gateway'**
  String get onlinePaymentGateway;

  /// No description provided for @openCamera.
  ///
  /// In en, this message translates to:
  /// **'Open camera'**
  String get openCamera;

  /// No description provided for @operatorDiscount.
  ///
  /// In en, this message translates to:
  /// **'Operator discount'**
  String get operatorDiscount;

  /// No description provided for @parkingNamePrintedOnTheReceipt.
  ///
  /// In en, this message translates to:
  /// **'Parking name (printed on the receipt)'**
  String get parkingNamePrintedOnTheReceipt;

  /// No description provided for @passwordStrength.
  ///
  /// In en, this message translates to:
  /// **'Password strength'**
  String get passwordStrength;

  /// No description provided for @payAmount.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String payAmount(Object amount);

  /// No description provided for @perHour.
  ///
  /// In en, this message translates to:
  /// **'Per hour'**
  String get perHour;

  /// No description provided for @phoneNumberForTheSmsReceipt.
  ///
  /// In en, this message translates to:
  /// **'Phone number for the SMS receipt'**
  String get phoneNumberForTheSmsReceipt;

  /// No description provided for @plateAndPrintReceipt.
  ///
  /// In en, this message translates to:
  /// **'Plate and print receipt'**
  String get plateAndPrintReceipt;

  /// No description provided for @pointTheCameraAtAReceiptQrCode.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a receipt QR code'**
  String get pointTheCameraAtAReceiptQrCode;

  /// No description provided for @pointTheCameraAtThePlate.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the plate'**
  String get pointTheCameraAtThePlate;

  /// No description provided for @printingFailed.
  ///
  /// In en, this message translates to:
  /// **'Printing failed'**
  String get printingFailed;

  /// No description provided for @printOnThePosDevice.
  ///
  /// In en, this message translates to:
  /// **'Print on the POS device'**
  String get printOnThePosDevice;

  /// No description provided for @printReceipt.
  ///
  /// In en, this message translates to:
  /// **'Print receipt'**
  String get printReceipt;

  /// No description provided for @printTheEntryReceiptAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Print the entry receipt automatically'**
  String get printTheEntryReceiptAutomatically;

  /// No description provided for @readPlateWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Read plate with camera'**
  String get readPlateWithCamera;

  /// No description provided for @receiptFooterText.
  ///
  /// In en, this message translates to:
  /// **'Receipt footer text'**
  String get receiptFooterText;

  /// No description provided for @receiptLostSearchManually.
  ///
  /// In en, this message translates to:
  /// **'Receipt lost — search manually'**
  String get receiptLostSearchManually;

  /// No description provided for @receiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt number'**
  String get receiptNumber;

  /// No description provided for @receiptPrintedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Receipt printed successfully'**
  String get receiptPrintedSuccessfully;

  /// No description provided for @recentMovements.
  ///
  /// In en, this message translates to:
  /// **'Recent movements'**
  String get recentMovements;

  /// No description provided for @recordedInTheShiftCashReport.
  ///
  /// In en, this message translates to:
  /// **'Recorded in the shift cash report'**
  String get recordedInTheShiftCashReport;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @registerEntry.
  ///
  /// In en, this message translates to:
  /// **'Register entry'**
  String get registerEntry;

  /// No description provided for @registerEntryAndPrintReceipt.
  ///
  /// In en, this message translates to:
  /// **'Register entry and print receipt'**
  String get registerEntryAndPrintReceipt;

  /// No description provided for @registerExit.
  ///
  /// In en, this message translates to:
  /// **'Register exit'**
  String get registerExit;

  /// No description provided for @registerExitAndPrint.
  ///
  /// In en, this message translates to:
  /// **'Register exit and print'**
  String get registerExitAndPrint;

  /// No description provided for @repeatTheNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat the new password'**
  String get repeatTheNewPassword;

  /// No description provided for @reportsAndAccounts.
  ///
  /// In en, this message translates to:
  /// **'Reports and accounts'**
  String get reportsAndAccounts;

  /// No description provided for @reservationsCount.
  ///
  /// In en, this message translates to:
  /// **'Reservations ({count})'**
  String reservationsCount(Object count);

  /// No description provided for @retakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get retakePhoto;

  /// No description provided for @saveSubscriptionTariff.
  ///
  /// In en, this message translates to:
  /// **'Save subscription tariff'**
  String get saveSubscriptionTariff;

  /// No description provided for @scanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt'**
  String get scanReceipt;

  /// No description provided for @scanReceiptOrPlate.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt or plate'**
  String get scanReceiptOrPlate;

  /// No description provided for @scanThisCodeToRegisterTheExit.
  ///
  /// In en, this message translates to:
  /// **'Scan this code to register the exit'**
  String get scanThisCodeToRegisterTheExit;

  /// No description provided for @searchPlate.
  ///
  /// In en, this message translates to:
  /// **'Search plate'**
  String get searchPlate;

  /// No description provided for @searchVehicle.
  ///
  /// In en, this message translates to:
  /// **'Search vehicle'**
  String get searchVehicle;

  /// No description provided for @sendPaymentLink.
  ///
  /// In en, this message translates to:
  /// **'Send payment link'**
  String get sendPaymentLink;

  /// No description provided for @sendQueue.
  ///
  /// In en, this message translates to:
  /// **'Send queue'**
  String get sendQueue;

  /// No description provided for @sendReminder.
  ///
  /// In en, this message translates to:
  /// **'Send reminder'**
  String get sendReminder;

  /// No description provided for @settleAndCloseTheShift.
  ///
  /// In en, this message translates to:
  /// **'Settle and close the shift'**
  String get settleAndCloseTheShift;

  /// No description provided for @shareImage.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get shareImage;

  /// No description provided for @shiftSummary.
  ///
  /// In en, this message translates to:
  /// **'Shift summary'**
  String get shiftSummary;

  /// No description provided for @showAQrCodeOrSendAnSmsLink.
  ///
  /// In en, this message translates to:
  /// **'Show a QR code or send an SMS link'**
  String get showAQrCodeOrSendAnSmsLink;

  /// No description provided for @showList.
  ///
  /// In en, this message translates to:
  /// **'Show list'**
  String get showList;

  /// No description provided for @smsToCustomer.
  ///
  /// In en, this message translates to:
  /// **'SMS to customer'**
  String get smsToCustomer;

  /// No description provided for @spotSpotIsReservedForThisPlate.
  ///
  /// In en, this message translates to:
  /// **'Spot {spot} is reserved for this plate.'**
  String spotSpotIsReservedForThisPlate(Object spot);

  /// No description provided for @startShift.
  ///
  /// In en, this message translates to:
  /// **'Start shift'**
  String get startShift;

  /// No description provided for @stayDuration.
  ///
  /// In en, this message translates to:
  /// **'Stay duration'**
  String get stayDuration;

  /// No description provided for @strong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get strong;

  /// No description provided for @subscribers.
  ///
  /// In en, this message translates to:
  /// **'Subscribers'**
  String get subscribers;

  /// No description provided for @subscriptionExit.
  ///
  /// In en, this message translates to:
  /// **'Subscription exit'**
  String get subscriptionExit;

  /// No description provided for @swipeOrTapTheCard.
  ///
  /// In en, this message translates to:
  /// **'Swipe or tap the card'**
  String get swipeOrTapTheCard;

  /// No description provided for @tariffStoredOnTheDevice.
  ///
  /// In en, this message translates to:
  /// **'Tariff stored on the device'**
  String get tariffStoredOnTheDevice;

  /// No description provided for @temporaryPassword.
  ///
  /// In en, this message translates to:
  /// **'Temporary password'**
  String get temporaryPassword;

  /// No description provided for @theAmountWasSentToTheDevicesCardReaderDoNotCloseThisScreenUntilTheTransactionFinishes.
  ///
  /// In en, this message translates to:
  /// **'The amount was sent to the device\'s card reader. Do not close this screen until the transaction finishes.'**
  String get theAmountWasSentToTheDevicesCardReaderDoNotCloseThisScreenUntilTheTransactionFinishes;

  /// No description provided for @theCurrentPasswordIsWrong.
  ///
  /// In en, this message translates to:
  /// **'The current password is wrong'**
  String get theCurrentPasswordIsWrong;

  /// No description provided for @theCustomerShouldScanThisCodeWithTheirPhone.
  ///
  /// In en, this message translates to:
  /// **'The customer should scan this code with their phone'**
  String get theCustomerShouldScanThisCodeWithTheirPhone;

  /// No description provided for @theFirstMinutesMinutesAreFree.
  ///
  /// In en, this message translates to:
  /// **'The first {minutes} minutes are free.'**
  String theFirstMinutesMinutesAreFree(Object minutes);

  /// No description provided for @theNightRateAppliesBetweenFromAndTo.
  ///
  /// In en, this message translates to:
  /// **'The night rate applies between {from} and {to}.'**
  String theNightRateAppliesBetweenFromAndTo(Object from, Object to);

  /// No description provided for @thePasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match'**
  String get thePasswordsDoNotMatch;

  /// No description provided for @theSubscriptionExpiresInDaysDays.
  ///
  /// In en, this message translates to:
  /// **'The subscription expires in {days} days.'**
  String theSubscriptionExpiresInDaysDays(Object days);

  /// No description provided for @theTemporaryPasswordMustBeChangedAfterTheFirstSignIn.
  ///
  /// In en, this message translates to:
  /// **'The temporary password must be changed after the first sign-in.'**
  String get theTemporaryPasswordMustBeChangedAfterTheFirstSignIn;

  /// No description provided for @thisPlateHasAnActiveSubscriptionOnlyAnExitReceiptIsIssued.
  ///
  /// In en, this message translates to:
  /// **'This plate has an active subscription. Only an exit receipt is issued.'**
  String get thisPlateHasAnActiveSubscriptionOnlyAnExitReceiptIsIssued;

  /// No description provided for @thisVehicleHasAReservation.
  ///
  /// In en, this message translates to:
  /// **'This vehicle has a reservation'**
  String get thisVehicleHasAReservation;

  /// No description provided for @thisVehicleIsAlreadyInsideTheParking.
  ///
  /// In en, this message translates to:
  /// **'This vehicle is already inside the parking'**
  String get thisVehicleIsAlreadyInsideTheParking;

  /// No description provided for @transactionAmount.
  ///
  /// In en, this message translates to:
  /// **'Transaction amount'**
  String get transactionAmount;

  /// No description provided for @tryToSend.
  ///
  /// In en, this message translates to:
  /// **'Try to send'**
  String get tryToSend;

  /// No description provided for @useThisPlate.
  ///
  /// In en, this message translates to:
  /// **'Use this plate'**
  String get useThisPlate;

  /// No description provided for @validOnlyDuringOfficeHours.
  ///
  /// In en, this message translates to:
  /// **'Valid only during office hours'**
  String get validOnlyDuringOfficeHours;

  /// No description provided for @vehiclesInsideTheParking.
  ///
  /// In en, this message translates to:
  /// **'Vehicles inside the parking'**
  String get vehiclesInsideTheParking;

  /// No description provided for @waitingForBankConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for bank confirmation…'**
  String get waitingForBankConfirmation;

  /// No description provided for @waitingForTheCard.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the card…'**
  String get waitingForTheCard;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @weak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get weak;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @accountClosed.
  ///
  /// In en, this message translates to:
  /// **'Account closed'**
  String get accountClosed;

  /// No description provided for @accounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accounts;

  /// No description provided for @accountStatement.
  ///
  /// In en, this message translates to:
  /// **'Account statement'**
  String get accountStatement;

  /// No description provided for @activeProfile.
  ///
  /// In en, this message translates to:
  /// **'Active profile'**
  String get activeProfile;

  /// No description provided for @atm.
  ///
  /// In en, this message translates to:
  /// **'ATM'**
  String get atm;

  /// No description provided for @billingStatement.
  ///
  /// In en, this message translates to:
  /// **'Billing statement'**
  String get billingStatement;

  /// No description provided for @blockIfLostOrStolen.
  ///
  /// In en, this message translates to:
  /// **'Block if lost or stolen'**
  String get blockIfLostOrStolen;

  /// No description provided for @byCount.
  ///
  /// In en, this message translates to:
  /// **'By count'**
  String get byCount;

  /// No description provided for @byDate.
  ///
  /// In en, this message translates to:
  /// **'By date'**
  String get byDate;

  /// No description provided for @cardDelivery.
  ///
  /// In en, this message translates to:
  /// **'Card delivery'**
  String get cardDelivery;

  /// No description provided for @cardInformationWasSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Card information was sent successfully'**
  String get cardInformationWasSentSuccessfully;

  /// No description provided for @cardNumberAndIban.
  ///
  /// In en, this message translates to:
  /// **'Card number and IBAN'**
  String get cardNumberAndIban;

  /// No description provided for @cardReceivedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Card received successfully'**
  String get cardReceivedSuccessfully;

  /// No description provided for @cards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get cards;

  /// No description provided for @cardTransactions.
  ///
  /// In en, this message translates to:
  /// **'Card transactions'**
  String get cardTransactions;

  /// No description provided for @cashback.
  ///
  /// In en, this message translates to:
  /// **'Cashback'**
  String get cashback;

  /// No description provided for @chargeReport.
  ///
  /// In en, this message translates to:
  /// **'Charge report'**
  String get chargeReport;

  /// No description provided for @closedStatus.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closedStatus;

  /// No description provided for @countInstallments.
  ///
  /// In en, this message translates to:
  /// **'{count} installments'**
  String countInstallments(Object count);

  /// No description provided for @creditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get creditCard;

  /// No description provided for @creditDebt.
  ///
  /// In en, this message translates to:
  /// **'Credit Debt'**
  String get creditDebt;

  /// No description provided for @creditPurchases.
  ///
  /// In en, this message translates to:
  /// **'Credit Purchases'**
  String get creditPurchases;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @deliveryFrom.
  ///
  /// In en, this message translates to:
  /// **'Delivery from {name}'**
  String deliveryFrom(Object name);

  /// No description provided for @deliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Delivery location'**
  String get deliveryLocation;

  /// No description provided for @developedByAvreenKnowledgeBasedCompany.
  ///
  /// In en, this message translates to:
  /// **'Developed by Avreen knowledge-based company'**
  String get developedByAvreenKnowledgeBasedCompany;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @documentNumber.
  ///
  /// In en, this message translates to:
  /// **'Document number'**
  String get documentNumber;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @dynamicPin.
  ///
  /// In en, this message translates to:
  /// **'Dynamic PIN'**
  String get dynamicPin;

  /// No description provided for @enterYourNationalCodeAndMobileNumberAOneTimePasswordWillBeSentBySms.
  ///
  /// In en, this message translates to:
  /// **'Enter your national code and mobile number. A one-time password will be sent by SMS.'**
  String get enterYourNationalCodeAndMobileNumberAOneTimePasswordWillBeSentBySms;

  /// No description provided for @errorStartingNfcMessage.
  ///
  /// In en, this message translates to:
  /// **'Error starting NFC: {message}'**
  String errorStartingNfcMessage(Object message);

  /// No description provided for @getANewPassword.
  ///
  /// In en, this message translates to:
  /// **'Get a new password'**
  String get getANewPassword;

  /// No description provided for @getPinViaSms.
  ///
  /// In en, this message translates to:
  /// **'Get PIN via SMS'**
  String get getPinViaSms;

  /// No description provided for @giftCard.
  ///
  /// In en, this message translates to:
  /// **'Gift card'**
  String get giftCard;

  /// No description provided for @giftCardRegisteredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Gift card registered successfully'**
  String get giftCardRegisteredSuccessfully;

  /// No description provided for @headquartersReversal.
  ///
  /// In en, this message translates to:
  /// **'Headquarters reversal'**
  String get headquartersReversal;

  /// No description provided for @holdTheBarcodeInFrontOfTheCardReaderCamera.
  ///
  /// In en, this message translates to:
  /// **'Hold the barcode in front of the card reader camera'**
  String get holdTheBarcodeInFrontOfTheCardReaderCamera;

  /// No description provided for @holdThePhoneBehindTheCardReader.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone behind the card reader'**
  String get holdThePhoneBehindTheCardReader;

  /// No description provided for @householdSize.
  ///
  /// In en, this message translates to:
  /// **'Household size'**
  String get householdSize;

  /// No description provided for @imamRezaAsKaramatPlan.
  ///
  /// In en, this message translates to:
  /// **'Imam Reza (AS) Karamat plan'**
  String get imamRezaAsKaramatPlan;

  /// No description provided for @installmentPurchase.
  ///
  /// In en, this message translates to:
  /// **'Installment purchase'**
  String get installmentPurchase;

  /// No description provided for @installmentPurchases.
  ///
  /// In en, this message translates to:
  /// **'Installment Purchases'**
  String get installmentPurchases;

  /// No description provided for @insufficientAmount.
  ///
  /// In en, this message translates to:
  /// **'Insufficient amount'**
  String get insufficientAmount;

  /// No description provided for @inUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get inUse;

  /// No description provided for @iReceivedIt.
  ///
  /// In en, this message translates to:
  /// **'I received it'**
  String get iReceivedIt;

  /// No description provided for @kalabarg.
  ///
  /// In en, this message translates to:
  /// **'Kalabarg'**
  String get kalabarg;

  /// No description provided for @kalabargBalanceInquiry.
  ///
  /// In en, this message translates to:
  /// **'Kalabarg balance inquiry'**
  String get kalabargBalanceInquiry;

  /// No description provided for @karamatPlan.
  ///
  /// In en, this message translates to:
  /// **'Karamat plan'**
  String get karamatPlan;

  /// No description provided for @karamatPlanTransactions.
  ///
  /// In en, this message translates to:
  /// **'Karamat plan transactions'**
  String get karamatPlanTransactions;

  /// No description provided for @kiosk.
  ///
  /// In en, this message translates to:
  /// **'Kiosk'**
  String get kiosk;

  /// No description provided for @last3Days.
  ///
  /// In en, this message translates to:
  /// **'Last 3 days'**
  String get last3Days;

  /// No description provided for @leasing.
  ///
  /// In en, this message translates to:
  /// **'Leasing'**
  String get leasing;

  /// No description provided for @limit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get limit;

  /// No description provided for @loanDebt.
  ///
  /// In en, this message translates to:
  /// **'Loan Debt'**
  String get loanDebt;

  /// No description provided for @loanId.
  ///
  /// In en, this message translates to:
  /// **'Loan ID'**
  String get loanId;

  /// No description provided for @loans.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get loans;

  /// No description provided for @logInToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Log in to your account'**
  String get logInToYourAccount;

  /// No description provided for @merchantSystem.
  ///
  /// In en, this message translates to:
  /// **'Merchant system'**
  String get merchantSystem;

  /// No description provided for @mobileApp.
  ///
  /// In en, this message translates to:
  /// **'Mobile app'**
  String get mobileApp;

  /// No description provided for @mobileBank.
  ///
  /// In en, this message translates to:
  /// **'Mobile bank'**
  String get mobileBank;

  /// No description provided for @mPos.
  ///
  /// In en, this message translates to:
  /// **'mPOS'**
  String get mPos;

  /// No description provided for @newQuantity.
  ///
  /// In en, this message translates to:
  /// **'New quantity'**
  String get newQuantity;

  /// No description provided for @nfcPaymentIsOnlyAvailableInTheInstalledAndroidApp.
  ///
  /// In en, this message translates to:
  /// **'NFC payment is only available in the installed Android app'**
  String get nfcPaymentIsOnlyAvailableInTheInstalledAndroidApp;

  /// No description provided for @noAccountsInThisProfile.
  ///
  /// In en, this message translates to:
  /// **'No accounts in this profile'**
  String get noAccountsInThisProfile;

  /// No description provided for @noActiveInstallmentHasBeenRegisteredForThisProfileYetItWillAppearHereOnceAnInstallmentPurchaseIsMade.
  ///
  /// In en, this message translates to:
  /// **'No active installment has been registered for this profile yet. It will appear here once an installment purchase is made.'**
  String get noActiveInstallmentHasBeenRegisteredForThisProfileYetItWillAppearHereOnceAnInstallmentPurchaseIsMade;

  /// No description provided for @noCardIssuedForThisProfile.
  ///
  /// In en, this message translates to:
  /// **'No card issued for this profile'**
  String get noCardIssuedForThisProfile;

  /// No description provided for @noKalabargIsRegisteredForYourNationalId.
  ///
  /// In en, this message translates to:
  /// **'No kalabarg is registered for your national ID.'**
  String get noKalabargIsRegisteredForYourNationalId;

  /// No description provided for @numberOfFamilyMembersGovernmentSubsidy.
  ///
  /// In en, this message translates to:
  /// **'Number of family members (government subsidy)'**
  String get numberOfFamilyMembersGovernmentSubsidy;

  /// No description provided for @numberOfHouseholdMembers.
  ///
  /// In en, this message translates to:
  /// **'Number of household members'**
  String get numberOfHouseholdMembers;

  /// No description provided for @numberOfTransactions.
  ///
  /// In en, this message translates to:
  /// **'Number of transactions'**
  String get numberOfTransactions;

  /// No description provided for @openStatus.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openStatus;

  /// No description provided for @organizationCode.
  ///
  /// In en, this message translates to:
  /// **'Organization code'**
  String get organizationCode;

  /// No description provided for @outOfTotal.
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String outOfTotal(Object total);

  /// No description provided for @paymentCapacity.
  ///
  /// In en, this message translates to:
  /// **'Payment capacity'**
  String get paymentCapacity;

  /// No description provided for @payWithDigitalCard.
  ///
  /// In en, this message translates to:
  /// **'Pay with digital card'**
  String get payWithDigitalCard;

  /// No description provided for @payWithNfc.
  ///
  /// In en, this message translates to:
  /// **'Pay with NFC'**
  String get payWithNfc;

  /// No description provided for @payWithQr.
  ///
  /// In en, this message translates to:
  /// **'Pay with QR'**
  String get payWithQr;

  /// No description provided for @pc.
  ///
  /// In en, this message translates to:
  /// **'PC'**
  String get pc;

  /// No description provided for @periodCode.
  ///
  /// In en, this message translates to:
  /// **'Period code'**
  String get periodCode;

  /// No description provided for @personnelCode.
  ///
  /// In en, this message translates to:
  /// **'Personnel code'**
  String get personnelCode;

  /// No description provided for @pleaseTurnOnYourPhonesNfcAndEnterAgain.
  ///
  /// In en, this message translates to:
  /// **'Please turn on your phone\'s NFC and enter again.'**
  String get pleaseTurnOnYourPhonesNfcAndEnterAgain;

  /// No description provided for @pleaseWaitAFewSecondsAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please wait a few seconds and try again'**
  String get pleaseWaitAFewSecondsAndTryAgain;

  /// No description provided for @posDevice.
  ///
  /// In en, this message translates to:
  /// **'POS device'**
  String get posDevice;

  /// No description provided for @preparingNfc.
  ///
  /// In en, this message translates to:
  /// **'Preparing NFC...'**
  String get preparingNfc;

  /// No description provided for @previousQuantity.
  ///
  /// In en, this message translates to:
  /// **'Previous quantity'**
  String get previousQuantity;

  /// No description provided for @profileCode.
  ///
  /// In en, this message translates to:
  /// **'Profile code'**
  String get profileCode;

  /// No description provided for @profileDetails.
  ///
  /// In en, this message translates to:
  /// **'Profile details'**
  String get profileDetails;

  /// No description provided for @purchaseReturn.
  ///
  /// In en, this message translates to:
  /// **'Purchase return'**
  String get purchaseReturn;

  /// No description provided for @purchasesAndCardOperationsReport.
  ///
  /// In en, this message translates to:
  /// **'Purchases and card operations report'**
  String get purchasesAndCardOperationsReport;

  /// No description provided for @remainingCreditDebt.
  ///
  /// In en, this message translates to:
  /// **'Remaining credit debt'**
  String get remainingCreditDebt;

  /// No description provided for @remainingLoanDebt.
  ///
  /// In en, this message translates to:
  /// **'Remaining loan debt'**
  String get remainingLoanDebt;

  /// No description provided for @requestADuplicateCard.
  ///
  /// In en, this message translates to:
  /// **'Request a duplicate card'**
  String get requestADuplicateCard;

  /// No description provided for @requestADuplicateIfLost.
  ///
  /// In en, this message translates to:
  /// **'Request a duplicate if lost'**
  String get requestADuplicateIfLost;

  /// No description provided for @requestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed'**
  String get requestFailed;

  /// No description provided for @retrieve.
  ///
  /// In en, this message translates to:
  /// **'Retrieve'**
  String get retrieve;

  /// No description provided for @secondsUntilThePasswordExpires.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds until the password expires'**
  String secondsUntilThePasswordExpires(Object seconds);

  /// No description provided for @sectionCode.
  ///
  /// In en, this message translates to:
  /// **'Section code'**
  String get sectionCode;

  /// No description provided for @selectProfile.
  ///
  /// In en, this message translates to:
  /// **'Select profile'**
  String get selectProfile;

  /// No description provided for @setTopBox.
  ///
  /// In en, this message translates to:
  /// **'Set-top box'**
  String get setTopBox;

  /// No description provided for @showDetails.
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get showDetails;

  /// No description provided for @showTheStorePaymentBarcode.
  ///
  /// In en, this message translates to:
  /// **'Show the store payment barcode'**
  String get showTheStorePaymentBarcode;

  /// No description provided for @splash.
  ///
  /// In en, this message translates to:
  /// **'Splash'**
  String get splash;

  /// No description provided for @statement.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get statement;

  /// No description provided for @systemReversal.
  ///
  /// In en, this message translates to:
  /// **'System reversal'**
  String get systemReversal;

  /// No description provided for @terminalType.
  ///
  /// In en, this message translates to:
  /// **'Terminal type'**
  String get terminalType;

  /// No description provided for @termsOfUseOfApp.
  ///
  /// In en, this message translates to:
  /// **'Terms of use of {app}'**
  String termsOfUseOfApp(Object app);

  /// No description provided for @theActivationCodeWasSentToTheNumberBelow.
  ///
  /// In en, this message translates to:
  /// **'The activation code was sent to the number below.'**
  String get theActivationCodeWasSentToTheNumberBelow;

  /// No description provided for @theCardIsIssuedAndWaitingForDelivery.
  ///
  /// In en, this message translates to:
  /// **'The card is issued and waiting for delivery'**
  String get theCardIsIssuedAndWaitingForDelivery;

  /// No description provided for @thereIsNoCurrentAccountStatementForThisProfile.
  ///
  /// In en, this message translates to:
  /// **'There is no current account statement for this profile'**
  String get thereIsNoCurrentAccountStatementForThisProfile;

  /// No description provided for @thisPasswordIsOnlyValidForThisCardUntilTheAnnouncedTime.
  ///
  /// In en, this message translates to:
  /// **'This password is only valid for this card until the announced time.'**
  String get thisPasswordIsOnlyValidForThisCardUntilTheAnnouncedTime;

  /// No description provided for @thisPhoneDoesNotSupportNfcPayment.
  ///
  /// In en, this message translates to:
  /// **'This phone does not support NFC payment.'**
  String get thisPhoneDoesNotSupportNfcPayment;

  /// No description provided for @tooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests'**
  String get tooManyRequests;

  /// No description provided for @totalInstallmentAmount.
  ///
  /// In en, this message translates to:
  /// **'Total installment amount'**
  String get totalInstallmentAmount;

  /// No description provided for @traceNumber.
  ///
  /// In en, this message translates to:
  /// **'Trace number'**
  String get traceNumber;

  /// No description provided for @turnover.
  ///
  /// In en, this message translates to:
  /// **'Turnover'**
  String get turnover;

  /// No description provided for @unpaidOverdue.
  ///
  /// In en, this message translates to:
  /// **'Unpaid, overdue'**
  String get unpaidOverdue;

  /// No description provided for @untilNowruzAtTodaysPrices.
  ///
  /// In en, this message translates to:
  /// **'Until Nowruz at today\'s prices'**
  String get untilNowruzAtTodaysPrices;

  /// No description provided for @usableFromDate.
  ///
  /// In en, this message translates to:
  /// **'Usable from {date}'**
  String usableFromDate(Object date);

  /// No description provided for @usableFromStartToEnd.
  ///
  /// In en, this message translates to:
  /// **'Usable from {start} to {end}'**
  String usableFromStartToEnd(Object start, Object end);

  /// No description provided for @usedQuantity.
  ///
  /// In en, this message translates to:
  /// **'Used quantity'**
  String get usedQuantity;

  /// No description provided for @viewBalanceAndNumberOfHouseholdMembers.
  ///
  /// In en, this message translates to:
  /// **'View balance and number of household members'**
  String get viewBalanceAndNumberOfHouseholdMembers;

  /// No description provided for @voucherCard.
  ///
  /// In en, this message translates to:
  /// **'Voucher card'**
  String get voucherCard;

  /// No description provided for @abRepeat.
  ///
  /// In en, this message translates to:
  /// **'AB repeat'**
  String get abRepeat;

  /// No description provided for @acceptedResidents.
  ///
  /// In en, this message translates to:
  /// **'Accepted residents'**
  String get acceptedResidents;

  /// No description provided for @accommodation.
  ///
  /// In en, this message translates to:
  /// **'Accommodation'**
  String get accommodation;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @accountOwnerName.
  ///
  /// In en, this message translates to:
  /// **'Account Owner Name'**
  String get accountOwnerName;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @actualSize.
  ///
  /// In en, this message translates to:
  /// **'Actual size'**
  String get actualSize;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addHighlight.
  ///
  /// In en, this message translates to:
  /// **'Add highlight'**
  String get addHighlight;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add {item}'**
  String addItem(Object item);

  /// No description provided for @addNearbyPlace.
  ///
  /// In en, this message translates to:
  /// **'Add nearby place'**
  String get addNearbyPlace;

  /// No description provided for @addPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get addPhotos;

  /// No description provided for @addPoint.
  ///
  /// In en, this message translates to:
  /// **'Add point'**
  String get addPoint;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addTimestampNote.
  ///
  /// In en, this message translates to:
  /// **'Add note at current time'**
  String get addTimestampNote;

  /// No description provided for @administration.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get administration;

  /// No description provided for @adminMessage.
  ///
  /// In en, this message translates to:
  /// **'Admin message'**
  String get adminMessage;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @advancedLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Tactics, specialty shots, matches'**
  String get advancedLevelDescription;

  /// No description provided for @agreement.
  ///
  /// In en, this message translates to:
  /// **'Agreement'**
  String get agreement;

  /// No description provided for @airConditioning.
  ///
  /// In en, this message translates to:
  /// **'Air conditioning'**
  String get airConditioning;

  /// No description provided for @airportShuttle.
  ///
  /// In en, this message translates to:
  /// **'Airport shuttle'**
  String get airportShuttle;

  /// No description provided for @alignCenter.
  ///
  /// In en, this message translates to:
  /// **'Align Center'**
  String get alignCenter;

  /// No description provided for @alignLeft.
  ///
  /// In en, this message translates to:
  /// **'Align Left'**
  String get alignLeft;

  /// No description provided for @alignRight.
  ///
  /// In en, this message translates to:
  /// **'Align Right'**
  String get alignRight;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @allowLocationToSeeDistances.
  ///
  /// In en, this message translates to:
  /// **'Allow location to see distances'**
  String get allowLocationToSeeDistances;

  /// No description provided for @allPlayersWillBeNotified.
  ///
  /// In en, this message translates to:
  /// **'All players will be notified'**
  String get allPlayersWillBeNotified;

  /// No description provided for @allTabs.
  ///
  /// In en, this message translates to:
  /// **'All tabs'**
  String get allTabs;

  /// No description provided for @altText.
  ///
  /// In en, this message translates to:
  /// **'Alt text'**
  String get altText;

  /// No description provided for @amenities.
  ///
  /// In en, this message translates to:
  /// **'Amenities'**
  String get amenities;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @amountInGram.
  ///
  /// In en, this message translates to:
  /// **'Amount in gram'**
  String get amountInGram;

  /// No description provided for @aNewVersionIsAvailableReloadToGetIt.
  ///
  /// In en, this message translates to:
  /// **'A new version is available. Reload to get it.'**
  String get aNewVersionIsAvailableReloadToGetIt;

  /// No description provided for @annotations.
  ///
  /// In en, this message translates to:
  /// **'Annotations'**
  String get annotations;

  /// No description provided for @answer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answer;

  /// No description provided for @apartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get apartment;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @applyRedactions.
  ///
  /// In en, this message translates to:
  /// **'Apply redactions'**
  String get applyRedactions;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @appStorage.
  ///
  /// In en, this message translates to:
  /// **'App storage (hidden)'**
  String get appStorage;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @archives.
  ///
  /// In en, this message translates to:
  /// **'Archives'**
  String get archives;

  /// No description provided for @area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get area;

  /// No description provided for @areaHighlight.
  ///
  /// In en, this message translates to:
  /// **'Area highlight'**
  String get areaHighlight;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @areYouSureYouWantToDelete.
  ///
  /// In en, this message translates to:
  /// **'Are You Sure You Want To Delete'**
  String get areYouSureYouWantToDelete;

  /// No description provided for @areYouSureYouWantToDeleteAllStoredDataThisActionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all stored data? This action cannot be undone.'**
  String get areYouSureYouWantToDeleteAllStoredDataThisActionCannotBeUndone;

  /// No description provided for @areYouSureYouWantToDeleteThisEntryThisActionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this entry? This action cannot be undone.'**
  String get areYouSureYouWantToDeleteThisEntryThisActionCannotBeUndone;

  /// No description provided for @areYouSureYouWantToDeleteThisItem.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this {item}?'**
  String areYouSureYouWantToDeleteThisItem(Object item);

  /// No description provided for @areYouSureYouWantToLogOut.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get areYouSureYouWantToLogOut;

  /// No description provided for @arIsNotSupportedOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'AR is not supported on this device'**
  String get arIsNotSupportedOnThisDevice;

  /// No description provided for @armenia.
  ///
  /// In en, this message translates to:
  /// **'Armenia'**
  String get armenia;

  /// No description provided for @armenian.
  ///
  /// In en, this message translates to:
  /// **'Armenian'**
  String get armenian;

  /// No description provided for @arrivals.
  ///
  /// In en, this message translates to:
  /// **'Arrivals'**
  String get arrivals;

  /// No description provided for @arrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get arrow;

  /// No description provided for @ascending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get ascending;

  /// No description provided for @aSixDigitCodeWasTextedTo.
  ///
  /// In en, this message translates to:
  /// **'A six-digit code was texted to {number}.'**
  String aSixDigitCodeWasTextedTo(String number);

  /// No description provided for @aspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio'**
  String get aspectRatio;

  /// No description provided for @atLeast.
  ///
  /// In en, this message translates to:
  /// **'At least'**
  String get atLeast;

  /// No description provided for @atMost.
  ///
  /// In en, this message translates to:
  /// **'At most'**
  String get atMost;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// No description provided for @audioTrack.
  ///
  /// In en, this message translates to:
  /// **'Audio track'**
  String get audioTrack;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @auto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// No description provided for @autoElectrics.
  ///
  /// In en, this message translates to:
  /// **'Auto electrics'**
  String get autoElectrics;

  /// No description provided for @awaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Awaiting approval'**
  String get awaitingApproval;

  /// No description provided for @azerbaijan.
  ///
  /// In en, this message translates to:
  /// **'Azerbaijan'**
  String get azerbaijan;

  /// No description provided for @azerbaijani.
  ///
  /// In en, this message translates to:
  /// **'Azerbaijani'**
  String get azerbaijani;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @badgeChampionDescription.
  ///
  /// In en, this message translates to:
  /// **'Won a tournament'**
  String get badgeChampionDescription;

  /// No description provided for @badgeFiftyMatches.
  ///
  /// In en, this message translates to:
  /// **'50 matches'**
  String get badgeFiftyMatches;

  /// No description provided for @badgeFiftyMatchesDescription.
  ///
  /// In en, this message translates to:
  /// **'Played 50 recorded matches'**
  String get badgeFiftyMatchesDescription;

  /// No description provided for @badgeFirstMatch.
  ///
  /// In en, this message translates to:
  /// **'First match'**
  String get badgeFirstMatch;

  /// No description provided for @badgeFirstMatchDescription.
  ///
  /// In en, this message translates to:
  /// **'Played a first recorded match'**
  String get badgeFirstMatchDescription;

  /// No description provided for @badgeFirstWin.
  ///
  /// In en, this message translates to:
  /// **'First win'**
  String get badgeFirstWin;

  /// No description provided for @badgeFirstWinDescription.
  ///
  /// In en, this message translates to:
  /// **'Won a first match'**
  String get badgeFirstWinDescription;

  /// No description provided for @badgeOrganizerDescription.
  ///
  /// In en, this message translates to:
  /// **'Organized a tournament'**
  String get badgeOrganizerDescription;

  /// No description provided for @badgePodium.
  ///
  /// In en, this message translates to:
  /// **'Podium'**
  String get badgePodium;

  /// No description provided for @badgePodiumDescription.
  ///
  /// In en, this message translates to:
  /// **'Finished in the top three of a tournament'**
  String get badgePodiumDescription;

  /// No description provided for @badgeRecruiter.
  ///
  /// In en, this message translates to:
  /// **'Recruiter'**
  String get badgeRecruiter;

  /// No description provided for @badgeRecruiterDescription.
  ///
  /// In en, this message translates to:
  /// **'Invited three friends who joined'**
  String get badgeRecruiterDescription;

  /// No description provided for @badgeRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get badgeRegular;

  /// No description provided for @badgeRegularDescription.
  ///
  /// In en, this message translates to:
  /// **'Played four weeks in a row'**
  String get badgeRegularDescription;

  /// No description provided for @badgeTenMatches.
  ///
  /// In en, this message translates to:
  /// **'10 matches'**
  String get badgeTenMatches;

  /// No description provided for @badgeTenMatchesDescription.
  ///
  /// In en, this message translates to:
  /// **'Played 10 recorded matches'**
  String get badgeTenMatchesDescription;

  /// No description provided for @badgeWinStreak5.
  ///
  /// In en, this message translates to:
  /// **'5 wins in a row'**
  String get badgeWinStreak5;

  /// No description provided for @badgeWinStreak5Description.
  ///
  /// In en, this message translates to:
  /// **'Won five matches in a row'**
  String get badgeWinStreak5Description;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @balcony.
  ///
  /// In en, this message translates to:
  /// **'Balcony'**
  String get balcony;

  /// No description provided for @barcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get barcode;

  /// No description provided for @bassBoost.
  ///
  /// In en, this message translates to:
  /// **'Bass boost'**
  String get bassBoost;

  /// No description provided for @bathroom.
  ///
  /// In en, this message translates to:
  /// **'Bathroom'**
  String get bathroom;

  /// No description provided for @beachfront.
  ///
  /// In en, this message translates to:
  /// **'Beachfront'**
  String get beachfront;

  /// No description provided for @bed.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get bed;

  /// No description provided for @bedAmenities.
  ///
  /// In en, this message translates to:
  /// **'Bed amenities'**
  String get bedAmenities;

  /// No description provided for @bedLevel.
  ///
  /// In en, this message translates to:
  /// **'Bed level'**
  String get bedLevel;

  /// No description provided for @bedroom.
  ///
  /// In en, this message translates to:
  /// **'Bedroom'**
  String get bedroom;

  /// No description provided for @beginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get beginner;

  /// No description provided for @beginnerLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Short rallies, basic shots'**
  String get beginnerLevelDescription;

  /// No description provided for @bicycleRepair.
  ///
  /// In en, this message translates to:
  /// **'Bicycle repair'**
  String get bicycleRepair;

  /// No description provided for @bikeParking.
  ///
  /// In en, this message translates to:
  /// **'Bike parking'**
  String get bikeParking;

  /// No description provided for @bill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get bill;

  /// No description provided for @billiards.
  ///
  /// In en, this message translates to:
  /// **'Billiards'**
  String get billiards;

  /// No description provided for @billPayment.
  ///
  /// In en, this message translates to:
  /// **'Bill payment'**
  String get billPayment;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @bitrate.
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get bitrate;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @bluetoothIsNotSupportedOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is not supported on this device'**
  String get bluetoothIsNotSupportedOnThisDevice;

  /// No description provided for @bluetoothIsOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get bluetoothIsOff;

  /// No description provided for @bluetoothPermissionWasDenied.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth permission was denied'**
  String get bluetoothPermissionWasDenied;

  /// No description provided for @bodyAndPaint.
  ///
  /// In en, this message translates to:
  /// **'Body and paint'**
  String get bodyAndPaint;

  /// No description provided for @bold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get bold;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get book;

  /// No description provided for @booking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get booking;

  /// No description provided for @bookmarkPage.
  ///
  /// In en, this message translates to:
  /// **'Bookmark this page'**
  String get bookmarkPage;

  /// No description provided for @bookmarkPosition.
  ///
  /// In en, this message translates to:
  /// **'Bookmark this position'**
  String get bookmarkPosition;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @border.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get border;

  /// No description provided for @boutiqueHotel.
  ///
  /// In en, this message translates to:
  /// **'Boutique hotel'**
  String get boutiqueHotel;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get branch;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @brick.
  ///
  /// In en, this message translates to:
  /// **'Brick'**
  String get brick;

  /// No description provided for @brightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get brightness;

  /// No description provided for @broker.
  ///
  /// In en, this message translates to:
  /// **'Broker'**
  String get broker;

  /// No description provided for @bufferHealth.
  ///
  /// In en, this message translates to:
  /// **'Buffer health'**
  String get bufferHealth;

  /// No description provided for @buildingManagement.
  ///
  /// In en, this message translates to:
  /// **'Building management'**
  String get buildingManagement;

  /// No description provided for @bulletedList.
  ///
  /// In en, this message translates to:
  /// **'Bulleted List'**
  String get bulletedList;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @buyGold.
  ///
  /// In en, this message translates to:
  /// **'Buy gold'**
  String get buyGold;

  /// No description provided for @bySigningInYouAcceptTheAppTerms.
  ///
  /// In en, this message translates to:
  /// **'By signing in you accept the {app} terms'**
  String bySigningInYouAcceptTheAppTerms(Object app);

  /// No description provided for @bySigningInYouAcceptTheTermsAndPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'By signing in, you accept the terms and privacy policy.'**
  String get bySigningInYouAcceptTheTermsAndPrivacyPolicy;

  /// No description provided for @cables.
  ///
  /// In en, this message translates to:
  /// **'Cables'**
  String get cables;

  /// No description provided for @cafe.
  ///
  /// In en, this message translates to:
  /// **'Café'**
  String get cafe;

  /// No description provided for @calibrateYourCompassByMovingYourPhoneInAFigureEight.
  ///
  /// In en, this message translates to:
  /// **'Calibrate your compass by moving your phone in a figure eight'**
  String get calibrateYourCompassByMovingYourPhoneInAFigureEight;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission denied'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraPermissionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is required'**
  String get cameraPermissionIsRequired;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancellationFee.
  ///
  /// In en, this message translates to:
  /// **'Cancellation fee'**
  String get cancellationFee;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @cancelReservation.
  ///
  /// In en, this message translates to:
  /// **'Cancel reservation'**
  String get cancelReservation;

  /// No description provided for @cancelTheGame.
  ///
  /// In en, this message translates to:
  /// **'Cancel the game'**
  String get cancelTheGame;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// No description provided for @cardHolder.
  ///
  /// In en, this message translates to:
  /// **'Card holder'**
  String get cardHolder;

  /// No description provided for @cardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get cardNumber;

  /// No description provided for @cardReaderNotFoundNearby.
  ///
  /// In en, this message translates to:
  /// **'Card reader not found nearby'**
  String get cardReaderNotFoundNearby;

  /// No description provided for @cardTotal.
  ///
  /// In en, this message translates to:
  /// **'Card total'**
  String get cardTotal;

  /// No description provided for @carpentry.
  ///
  /// In en, this message translates to:
  /// **'Carpentry'**
  String get carpentry;

  /// No description provided for @carRepair.
  ///
  /// In en, this message translates to:
  /// **'Car repair'**
  String get carRepair;

  /// No description provided for @carWash.
  ///
  /// In en, this message translates to:
  /// **'Car wash'**
  String get carWash;

  /// No description provided for @cashDifference.
  ///
  /// In en, this message translates to:
  /// **'Cash difference'**
  String get cashDifference;

  /// No description provided for @cashTotal.
  ///
  /// In en, this message translates to:
  /// **'Cash total'**
  String get cashTotal;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @cement.
  ///
  /// In en, this message translates to:
  /// **'Cement'**
  String get cement;

  /// No description provided for @champion.
  ///
  /// In en, this message translates to:
  /// **'Champion'**
  String get champion;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @changeItem.
  ///
  /// In en, this message translates to:
  /// **'Change {item}'**
  String changeItem(Object item);

  /// No description provided for @changesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get changesSaved;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @characters.
  ///
  /// In en, this message translates to:
  /// **'characters'**
  String get characters;

  /// No description provided for @charge.
  ///
  /// In en, this message translates to:
  /// **'Charge'**
  String get charge;

  /// No description provided for @chargePin.
  ///
  /// In en, this message translates to:
  /// **'Charge pin'**
  String get chargePin;

  /// No description provided for @chargeWallet.
  ///
  /// In en, this message translates to:
  /// **'Charge Wallet'**
  String get chargeWallet;

  /// No description provided for @checkedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked In'**
  String get checkedIn;

  /// No description provided for @checkedOut.
  ///
  /// In en, this message translates to:
  /// **'Checked Out'**
  String get checkedOut;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check In'**
  String get checkIn;

  /// No description provided for @checkInDate.
  ///
  /// In en, this message translates to:
  /// **'Check-in Date'**
  String get checkInDate;

  /// No description provided for @checkInTime.
  ///
  /// In en, this message translates to:
  /// **'Check-in Time'**
  String get checkInTime;

  /// No description provided for @checklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get checklist;

  /// No description provided for @checkOut.
  ///
  /// In en, this message translates to:
  /// **'Check Out'**
  String get checkOut;

  /// No description provided for @checkOutDate.
  ///
  /// In en, this message translates to:
  /// **'Check-out Date'**
  String get checkOutDate;

  /// No description provided for @checkOutTime.
  ///
  /// In en, this message translates to:
  /// **'Check-out Time'**
  String get checkOutTime;

  /// No description provided for @cities.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get cities;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @cleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get cleaning;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @clearAnnotations.
  ///
  /// In en, this message translates to:
  /// **'Clear all annotations'**
  String get clearAnnotations;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get clearCache;

  /// No description provided for @clearDrawings.
  ///
  /// In en, this message translates to:
  /// **'Clear drawings'**
  String get clearDrawings;

  /// No description provided for @clearDrawingsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove every drawing?'**
  String get clearDrawingsConfirm;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @clearFinished.
  ///
  /// In en, this message translates to:
  /// **'Clear finished'**
  String get clearFinished;

  /// No description provided for @clearFormatting.
  ///
  /// In en, this message translates to:
  /// **'Clear Formatting'**
  String get clearFormatting;

  /// No description provided for @clockIn.
  ///
  /// In en, this message translates to:
  /// **'Clock In'**
  String get clockIn;

  /// No description provided for @clockOut.
  ///
  /// In en, this message translates to:
  /// **'Clock Out'**
  String get clockOut;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @closeAll.
  ///
  /// In en, this message translates to:
  /// **'Close all'**
  String get closeAll;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @closeDay.
  ///
  /// In en, this message translates to:
  /// **'Close Day'**
  String get closeDay;

  /// No description provided for @closedNow.
  ///
  /// In en, this message translates to:
  /// **'Closed Now'**
  String get closedNow;

  /// No description provided for @closeOthers.
  ///
  /// In en, this message translates to:
  /// **'Close others'**
  String get closeOthers;

  /// No description provided for @closesAt.
  ///
  /// In en, this message translates to:
  /// **'Closes At'**
  String get closesAt;

  /// No description provided for @closeTabsToTheRight.
  ///
  /// In en, this message translates to:
  /// **'Close tabs to the right'**
  String get closeTabsToTheRight;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @codeBlock.
  ///
  /// In en, this message translates to:
  /// **'Code Block'**
  String get codeBlock;

  /// No description provided for @codec.
  ///
  /// In en, this message translates to:
  /// **'Codec'**
  String get codec;

  /// No description provided for @codeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Code Language'**
  String get codeLanguage;

  /// No description provided for @collapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get collapse;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @columns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get columns;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @compassResetToNorth.
  ///
  /// In en, this message translates to:
  /// **'Compass, reset to north'**
  String get compassResetToNorth;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @completeThePaymentInTheBrowserThenComeBackHere.
  ///
  /// In en, this message translates to:
  /// **'Complete the payment in the browser, then come back here.'**
  String get completeThePaymentInTheBrowserThenComeBackHere;

  /// No description provided for @concreteBlock.
  ///
  /// In en, this message translates to:
  /// **'Concrete block'**
  String get concreteBlock;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Confirm and continue'**
  String get confirmAndContinue;

  /// No description provided for @confirmAndSignIn.
  ///
  /// In en, this message translates to:
  /// **'Confirm and sign in'**
  String get confirmAndSignIn;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get connecting;

  /// No description provided for @connectionsPerDownload.
  ///
  /// In en, this message translates to:
  /// **'Connections per download'**
  String get connectionsPerDownload;

  /// No description provided for @connectionToNetworkWasNotPossible.
  ///
  /// In en, this message translates to:
  /// **'Connection to Network was Not possible'**
  String get connectionToNetworkWasNotPossible;

  /// No description provided for @construction.
  ///
  /// In en, this message translates to:
  /// **'Construction'**
  String get construction;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformation;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @contents.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get contents;

  /// No description provided for @continue_.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_;

  /// No description provided for @continuous.
  ///
  /// In en, this message translates to:
  /// **'Continuous'**
  String get continuous;

  /// No description provided for @contract.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get contract;

  /// No description provided for @contrast.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get contrast;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copyItem.
  ///
  /// In en, this message translates to:
  /// **'Copy {item}'**
  String copyItem(Object item);

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @copyToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get copyToClipboard;

  /// No description provided for @couldNotConnectToTheServer.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server'**
  String get couldNotConnectToTheServer;

  /// No description provided for @couldNotOpenTheDocument.
  ///
  /// In en, this message translates to:
  /// **'Could not open the document'**
  String get couldNotOpenTheDocument;

  /// No description provided for @couldNotSendTheVerificationCodeTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not send the verification code. Try again.'**
  String get couldNotSendTheVerificationCodeTryAgain;

  /// No description provided for @couldNotVerifyTheCodeTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not verify the code. Try again.'**
  String get couldNotVerifyTheCodeTryAgain;

  /// No description provided for @countedCash.
  ///
  /// In en, this message translates to:
  /// **'Counted cash'**
  String get countedCash;

  /// No description provided for @countEntries.
  ///
  /// In en, this message translates to:
  /// **'{count} entries'**
  String countEntries(Object count);

  /// No description provided for @countExits.
  ///
  /// In en, this message translates to:
  /// **'{count} exits'**
  String countExits(Object count);

  /// No description provided for @countItems.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String countItems(Object count);

  /// No description provided for @countMeters.
  ///
  /// In en, this message translates to:
  /// **'{count} m'**
  String countMeters(Object count);

  /// No description provided for @countOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String countOfTotal(Object count, Object total);

  /// No description provided for @countries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get countries;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @courier.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get courier;

  /// No description provided for @court.
  ///
  /// In en, this message translates to:
  /// **'Court'**
  String get court;

  /// No description provided for @courts.
  ///
  /// In en, this message translates to:
  /// **'Courts'**
  String get courts;

  /// No description provided for @cover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get cover;

  /// No description provided for @coverPage.
  ///
  /// In en, this message translates to:
  /// **'Cover + two pages'**
  String get coverPage;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @createdAt.
  ///
  /// In en, this message translates to:
  /// **'Created At'**
  String get createdAt;

  /// No description provided for @cropImage.
  ///
  /// In en, this message translates to:
  /// **'Crop Image'**
  String get cropImage;

  /// No description provided for @curfewTime.
  ///
  /// In en, this message translates to:
  /// **'Curfew time'**
  String get curfewTime;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @customers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customers;

  /// No description provided for @cyprus.
  ///
  /// In en, this message translates to:
  /// **'Cyprus'**
  String get cyprus;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @dailyCap.
  ///
  /// In en, this message translates to:
  /// **'Daily cap'**
  String get dailyCap;

  /// No description provided for @dailyWork.
  ///
  /// In en, this message translates to:
  /// **'Daily work'**
  String get dailyWork;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @dashed.
  ///
  /// In en, this message translates to:
  /// **'Dashed'**
  String get dashed;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @dateOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Date out of range'**
  String get dateOutOfRange;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @dayRate.
  ///
  /// In en, this message translates to:
  /// **'Day rate'**
  String get dayRate;

  /// No description provided for @daysDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String daysDays(Object days);

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'days left'**
  String get daysLeft;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @decreaseIndent.
  ///
  /// In en, this message translates to:
  /// **'Decrease Indent'**
  String get decreaseIndent;

  /// No description provided for @deedIssued.
  ///
  /// In en, this message translates to:
  /// **'Deed issued'**
  String get deedIssued;

  /// No description provided for @deedPending.
  ///
  /// In en, this message translates to:
  /// **'Deed pending'**
  String get deedPending;

  /// No description provided for @defaultFont.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultFont;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteItem.
  ///
  /// In en, this message translates to:
  /// **'Delete {item}'**
  String deleteItem(Object item);

  /// No description provided for @deleteRow.
  ///
  /// In en, this message translates to:
  /// **'Delete row'**
  String get deleteRow;

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee'**
  String get deliveryFee;

  /// No description provided for @departures.
  ///
  /// In en, this message translates to:
  /// **'Departures'**
  String get departures;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @descending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get descending;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @design.
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get design;

  /// No description provided for @desktopSite.
  ///
  /// In en, this message translates to:
  /// **'Desktop site'**
  String get desktopSite;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @difference.
  ///
  /// In en, this message translates to:
  /// **'Diff'**
  String get difference;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @directTopUp.
  ///
  /// In en, this message translates to:
  /// **'Direct top up'**
  String get directTopUp;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @distanceMeters.
  ///
  /// In en, this message translates to:
  /// **'Distance (m)'**
  String get distanceMeters;

  /// No description provided for @divider.
  ///
  /// In en, this message translates to:
  /// **'Divider'**
  String get divider;

  /// No description provided for @documentInfo.
  ///
  /// In en, this message translates to:
  /// **'Document Info'**
  String get documentInfo;

  /// No description provided for @documentPassword.
  ///
  /// In en, this message translates to:
  /// **'Document password'**
  String get documentPassword;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @doorOrWindow.
  ///
  /// In en, this message translates to:
  /// **'Door or window'**
  String get doorOrWindow;

  /// No description provided for @dorm.
  ///
  /// In en, this message translates to:
  /// **'Dorm'**
  String get dorm;

  /// No description provided for @dormitory.
  ///
  /// In en, this message translates to:
  /// **'Dormitory'**
  String get dormitory;

  /// No description provided for @dormOccupancy.
  ///
  /// In en, this message translates to:
  /// **'Dorm Occupancy'**
  String get dormOccupancy;

  /// No description provided for @dorms.
  ///
  /// In en, this message translates to:
  /// **'Dorms'**
  String get dorms;

  /// No description provided for @doubleArrow.
  ///
  /// In en, this message translates to:
  /// **'Double arrow'**
  String get doubleArrow;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloadErrorCertificate.
  ///
  /// In en, this message translates to:
  /// **'Secure connection failed'**
  String get downloadErrorCertificate;

  /// No description provided for @downloadErrorChecksum.
  ///
  /// In en, this message translates to:
  /// **'The file is corrupted (checksum mismatch)'**
  String get downloadErrorChecksum;

  /// No description provided for @downloadErrorFileChanged.
  ///
  /// In en, this message translates to:
  /// **'The file changed on the server'**
  String get downloadErrorFileChanged;

  /// No description provided for @downloadErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'Access denied'**
  String get downloadErrorForbidden;

  /// No description provided for @downloadErrorHttp.
  ///
  /// In en, this message translates to:
  /// **'Request failed'**
  String get downloadErrorHttp;

  /// No description provided for @downloadErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error'**
  String get downloadErrorNetwork;

  /// No description provided for @downloadErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'File not found on the server'**
  String get downloadErrorNotFound;

  /// No description provided for @downloadErrorSpace.
  ///
  /// In en, this message translates to:
  /// **'Not enough storage space'**
  String get downloadErrorSpace;

  /// No description provided for @downloadErrorStorage.
  ///
  /// In en, this message translates to:
  /// **'Could not save the file'**
  String get downloadErrorStorage;

  /// No description provided for @downloadErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out'**
  String get downloadErrorTimeout;

  /// No description provided for @downloadErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Sign-in required'**
  String get downloadErrorUnauthorized;

  /// No description provided for @downloadErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get downloadErrorUnknown;

  /// No description provided for @downloadErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not supported on this device'**
  String get downloadErrorUnsupported;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloading;

  /// No description provided for @downloadLinks.
  ///
  /// In en, this message translates to:
  /// **'Download links'**
  String get downloadLinks;

  /// No description provided for @downloadQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get downloadQueued;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloads;

  /// No description provided for @downloadScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get downloadScheduled;

  /// No description provided for @doYouWantToSaveYourChanges.
  ///
  /// In en, this message translates to:
  /// **'Do you want to save your changes?'**
  String get doYouWantToSaveYourChanges;

  /// No description provided for @dragToMovePinchToScaleTwistToRotate.
  ///
  /// In en, this message translates to:
  /// **'Drag to move, pinch to scale, twist to rotate'**
  String get dragToMovePinchToScaleTwistToRotate;

  /// No description provided for @draw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get draw;

  /// No description provided for @drawings.
  ///
  /// In en, this message translates to:
  /// **'Drawings'**
  String get drawings;

  /// No description provided for @drawOnVideo.
  ///
  /// In en, this message translates to:
  /// **'Draw on video'**
  String get drawOnVideo;

  /// No description provided for @driving.
  ///
  /// In en, this message translates to:
  /// **'Driving'**
  String get driving;

  /// No description provided for @drivingInstruction.
  ///
  /// In en, this message translates to:
  /// **'Driving instruction'**
  String get drivingInstruction;

  /// No description provided for @drivingLessons.
  ///
  /// In en, this message translates to:
  /// **'Driving lessons'**
  String get drivingLessons;

  /// No description provided for @drivingLicence.
  ///
  /// In en, this message translates to:
  /// **'Driving licence'**
  String get drivingLicence;

  /// No description provided for @drivingLicenseNumber.
  ///
  /// In en, this message translates to:
  /// **'Driving license number'**
  String get drivingLicenseNumber;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @duplicateBlock.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Block'**
  String get duplicateBlock;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @east.
  ///
  /// In en, this message translates to:
  /// **'East'**
  String get east;

  /// No description provided for @economicCode.
  ///
  /// In en, this message translates to:
  /// **'Economic Code'**
  String get economicCode;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editItem.
  ///
  /// In en, this message translates to:
  /// **'Edit {item}'**
  String editItem(Object item);

  /// No description provided for @editMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Edit mobile number'**
  String get editMobileNumber;

  /// No description provided for @electrical.
  ///
  /// In en, this message translates to:
  /// **'Electrical'**
  String get electrical;

  /// No description provided for @electricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get electricity;

  /// No description provided for @elevator.
  ///
  /// In en, this message translates to:
  /// **'Elevator'**
  String get elevator;

  /// No description provided for @ellipse.
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get ellipse;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emergencyNumbers.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get emergencyNumbers;

  /// No description provided for @encryptedStorage.
  ///
  /// In en, this message translates to:
  /// **'Encrypted storage'**
  String get encryptedStorage;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @engineering.
  ///
  /// In en, this message translates to:
  /// **'Engineering'**
  String get engineering;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @enterAValidIranianMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Iranian mobile number.'**
  String get enterAValidIranianMobileNumber;

  /// No description provided for @enterDate.
  ///
  /// In en, this message translates to:
  /// **'Enter date'**
  String get enterDate;

  /// No description provided for @enterTheCodeSentToYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to your email'**
  String get enterTheCodeSentToYourEmail;

  /// No description provided for @enterThePasswordToOpenThisDocument.
  ///
  /// In en, this message translates to:
  /// **'Enter the password to open this document'**
  String get enterThePasswordToOpenThisDocument;

  /// No description provided for @enterTheVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code'**
  String get enterTheVerificationCode;

  /// No description provided for @enterUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter URL'**
  String get enterUrl;

  /// No description provided for @enterYourMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get enterYourMobileNumber;

  /// No description provided for @enterYourMobileNumberToReceiveACodeByText.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number to receive a code by text.'**
  String get enterYourMobileNumberToReceiveACodeByText;

  /// No description provided for @entrancePrice.
  ///
  /// In en, this message translates to:
  /// **'Entrance Price'**
  String get entrancePrice;

  /// No description provided for @entrants.
  ///
  /// In en, this message translates to:
  /// **'Entrants'**
  String get entrants;

  /// No description provided for @entries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entries;

  /// No description provided for @entryKit.
  ///
  /// In en, this message translates to:
  /// **'Entry kit'**
  String get entryKit;

  /// No description provided for @equalizer.
  ///
  /// In en, this message translates to:
  /// **'Equalizer'**
  String get equalizer;

  /// No description provided for @equalizerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Equalizer unavailable'**
  String get equalizerUnavailable;

  /// No description provided for @erase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get erase;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get errorLoadingData;

  /// No description provided for @errorLoadingVideo.
  ///
  /// In en, this message translates to:
  /// **'Error loading video'**
  String get errorLoadingVideo;

  /// No description provided for @errorReadingData.
  ///
  /// In en, this message translates to:
  /// **'Error reading Data'**
  String get errorReadingData;

  /// No description provided for @errorSubmittingForm.
  ///
  /// In en, this message translates to:
  /// **'Error Submitting Form'**
  String get errorSubmittingForm;

  /// No description provided for @exitApp.
  ///
  /// In en, this message translates to:
  /// **'Exit app'**
  String get exitApp;

  /// No description provided for @exitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen'**
  String get exitFullscreen;

  /// No description provided for @expirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration date'**
  String get expirationDate;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get expires;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Copy data'**
  String get export;

  /// No description provided for @exportAnnotations.
  ///
  /// In en, this message translates to:
  /// **'Share notes'**
  String get exportAnnotations;

  /// No description provided for @exportAsItem.
  ///
  /// In en, this message translates to:
  /// **'Export as {item}'**
  String exportAsItem(Object item);

  /// No description provided for @exportImages.
  ///
  /// In en, this message translates to:
  /// **'Export images'**
  String get exportImages;

  /// No description provided for @extendStay.
  ///
  /// In en, this message translates to:
  /// **'Extend Stay'**
  String get extendStay;

  /// No description provided for @extract.
  ///
  /// In en, this message translates to:
  /// **'Extract'**
  String get extract;

  /// No description provided for @extraGuestCapacity.
  ///
  /// In en, this message translates to:
  /// **'Extra guest capacity'**
  String get extraGuestCapacity;

  /// No description provided for @extraGuestPrice.
  ///
  /// In en, this message translates to:
  /// **'Extra guest price'**
  String get extraGuestPrice;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @failedToLoadImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get failedToLoadImage;

  /// No description provided for @failedToLoadPage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load page'**
  String get failedToLoadPage;

  /// No description provided for @failedToLoadTheModel.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the model'**
  String get failedToLoadTheModel;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get faqs;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @fee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get fee;

  /// No description provided for @field.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get field;

  /// No description provided for @fileName.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get fileName;

  /// No description provided for @files.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get files;

  /// No description provided for @fill.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get fill;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @find.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get find;

  /// No description provided for @findAndReplace.
  ///
  /// In en, this message translates to:
  /// **'Find and Replace'**
  String get findAndReplace;

  /// No description provided for @fineSpeed.
  ///
  /// In en, this message translates to:
  /// **'Fine speed'**
  String get fineSpeed;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @firstMinutesMinutesFree.
  ///
  /// In en, this message translates to:
  /// **'First {minutes} minutes free'**
  String firstMinutesMinutesFree(Object minutes);

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @fit.
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get fit;

  /// No description provided for @fitHeight.
  ///
  /// In en, this message translates to:
  /// **'Fit height'**
  String get fitHeight;

  /// No description provided for @fitPage.
  ///
  /// In en, this message translates to:
  /// **'Fit page'**
  String get fitPage;

  /// No description provided for @fitWidth.
  ///
  /// In en, this message translates to:
  /// **'Fit width'**
  String get fitWidth;

  /// No description provided for @flashlight.
  ///
  /// In en, this message translates to:
  /// **'Flashlight'**
  String get flashlight;

  /// No description provided for @flatten.
  ///
  /// In en, this message translates to:
  /// **'Flatten'**
  String get flatten;

  /// No description provided for @flipHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Flip horizontal'**
  String get flipHorizontal;

  /// No description provided for @flipVertical.
  ///
  /// In en, this message translates to:
  /// **'Flip vertical'**
  String get flipVertical;

  /// No description provided for @floor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floor;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @followUs.
  ///
  /// In en, this message translates to:
  /// **'Follow us'**
  String get followUs;

  /// No description provided for @font.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get font;

  /// No description provided for @fontFamily.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontFamily;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @football.
  ///
  /// In en, this message translates to:
  /// **'Football'**
  String get football;

  /// No description provided for @footnote.
  ///
  /// In en, this message translates to:
  /// **'Footnote'**
  String get footnote;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPassword;

  /// No description provided for @format.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get format;

  /// No description provided for @forms.
  ///
  /// In en, this message translates to:
  /// **'Forms'**
  String get forms;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get forward;

  /// No description provided for @frameRate.
  ///
  /// In en, this message translates to:
  /// **'Frame rate'**
  String get frameRate;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @freeCancellationUpToAFewHoursBeforeCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation up to a few hours before check-in'**
  String get freeCancellationUpToAFewHoursBeforeCheckIn;

  /// No description provided for @freelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get freelance;

  /// No description provided for @freeOfCharge.
  ///
  /// In en, this message translates to:
  /// **'Free of charge'**
  String get freeOfCharge;

  /// No description provided for @freeRooms.
  ///
  /// In en, this message translates to:
  /// **'Free rooms'**
  String get freeRooms;

  /// No description provided for @freeTrial.
  ///
  /// In en, this message translates to:
  /// **'Free trial'**
  String get freeTrial;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @fromItem.
  ///
  /// In en, this message translates to:
  /// **'From {item}'**
  String fromItem(Object item);

  /// No description provided for @fromToTo.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String fromToTo(Object from, Object to);

  /// No description provided for @fullAccess.
  ///
  /// In en, this message translates to:
  /// **'Full access'**
  String get fullAccess;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @fullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get fullscreen;

  /// No description provided for @fullTime.
  ///
  /// In en, this message translates to:
  /// **'Full time'**
  String get fullTime;

  /// No description provided for @furnished.
  ///
  /// In en, this message translates to:
  /// **'Furnished'**
  String get furnished;

  /// No description provided for @garden.
  ///
  /// In en, this message translates to:
  /// **'Garden'**
  String get garden;

  /// No description provided for @gardening.
  ///
  /// In en, this message translates to:
  /// **'Gardening'**
  String get gardening;

  /// No description provided for @gatewayTotal.
  ///
  /// In en, this message translates to:
  /// **'Gateway total'**
  String get gatewayTotal;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @generate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get generate;

  /// No description provided for @generateSchedule.
  ///
  /// In en, this message translates to:
  /// **'Generate the schedule'**
  String get generateSchedule;

  /// No description provided for @getSupportPassword.
  ///
  /// In en, this message translates to:
  /// **'Get Support Password'**
  String get getSupportPassword;

  /// No description provided for @getVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Get verification code'**
  String get getVerificationCode;

  /// No description provided for @glass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get glass;

  /// No description provided for @goldWeight.
  ///
  /// In en, this message translates to:
  /// **'Gold weight'**
  String get goldWeight;

  /// No description provided for @goods.
  ///
  /// In en, this message translates to:
  /// **'Goods'**
  String get goods;

  /// No description provided for @googlePlayServicesForArIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Google Play Services for AR is required'**
  String get googlePlayServicesForArIsRequired;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @goToPage.
  ///
  /// In en, this message translates to:
  /// **'Go to page'**
  String get goToPage;

  /// No description provided for @gram.
  ///
  /// In en, this message translates to:
  /// **'gram'**
  String get gram;

  /// No description provided for @gravel.
  ///
  /// In en, this message translates to:
  /// **'Gravel'**
  String get gravel;

  /// No description provided for @grayscale.
  ///
  /// In en, this message translates to:
  /// **'Grayscale'**
  String get grayscale;

  /// No description provided for @greek.
  ///
  /// In en, this message translates to:
  /// **'Greek'**
  String get greek;

  /// No description provided for @groupNumber.
  ///
  /// In en, this message translates to:
  /// **'Group {number}'**
  String groupNumber(Object number);

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @guardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get guardian;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @guesthouse.
  ///
  /// In en, this message translates to:
  /// **'Guesthouse'**
  String get guesthouse;

  /// No description provided for @guests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get guests;

  /// No description provided for @gym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get gym;

  /// No description provided for @handyman.
  ///
  /// In en, this message translates to:
  /// **'Handyman'**
  String get handyman;

  /// No description provided for @headerRow.
  ///
  /// In en, this message translates to:
  /// **'Header Row'**
  String get headerRow;

  /// No description provided for @heading1.
  ///
  /// In en, this message translates to:
  /// **'Heading 1'**
  String get heading1;

  /// No description provided for @heading2.
  ///
  /// In en, this message translates to:
  /// **'Heading 2'**
  String get heading2;

  /// No description provided for @heading3.
  ///
  /// In en, this message translates to:
  /// **'Heading 3'**
  String get heading3;

  /// No description provided for @heading4.
  ///
  /// In en, this message translates to:
  /// **'Heading 4'**
  String get heading4;

  /// No description provided for @heading5.
  ///
  /// In en, this message translates to:
  /// **'Heading 5'**
  String get heading5;

  /// No description provided for @heading6.
  ///
  /// In en, this message translates to:
  /// **'Heading 6'**
  String get heading6;

  /// No description provided for @heating.
  ///
  /// In en, this message translates to:
  /// **'Heating'**
  String get heating;

  /// No description provided for @helpMode.
  ///
  /// In en, this message translates to:
  /// **'Help mode'**
  String get helpMode;

  /// No description provided for @hidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hidden;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @hideMenu.
  ///
  /// In en, this message translates to:
  /// **'Hide menu'**
  String get hideMenu;

  /// No description provided for @highContrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get highContrast;

  /// No description provided for @highlight.
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get highlight;

  /// No description provided for @highlighterPen.
  ///
  /// In en, this message translates to:
  /// **'Highlighter pen'**
  String get highlighterPen;

  /// No description provided for @highlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get highlights;

  /// No description provided for @holdSteadyWhileTheSessionIsRestored.
  ///
  /// In en, this message translates to:
  /// **'Hold steady while the session is restored'**
  String get holdSteadyWhileTheSessionIsRestored;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @horizontal.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get horizontal;

  /// No description provided for @hostel.
  ///
  /// In en, this message translates to:
  /// **'Hostel'**
  String get hostel;

  /// No description provided for @hotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get hotel;

  /// No description provided for @hotelOccupancy.
  ///
  /// In en, this message translates to:
  /// **'Hotel Occupancy'**
  String get hotelOccupancy;

  /// No description provided for @hotels.
  ///
  /// In en, this message translates to:
  /// **'Hotels'**
  String get hotels;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// No description provided for @house.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get house;

  /// No description provided for @housekeeping.
  ///
  /// In en, this message translates to:
  /// **'Housekeeping'**
  String get housekeeping;

  /// No description provided for @howToGetThere.
  ///
  /// In en, this message translates to:
  /// **'How to get there'**
  String get howToGetThere;

  /// No description provided for @html.
  ///
  /// In en, this message translates to:
  /// **'HTML'**
  String get html;

  /// No description provided for @htmlSource.
  ///
  /// In en, this message translates to:
  /// **'HTML Source'**
  String get htmlSource;

  /// No description provided for @hue.
  ///
  /// In en, this message translates to:
  /// **'Hue'**
  String get hue;

  /// No description provided for @iBan.
  ///
  /// In en, this message translates to:
  /// **'IBan'**
  String get iBan;

  /// No description provided for @iban.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get iban;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @imageDescription.
  ///
  /// In en, this message translates to:
  /// **'Image description'**
  String get imageDescription;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// No description provided for @imageWidth.
  ///
  /// In en, this message translates to:
  /// **'Image Width'**
  String get imageWidth;

  /// No description provided for @immigration.
  ///
  /// In en, this message translates to:
  /// **'Immigration'**
  String get immigration;

  /// No description provided for @importAnnotations.
  ///
  /// In en, this message translates to:
  /// **'Import annotations'**
  String get importAnnotations;

  /// No description provided for @includedInRent.
  ///
  /// In en, this message translates to:
  /// **'Included in rent'**
  String get includedInRent;

  /// No description provided for @increaseIndent.
  ///
  /// In en, this message translates to:
  /// **'Increase Indent'**
  String get increaseIndent;

  /// No description provided for @inlineCode.
  ///
  /// In en, this message translates to:
  /// **'Inline Code'**
  String get inlineCode;

  /// No description provided for @insert.
  ///
  /// In en, this message translates to:
  /// **'Insert'**
  String get insert;

  /// No description provided for @insertItem.
  ///
  /// In en, this message translates to:
  /// **'Insert {item}'**
  String insertItem(Object item);

  /// No description provided for @instagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get instagram;

  /// No description provided for @install.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get install;

  /// No description provided for @installments.
  ///
  /// In en, this message translates to:
  /// **'Number of installments'**
  String get installments;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get insufficientBalance;

  /// No description provided for @insulation.
  ///
  /// In en, this message translates to:
  /// **'Insulation'**
  String get insulation;

  /// No description provided for @insurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get insurance;

  /// No description provided for @intermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get intermediate;

  /// No description provided for @intermediateLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Consistent play, directional control'**
  String get intermediateLevelDescription;

  /// No description provided for @internetPackage.
  ///
  /// In en, this message translates to:
  /// **'Internet package'**
  String get internetPackage;

  /// No description provided for @internship.
  ///
  /// In en, this message translates to:
  /// **'Internship'**
  String get internship;

  /// No description provided for @introductionCode.
  ///
  /// In en, this message translates to:
  /// **'Introduction Code'**
  String get introductionCode;

  /// No description provided for @invalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid amount.'**
  String get invalidAmount;

  /// No description provided for @invalidDate.
  ///
  /// In en, this message translates to:
  /// **'Invalid date'**
  String get invalidDate;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get invalidPhoneNumber;

  /// No description provided for @invoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get invoice;

  /// No description provided for @iran.
  ///
  /// In en, this message translates to:
  /// **'Iran'**
  String get iran;

  /// No description provided for @italic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get italic;

  /// No description provided for @itemAmount.
  ///
  /// In en, this message translates to:
  /// **'{item} amount'**
  String itemAmount(Object item);

  /// No description provided for @itemBalance.
  ///
  /// In en, this message translates to:
  /// **'{item} balance'**
  String itemBalance(Object item);

  /// No description provided for @itemCode.
  ///
  /// In en, this message translates to:
  /// **'{item} code'**
  String itemCode(Object item);

  /// No description provided for @itemColor.
  ///
  /// In en, this message translates to:
  /// **'{item} color'**
  String itemColor(Object item);

  /// No description provided for @itemDetails.
  ///
  /// In en, this message translates to:
  /// **'{item} details'**
  String itemDetails(Object item);

  /// No description provided for @itemId.
  ///
  /// In en, this message translates to:
  /// **'{item} ID'**
  String itemId(Object item);

  /// No description provided for @itemInformation.
  ///
  /// In en, this message translates to:
  /// **'{item} information'**
  String itemInformation(Object item);

  /// No description provided for @itemManagement.
  ///
  /// In en, this message translates to:
  /// **'{item} management'**
  String itemManagement(Object item);

  /// No description provided for @itemName.
  ///
  /// In en, this message translates to:
  /// **'{item} name'**
  String itemName(Object item);

  /// No description provided for @itemNumber.
  ///
  /// In en, this message translates to:
  /// **'{item} number'**
  String itemNumber(Object item);

  /// No description provided for @itemPrice.
  ///
  /// In en, this message translates to:
  /// **'{item} price'**
  String itemPrice(Object item);

  /// No description provided for @itemStatus.
  ///
  /// In en, this message translates to:
  /// **'{item} status'**
  String itemStatus(Object item);

  /// No description provided for @itemType.
  ///
  /// In en, this message translates to:
  /// **'{item} type'**
  String itemType(Object item);

  /// No description provided for @itsTooDarkTurnOnMoreLights.
  ///
  /// In en, this message translates to:
  /// **'It\'s too dark, turn on more lights'**
  String get itsTooDarkTurnOnMoreLights;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @jobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get jobs;

  /// No description provided for @jointVenture.
  ///
  /// In en, this message translates to:
  /// **'Joint venture'**
  String get jointVenture;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @justify.
  ///
  /// In en, this message translates to:
  /// **'Justify'**
  String get justify;

  /// No description provided for @karate.
  ///
  /// In en, this message translates to:
  /// **'Karate'**
  String get karate;

  /// No description provided for @keepProportions.
  ///
  /// In en, this message translates to:
  /// **'Keep proportions (square / circle)'**
  String get keepProportions;

  /// No description provided for @keyValue.
  ///
  /// In en, this message translates to:
  /// **'Key-Value'**
  String get keyValue;

  /// No description provided for @kilometersAway.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String kilometersAway(Object km);

  /// No description provided for @kitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get kitchen;

  /// No description provided for @land.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get land;

  /// No description provided for @landline.
  ///
  /// In en, this message translates to:
  /// **'Landline'**
  String get landline;

  /// No description provided for @landRegistry.
  ///
  /// In en, this message translates to:
  /// **'Land registry'**
  String get landRegistry;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @laundry.
  ///
  /// In en, this message translates to:
  /// **'Laundry'**
  String get laundry;

  /// No description provided for @ledgerBalance.
  ///
  /// In en, this message translates to:
  /// **'Ledger Balance'**
  String get ledgerBalance;

  /// No description provided for @leftToRight.
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get leftToRight;

  /// No description provided for @legal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legal;

  /// No description provided for @legalEntityType.
  ///
  /// In en, this message translates to:
  /// **'Legal Entity Type'**
  String get legalEntityType;

  /// No description provided for @legalFee.
  ///
  /// In en, this message translates to:
  /// **'Legal fee'**
  String get legalFee;

  /// No description provided for @letsGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Let’s get started'**
  String get letsGetStarted;

  /// No description provided for @letter.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get letter;

  /// No description provided for @letterSpacing.
  ///
  /// In en, this message translates to:
  /// **'Letter spacing'**
  String get letterSpacing;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @licencePlate.
  ///
  /// In en, this message translates to:
  /// **'Licence Plate'**
  String get licencePlate;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @lightFill.
  ///
  /// In en, this message translates to:
  /// **'Light fill'**
  String get lightFill;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get lightMode;

  /// No description provided for @line.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get line;

  /// No description provided for @lineBox.
  ///
  /// In en, this message translates to:
  /// **'Whole line'**
  String get lineBox;

  /// No description provided for @lineSpacing.
  ///
  /// In en, this message translates to:
  /// **'Line spacing'**
  String get lineSpacing;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// No description provided for @links.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get links;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @livingRoom.
  ///
  /// In en, this message translates to:
  /// **'Living room'**
  String get livingRoom;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @loadingModel.
  ///
  /// In en, this message translates to:
  /// **'Loading model'**
  String get loadingModel;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @loadSubtitleFile.
  ///
  /// In en, this message translates to:
  /// **'Load subtitle file'**
  String get loadSubtitleFile;

  /// No description provided for @locationPermissionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required'**
  String get locationPermissionIsRequired;

  /// No description provided for @lockControls.
  ///
  /// In en, this message translates to:
  /// **'Lock controls'**
  String get lockControls;

  /// No description provided for @lockers.
  ///
  /// In en, this message translates to:
  /// **'Lockers'**
  String get lockers;

  /// No description provided for @locksmith.
  ///
  /// In en, this message translates to:
  /// **'Locksmith'**
  String get locksmith;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get logo;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logOutOfAccount.
  ///
  /// In en, this message translates to:
  /// **'Log out of account'**
  String get logOutOfAccount;

  /// No description provided for @lookAroundToFindASurface.
  ///
  /// In en, this message translates to:
  /// **'Look around to find a surface'**
  String get lookAroundToFindASurface;

  /// No description provided for @lookAtTheCamera.
  ///
  /// In en, this message translates to:
  /// **'Look at the camera'**
  String get lookAtTheCamera;

  /// No description provided for @loudnessNormalization.
  ///
  /// In en, this message translates to:
  /// **'Loudness normalization'**
  String get loudnessNormalization;

  /// No description provided for @lounge.
  ///
  /// In en, this message translates to:
  /// **'Lounge'**
  String get lounge;

  /// No description provided for @luggageStorage.
  ///
  /// In en, this message translates to:
  /// **'Luggage storage'**
  String get luggageStorage;

  /// No description provided for @lyrics.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get lyrics;

  /// No description provided for @map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get map;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @margins.
  ///
  /// In en, this message translates to:
  /// **'Margins'**
  String get margins;

  /// No description provided for @markdown.
  ///
  /// In en, this message translates to:
  /// **'Markdown'**
  String get markdown;

  /// No description provided for @marketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get marketing;

  /// No description provided for @matchCase.
  ///
  /// In en, this message translates to:
  /// **'Match Case'**
  String get matchCase;

  /// No description provided for @matches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get matches;

  /// No description provided for @materials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get materials;

  /// No description provided for @maximumDiscountAllowed.
  ///
  /// In en, this message translates to:
  /// **'Maximum discount allowed'**
  String get maximumDiscountAllowed;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @mealMenu.
  ///
  /// In en, this message translates to:
  /// **'Meal Menu'**
  String get mealMenu;

  /// No description provided for @mealPlans.
  ///
  /// In en, this message translates to:
  /// **'Meal plans'**
  String get mealPlans;

  /// No description provided for @mealServices.
  ///
  /// In en, this message translates to:
  /// **'Meal services'**
  String get mealServices;

  /// No description provided for @meetingRoom.
  ///
  /// In en, this message translates to:
  /// **'Meeting room'**
  String get meetingRoom;

  /// No description provided for @menOnly.
  ///
  /// In en, this message translates to:
  /// **'Men only'**
  String get menOnly;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @merchant.
  ///
  /// In en, this message translates to:
  /// **'Merchant'**
  String get merchant;

  /// No description provided for @merge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get merge;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get min;

  /// No description provided for @minimumItem.
  ///
  /// In en, this message translates to:
  /// **'Minimum {item}'**
  String minimumItem(Object item);

  /// No description provided for @minimumStayMonths.
  ///
  /// In en, this message translates to:
  /// **'Minimum stay (months)'**
  String get minimumStayMonths;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @minutesLeftInChapter.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min left in chapter'**
  String minutesLeftInChapter(Object minutes);

  /// No description provided for @mirror.
  ///
  /// In en, this message translates to:
  /// **'Mirror'**
  String get mirror;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @mortgage.
  ///
  /// In en, this message translates to:
  /// **'Mortgage'**
  String get mortgage;

  /// No description provided for @motorcycleRepair.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle repair'**
  String get motorcycleRepair;

  /// No description provided for @move.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get move;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move Down'**
  String get moveDown;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move Up'**
  String get moveUp;

  /// No description provided for @moveYourPhoneSlowlyToScanTheArea.
  ///
  /// In en, this message translates to:
  /// **'Move your phone slowly to scan the area'**
  String get moveYourPhoneSlowlyToScanTheArea;

  /// No description provided for @moving.
  ///
  /// In en, this message translates to:
  /// **'Moving'**
  String get moving;

  /// No description provided for @multiplexedPayment.
  ///
  /// In en, this message translates to:
  /// **'Multiplexed payment'**
  String get multiplexedPayment;

  /// No description provided for @mute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @myReservations.
  ///
  /// In en, this message translates to:
  /// **'My reservations'**
  String get myReservations;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameOnCard.
  ///
  /// In en, this message translates to:
  /// **'Name on card'**
  String get nameOnCard;

  /// No description provided for @nationalCode.
  ///
  /// In en, this message translates to:
  /// **'National Code'**
  String get nationalCode;

  /// No description provided for @nationalId.
  ///
  /// In en, this message translates to:
  /// **'National id'**
  String get nationalId;

  /// No description provided for @nearbyPlaces.
  ///
  /// In en, this message translates to:
  /// **'Nearby places'**
  String get nearbyPlaces;

  /// No description provided for @nearbyUniversity.
  ///
  /// In en, this message translates to:
  /// **'Nearby university'**
  String get nearbyUniversity;

  /// No description provided for @networksAndContact.
  ///
  /// In en, this message translates to:
  /// **'Networks and contact'**
  String get networksAndContact;

  /// No description provided for @new_.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get new_;

  /// No description provided for @newcomer.
  ///
  /// In en, this message translates to:
  /// **'Newcomer'**
  String get newcomer;

  /// No description provided for @newcomerLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Just started, know the rules'**
  String get newcomerLevelDescription;

  /// No description provided for @newItem.
  ///
  /// In en, this message translates to:
  /// **'New {item}'**
  String newItem(Object item);

  /// No description provided for @newMessage.
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get newMessage;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @newPost.
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPost;

  /// No description provided for @newRequest.
  ///
  /// In en, this message translates to:
  /// **'New Request'**
  String get newRequest;

  /// No description provided for @newStaffMember.
  ///
  /// In en, this message translates to:
  /// **'New staff member'**
  String get newStaffMember;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @nextItem.
  ///
  /// In en, this message translates to:
  /// **'Next {item}'**
  String nextItem(Object item);

  /// No description provided for @night.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get night;

  /// No description provided for @nightRate.
  ///
  /// In en, this message translates to:
  /// **'Night rate'**
  String get nightRate;

  /// No description provided for @nights.
  ///
  /// In en, this message translates to:
  /// **'Nights'**
  String get nights;

  /// No description provided for @noActiveSubscription.
  ///
  /// In en, this message translates to:
  /// **'No active subscription'**
  String get noActiveSubscription;

  /// No description provided for @noAnnotationsYet.
  ///
  /// In en, this message translates to:
  /// **'No highlights or notes yet. Select some text to add one.'**
  String get noAnnotationsYet;

  /// No description provided for @noBarcodeWasFoundInTheImage.
  ///
  /// In en, this message translates to:
  /// **'No barcode was found in the image'**
  String get noBarcodeWasFoundInTheImage;

  /// No description provided for @noBookmarksYet.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet.'**
  String get noBookmarksYet;

  /// No description provided for @noCameraWasFound.
  ///
  /// In en, this message translates to:
  /// **'No camera was found'**
  String get noCameraWasFound;

  /// No description provided for @noCategoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get noCategoriesYet;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @noDownloads.
  ///
  /// In en, this message translates to:
  /// **'No downloads yet'**
  String get noDownloads;

  /// No description provided for @noFill.
  ///
  /// In en, this message translates to:
  /// **'No fill'**
  String get noFill;

  /// No description provided for @noGoldTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No gold transactions yet'**
  String get noGoldTransactionsYet;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternet;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No {items} found'**
  String noItemsFound(Object items);

  /// No description provided for @noLyricsFound.
  ///
  /// In en, this message translates to:
  /// **'No lyrics found'**
  String get noLyricsFound;

  /// No description provided for @noMatchesYet.
  ///
  /// In en, this message translates to:
  /// **'The schedule hasn\'t been generated yet'**
  String get noMatchesYet;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @noNotesYet.
  ///
  /// In en, this message translates to:
  /// **'No notes yet. Add a note at the current time with the + button.'**
  String get noNotesYet;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @noPlacesNearby.
  ///
  /// In en, this message translates to:
  /// **'No places nearby'**
  String get noPlacesNearby;

  /// No description provided for @noProductsYet.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get noProductsYet;

  /// No description provided for @noResponseFromTheServer.
  ///
  /// In en, this message translates to:
  /// **'No response from the server'**
  String get noResponseFromTheServer;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviewsYet;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @normalText.
  ///
  /// In en, this message translates to:
  /// **'Normal Text'**
  String get normalText;

  /// No description provided for @north.
  ///
  /// In en, this message translates to:
  /// **'North'**
  String get north;

  /// No description provided for @notApproved.
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get notApproved;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @notifBookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'A booking at {subject} was cancelled'**
  String notifBookingCancelled(Object subject);

  /// No description provided for @notifBookingShare.
  ///
  /// In en, this message translates to:
  /// **'You share a booking at {subject} — pay your share'**
  String notifBookingShare(Object subject);

  /// No description provided for @notifBookingSoon.
  ///
  /// In en, this message translates to:
  /// **'Your booking at {subject} starts within an hour'**
  String notifBookingSoon(Object subject);

  /// No description provided for @notifChallenge.
  ///
  /// In en, this message translates to:
  /// **'{subject} challenged you to a game'**
  String notifChallenge(Object subject);

  /// No description provided for @notifEntryApproved.
  ///
  /// In en, this message translates to:
  /// **'Your registration in {subject} was approved'**
  String notifEntryApproved(Object subject);

  /// No description provided for @notifEntryRejected.
  ///
  /// In en, this message translates to:
  /// **'Your registration in {subject} was rejected'**
  String notifEntryRejected(Object subject);

  /// No description provided for @notifGameCancelled.
  ///
  /// In en, this message translates to:
  /// **'The game {subject} was cancelled'**
  String notifGameCancelled(Object subject);

  /// No description provided for @notifGameInvite.
  ///
  /// In en, this message translates to:
  /// **'{subject} invited you to a game'**
  String notifGameInvite(Object subject);

  /// No description provided for @notifGameSoon.
  ///
  /// In en, this message translates to:
  /// **'Your game {subject} starts within an hour'**
  String notifGameSoon(Object subject);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notifJoinApproved.
  ///
  /// In en, this message translates to:
  /// **'You\'re in: {subject}'**
  String notifJoinApproved(Object subject);

  /// No description provided for @notifJoinRequest.
  ///
  /// In en, this message translates to:
  /// **'{subject} asked to join your game'**
  String notifJoinRequest(Object subject);

  /// No description provided for @notifMatchResult.
  ///
  /// In en, this message translates to:
  /// **'A result was recorded in {subject}'**
  String notifMatchResult(Object subject);

  /// No description provided for @notifMatchSoon.
  ///
  /// In en, this message translates to:
  /// **'Your match in {subject} starts within an hour'**
  String notifMatchSoon(Object subject);

  /// No description provided for @notifNewBadge.
  ///
  /// In en, this message translates to:
  /// **'New badge: {subject}'**
  String notifNewBadge(Object subject);

  /// No description provided for @notifNewBooking.
  ///
  /// In en, this message translates to:
  /// **'New booking at {subject}'**
  String notifNewBooking(Object subject);

  /// No description provided for @notifNewEntry.
  ///
  /// In en, this message translates to:
  /// **'New registration in {subject}'**
  String notifNewEntry(Object subject);

  /// No description provided for @notifNewReaction.
  ///
  /// In en, this message translates to:
  /// **'{subject} liked your post'**
  String notifNewReaction(Object subject);

  /// No description provided for @notifNewReply.
  ///
  /// In en, this message translates to:
  /// **'{subject} replied to your post'**
  String notifNewReply(Object subject);

  /// No description provided for @notifPlayerJoined.
  ///
  /// In en, this message translates to:
  /// **'{subject} joined your game'**
  String notifPlayerJoined(Object subject);

  /// No description provided for @notifPlayerLeft.
  ///
  /// In en, this message translates to:
  /// **'{subject} left your game'**
  String notifPlayerLeft(Object subject);

  /// No description provided for @notifTournamentCancelled.
  ///
  /// In en, this message translates to:
  /// **'{subject} was cancelled'**
  String notifTournamentCancelled(Object subject);

  /// No description provided for @notifTournamentFinished.
  ///
  /// In en, this message translates to:
  /// **'{subject} is over — see the final standings'**
  String notifTournamentFinished(Object subject);

  /// No description provided for @notifTournamentStarted.
  ///
  /// In en, this message translates to:
  /// **'{subject} has started — your matches are out'**
  String notifTournamentStarted(Object subject);

  /// No description provided for @notifVenueApproved.
  ///
  /// In en, this message translates to:
  /// **'{subject} was approved and is now listed'**
  String notifVenueApproved(Object subject);

  /// No description provided for @notifVenueRejected.
  ///
  /// In en, this message translates to:
  /// **'{subject} was not approved'**
  String notifVenueRejected(Object subject);

  /// No description provided for @notifVenueSuspended.
  ///
  /// In en, this message translates to:
  /// **'{subject} was suspended'**
  String notifVenueSuspended(Object subject);

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @noTracksAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tracks available'**
  String get noTracksAvailable;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlaying;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @numberedList.
  ///
  /// In en, this message translates to:
  /// **'Numbered List'**
  String get numberedList;

  /// No description provided for @numberOfGuests.
  ///
  /// In en, this message translates to:
  /// **'Number of Guests'**
  String get numberOfGuests;

  /// No description provided for @numberOfNights.
  ///
  /// In en, this message translates to:
  /// **'Number of nights'**
  String get numberOfNights;

  /// No description provided for @nUp.
  ///
  /// In en, this message translates to:
  /// **'Pages per sheet'**
  String get nUp;

  /// No description provided for @occupancy.
  ///
  /// In en, this message translates to:
  /// **'Occupancy'**
  String get occupancy;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @office.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get office;

  /// No description provided for @oilAndService.
  ///
  /// In en, this message translates to:
  /// **'Oil and service'**
  String get oilAndService;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @onlinePayment.
  ///
  /// In en, this message translates to:
  /// **'Online payment'**
  String get onlinePayment;

  /// No description provided for @opacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get opacity;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @openBalance.
  ///
  /// In en, this message translates to:
  /// **'Open Balance'**
  String get openBalance;

  /// No description provided for @openGames.
  ///
  /// In en, this message translates to:
  /// **'Open game requests'**
  String get openGames;

  /// No description provided for @openInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in Browser'**
  String get openInBrowser;

  /// No description provided for @opensAt.
  ///
  /// In en, this message translates to:
  /// **'Opens At'**
  String get opensAt;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @openThisPageInSafariThenAddItToYourHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Open this page in Safari, then add it to your Home Screen'**
  String get openThisPageInSafariThenAddItToYourHomeScreen;

  /// No description provided for @openUntilTime.
  ///
  /// In en, this message translates to:
  /// **'Open until {time}'**
  String openUntilTime(Object time);

  /// No description provided for @operations.
  ///
  /// In en, this message translates to:
  /// **'Operations'**
  String get operations;

  /// No description provided for @operator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get operator;

  /// No description provided for @optimize.
  ///
  /// In en, this message translates to:
  /// **'Optimize'**
  String get optimize;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'Order id'**
  String get orderId;

  /// No description provided for @organizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get organizer;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @otpIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'OTP is invalid'**
  String get otpIsInvalid;

  /// No description provided for @outline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get outline;

  /// No description provided for @overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdue;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @ownerMobile.
  ///
  /// In en, this message translates to:
  /// **'Owner Mobile'**
  String get ownerMobile;

  /// No description provided for @ownerNationalCode.
  ///
  /// In en, this message translates to:
  /// **'Owner National Code'**
  String get ownerNationalCode;

  /// No description provided for @padel.
  ///
  /// In en, this message translates to:
  /// **'Padel'**
  String get padel;

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get page;

  /// No description provided for @paged.
  ///
  /// In en, this message translates to:
  /// **'Paged'**
  String get paged;

  /// No description provided for @pageDirection.
  ///
  /// In en, this message translates to:
  /// **'Page direction'**
  String get pageDirection;

  /// No description provided for @pageNumbers.
  ///
  /// In en, this message translates to:
  /// **'Page numbers'**
  String get pageNumbers;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pageOf(String page, String total);

  /// No description provided for @pages.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get pages;

  /// No description provided for @pageTour.
  ///
  /// In en, this message translates to:
  /// **'Page tour'**
  String get pageTour;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @paidAmount.
  ///
  /// In en, this message translates to:
  /// **'Paid Amount'**
  String get paidAmount;

  /// No description provided for @paidHourly.
  ///
  /// In en, this message translates to:
  /// **'Paid hourly'**
  String get paidHourly;

  /// No description provided for @paint.
  ///
  /// In en, this message translates to:
  /// **'Paint'**
  String get paint;

  /// No description provided for @painting.
  ///
  /// In en, this message translates to:
  /// **'Painting'**
  String get painting;

  /// No description provided for @pairACardReaderFirst.
  ///
  /// In en, this message translates to:
  /// **'Pair a card reader first'**
  String get pairACardReaderFirst;

  /// No description provided for @pan.
  ///
  /// In en, this message translates to:
  /// **'Pan'**
  String get pan;

  /// No description provided for @paragraph.
  ///
  /// In en, this message translates to:
  /// **'Paragraph'**
  String get paragraph;

  /// No description provided for @paragraphSpacing.
  ///
  /// In en, this message translates to:
  /// **'Paragraph spacing'**
  String get paragraphSpacing;

  /// No description provided for @parking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get parking;

  /// No description provided for @parkingReports.
  ///
  /// In en, this message translates to:
  /// **'Parking Reports'**
  String get parkingReports;

  /// No description provided for @parkingSpot.
  ///
  /// In en, this message translates to:
  /// **'Parking spot'**
  String get parkingSpot;

  /// No description provided for @partTime.
  ///
  /// In en, this message translates to:
  /// **'Part time'**
  String get partTime;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordIsRequired;

  /// No description provided for @passwordMustBeAtLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMustBeAtLeast8Characters;

  /// No description provided for @passwordMustContainUppercaseLowercaseNumberAndSpecialCharacter.
  ///
  /// In en, this message translates to:
  /// **'Password must contain uppercase, lowercase, number, and special character'**
  String get passwordMustContainUppercaseLowercaseNumberAndSpecialCharacter;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @pauseAll.
  ///
  /// In en, this message translates to:
  /// **'Pause all'**
  String get pauseAll;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @payable.
  ///
  /// In en, this message translates to:
  /// **'Payable'**
  String get payable;

  /// No description provided for @payFromWallet.
  ///
  /// In en, this message translates to:
  /// **'Pay from wallet'**
  String get payFromWallet;

  /// No description provided for @payInvoice.
  ///
  /// In en, this message translates to:
  /// **'Pay Invoice'**
  String get payInvoice;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed.'**
  String get paymentFailed;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethod;

  /// No description provided for @paymentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get paymentSuccessful;

  /// No description provided for @paymentWasSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment was successful.'**
  String get paymentWasSuccessful;

  /// No description provided for @payWithTheBankGateway.
  ///
  /// In en, this message translates to:
  /// **'Pay with the bank gateway'**
  String get payWithTheBankGateway;

  /// No description provided for @payWithWallet.
  ///
  /// In en, this message translates to:
  /// **'Pay with wallet'**
  String get payWithWallet;

  /// No description provided for @pen.
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get pen;

  /// No description provided for @penalty.
  ///
  /// In en, this message translates to:
  /// **'Penalty'**
  String get penalty;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @pendingApproval.
  ///
  /// In en, this message translates to:
  /// **'Pending Approval'**
  String get pendingApproval;

  /// No description provided for @penthouse.
  ///
  /// In en, this message translates to:
  /// **'Penthouse'**
  String get penthouse;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @perMinuteAfterTheFirstHour.
  ///
  /// In en, this message translates to:
  /// **'Per-minute after the first hour'**
  String get perMinuteAfterTheFirstHour;

  /// No description provided for @permissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// No description provided for @persian.
  ///
  /// In en, this message translates to:
  /// **'Persian'**
  String get persian;

  /// No description provided for @pestControl.
  ///
  /// In en, this message translates to:
  /// **'Pest control'**
  String get pestControl;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @photoCategory.
  ///
  /// In en, this message translates to:
  /// **'Photo category'**
  String get photoCategory;

  /// No description provided for @pickTheLocationOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to set the location'**
  String get pickTheLocationOnTheMap;

  /// No description provided for @pictureInPicture.
  ///
  /// In en, this message translates to:
  /// **'Picture in picture'**
  String get pictureInPicture;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @pinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinned;

  /// No description provided for @pipes.
  ///
  /// In en, this message translates to:
  /// **'Pipes'**
  String get pipes;

  /// No description provided for @placeTheBarcodeInsideTheFrame.
  ///
  /// In en, this message translates to:
  /// **'Place the barcode inside the frame'**
  String get placeTheBarcodeInsideTheFrame;

  /// No description provided for @plainText.
  ///
  /// In en, this message translates to:
  /// **'Plain text'**
  String get plainText;

  /// No description provided for @plaster.
  ///
  /// In en, this message translates to:
  /// **'Plaster'**
  String get plaster;

  /// No description provided for @plate.
  ///
  /// In en, this message translates to:
  /// **'Plate'**
  String get plate;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @playback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get playback;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get playbackSpeed;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get players;

  /// No description provided for @playground.
  ///
  /// In en, this message translates to:
  /// **'Playground'**
  String get playground;

  /// No description provided for @playVideo.
  ///
  /// In en, this message translates to:
  /// **'Play video'**
  String get playVideo;

  /// No description provided for @pleaseAddYourSignatureFirst.
  ///
  /// In en, this message translates to:
  /// **'Please add your signature first'**
  String get pleaseAddYourSignatureFirst;

  /// No description provided for @pleaseCheckYourInput.
  ///
  /// In en, this message translates to:
  /// **'Please check your input'**
  String get pleaseCheckYourInput;

  /// No description provided for @pleaseSelectAItem.
  ///
  /// In en, this message translates to:
  /// **'Please select a {item}'**
  String pleaseSelectAItem(Object item);

  /// No description provided for @plumbing.
  ///
  /// In en, this message translates to:
  /// **'Plumbing'**
  String get plumbing;

  /// No description provided for @pointAtASurfaceWithMoreDetail.
  ///
  /// In en, this message translates to:
  /// **'Point at a surface with more detail'**
  String get pointAtASurfaceWithMoreDetail;

  /// No description provided for @pointYourCameraAtAQrCode.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at a QR code'**
  String get pointYourCameraAtAQrCode;

  /// No description provided for @pointYourCameraAtTheImage.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at the image'**
  String get pointYourCameraAtTheImage;

  /// No description provided for @policies.
  ///
  /// In en, this message translates to:
  /// **'Policies'**
  String get policies;

  /// No description provided for @postalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get postalCode;

  /// No description provided for @posts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get posts;

  /// No description provided for @prayerRoom.
  ///
  /// In en, this message translates to:
  /// **'Prayer room'**
  String get prayerRoom;

  /// No description provided for @precise.
  ///
  /// In en, this message translates to:
  /// **'Precise'**
  String get precise;

  /// No description provided for @preparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get preparing;

  /// No description provided for @presale.
  ///
  /// In en, this message translates to:
  /// **'Presale'**
  String get presale;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @previousItem.
  ///
  /// In en, this message translates to:
  /// **'Previous {item}'**
  String previousItem(Object item);

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @pricePerItem.
  ///
  /// In en, this message translates to:
  /// **'Price per {item}'**
  String pricePerItem(Object item);

  /// No description provided for @print.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get print;

  /// No description provided for @privatePool.
  ///
  /// In en, this message translates to:
  /// **'Private pool'**
  String get privatePool;

  /// No description provided for @prize.
  ///
  /// In en, this message translates to:
  /// **'Prize'**
  String get prize;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processing;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @programs.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programs;

  /// No description provided for @projectDeed.
  ///
  /// In en, this message translates to:
  /// **'Project deed'**
  String get projectDeed;

  /// No description provided for @propertyManagement.
  ///
  /// In en, this message translates to:
  /// **'Property management'**
  String get propertyManagement;

  /// No description provided for @propertyTax.
  ///
  /// In en, this message translates to:
  /// **'Property tax'**
  String get propertyTax;

  /// No description provided for @propertyType.
  ///
  /// In en, this message translates to:
  /// **'Property type'**
  String get propertyType;

  /// No description provided for @province.
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get province;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get published;

  /// No description provided for @purchase.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchase;

  /// No description provided for @qrScansToday.
  ///
  /// In en, this message translates to:
  /// **'QR scans today'**
  String get qrScansToday;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @quarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get quarterly;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// No description provided for @queue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get queue;

  /// No description provided for @quote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get quote;

  /// No description provided for @read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// No description provided for @readingMode.
  ///
  /// In en, this message translates to:
  /// **'Reading mode'**
  String get readingMode;

  /// No description provided for @readingTime.
  ///
  /// In en, this message translates to:
  /// **'Reading Time'**
  String get readingTime;

  /// No description provided for @readyMixConcrete.
  ///
  /// In en, this message translates to:
  /// **'Ready-mix concrete'**
  String get readyMixConcrete;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @rebar.
  ///
  /// In en, this message translates to:
  /// **'Rebar'**
  String get rebar;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @receptionAroundTheClock.
  ///
  /// In en, this message translates to:
  /// **'Reception around the clock'**
  String get receptionAroundTheClock;

  /// No description provided for @record.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get record;

  /// No description provided for @recordAgain.
  ///
  /// In en, this message translates to:
  /// **'Record again'**
  String get recordAgain;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recording;

  /// No description provided for @rectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get rectangle;

  /// No description provided for @redact.
  ///
  /// In en, this message translates to:
  /// **'Redact'**
  String get redact;

  /// No description provided for @redo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get redo;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @refundAmount.
  ///
  /// In en, this message translates to:
  /// **'Refund amount'**
  String get refundAmount;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @registerANewSubscription.
  ///
  /// In en, this message translates to:
  /// **'Register a new subscription'**
  String get registerANewSubscription;

  /// No description provided for @registrationDate.
  ///
  /// In en, this message translates to:
  /// **'Registration Date'**
  String get registrationDate;

  /// No description provided for @registrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration Number'**
  String get registrationNumber;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @rejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Rejection Reason'**
  String get rejectionReason;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @remote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get remote;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @removeBlock.
  ///
  /// In en, this message translates to:
  /// **'Remove Block'**
  String get removeBlock;

  /// No description provided for @removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get removeBookmark;

  /// No description provided for @removeColumn.
  ///
  /// In en, this message translates to:
  /// **'Remove Column'**
  String get removeColumn;

  /// No description provided for @removeFromQueue.
  ///
  /// In en, this message translates to:
  /// **'Remove from queue'**
  String get removeFromQueue;

  /// No description provided for @removeLastPoint.
  ///
  /// In en, this message translates to:
  /// **'Remove last point'**
  String get removeLastPoint;

  /// No description provided for @removesTheHiddenTextPermanently.
  ///
  /// In en, this message translates to:
  /// **'Removes the hidden text permanently'**
  String get removesTheHiddenTextPermanently;

  /// No description provided for @renew.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get renew;

  /// No description provided for @renewContract.
  ///
  /// In en, this message translates to:
  /// **'Renew contract'**
  String get renewContract;

  /// No description provided for @renewSubscription.
  ///
  /// In en, this message translates to:
  /// **'Renew subscription'**
  String get renewSubscription;

  /// No description provided for @renovation.
  ///
  /// In en, this message translates to:
  /// **'Renovation'**
  String get renovation;

  /// No description provided for @rent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get rent;

  /// No description provided for @rental.
  ///
  /// In en, this message translates to:
  /// **'Rental'**
  String get rental;

  /// No description provided for @repeatAll.
  ///
  /// In en, this message translates to:
  /// **'Repeat all'**
  String get repeatAll;

  /// No description provided for @repeatOff.
  ///
  /// In en, this message translates to:
  /// **'Repeat off'**
  String get repeatOff;

  /// No description provided for @repeatOne.
  ///
  /// In en, this message translates to:
  /// **'Repeat one'**
  String get repeatOne;

  /// No description provided for @replaceAll.
  ///
  /// In en, this message translates to:
  /// **'Replace All'**
  String get replaceAll;

  /// No description provided for @replaced.
  ///
  /// In en, this message translates to:
  /// **'Replaced'**
  String get replaced;

  /// No description provided for @replaceWith.
  ///
  /// In en, this message translates to:
  /// **'Replace With'**
  String get replaceWith;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @request.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @requiredDocuments.
  ///
  /// In en, this message translates to:
  /// **'Required documents'**
  String get requiredDocuments;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {time}'**
  String resendCodeIn(Object time);

  /// No description provided for @reservation.
  ///
  /// In en, this message translates to:
  /// **'Reservation'**
  String get reservation;

  /// No description provided for @reservations.
  ///
  /// In en, this message translates to:
  /// **'Reservations'**
  String get reservations;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFilters;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @resident.
  ///
  /// In en, this message translates to:
  /// **'Resident'**
  String get resident;

  /// No description provided for @residents.
  ///
  /// In en, this message translates to:
  /// **'Residents'**
  String get residents;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get resolution;

  /// No description provided for @resort.
  ///
  /// In en, this message translates to:
  /// **'Resort'**
  String get resort;

  /// No description provided for @restaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get restaurant;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @resumeAll.
  ///
  /// In en, this message translates to:
  /// **'Resume all'**
  String get resumeAll;

  /// No description provided for @resumeFrom.
  ///
  /// In en, this message translates to:
  /// **'Resume from {position}'**
  String resumeFrom(Object position);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @returnDate.
  ///
  /// In en, this message translates to:
  /// **'Return Date'**
  String get returnDate;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @rial.
  ///
  /// In en, this message translates to:
  /// **'Rial'**
  String get rial;

  /// No description provided for @richTextEditor.
  ///
  /// In en, this message translates to:
  /// **'Rich Text Editor'**
  String get richTextEditor;

  /// No description provided for @rightToLeft.
  ///
  /// In en, this message translates to:
  /// **'Right to left'**
  String get rightToLeft;

  /// No description provided for @roadsideAssistance.
  ///
  /// In en, this message translates to:
  /// **'Roadside assistance'**
  String get roadsideAssistance;

  /// No description provided for @room.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get room;

  /// No description provided for @roomRevenue.
  ///
  /// In en, this message translates to:
  /// **'Room Revenue'**
  String get roomRevenue;

  /// No description provided for @rooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get rooms;

  /// No description provided for @roomService.
  ///
  /// In en, this message translates to:
  /// **'Room service'**
  String get roomService;

  /// No description provided for @roomView.
  ///
  /// In en, this message translates to:
  /// **'Room view'**
  String get roomView;

  /// No description provided for @rotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotate;

  /// No description provided for @rotateLeft.
  ///
  /// In en, this message translates to:
  /// **'Rotate left'**
  String get rotateLeft;

  /// No description provided for @rotateRight.
  ///
  /// In en, this message translates to:
  /// **'Rotate right'**
  String get rotateRight;

  /// No description provided for @roundedRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rounded rectangle'**
  String get roundedRectangle;

  /// No description provided for @roundNumber.
  ///
  /// In en, this message translates to:
  /// **'Round {number}'**
  String roundNumber(Object number);

  /// No description provided for @roundUpToAFullHour.
  ///
  /// In en, this message translates to:
  /// **'Round up to a full hour'**
  String get roundUpToAFullHour;

  /// No description provided for @rows.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get rows;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get rules;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// No description provided for @sales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get sales;

  /// No description provided for @sand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get sand;

  /// No description provided for @saturation.
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get saturation;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @sauna.
  ///
  /// In en, this message translates to:
  /// **'Sauna'**
  String get sauna;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveAs.
  ///
  /// In en, this message translates to:
  /// **'Save as…'**
  String get saveAs;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Saved successfully'**
  String get savedSuccessfully;

  /// No description provided for @saveItem.
  ///
  /// In en, this message translates to:
  /// **'Save {item}'**
  String saveItem(Object item);

  /// No description provided for @saveSignature.
  ///
  /// In en, this message translates to:
  /// **'Save signature'**
  String get saveSignature;

  /// No description provided for @saveTo.
  ///
  /// In en, this message translates to:
  /// **'Save to'**
  String get saveTo;

  /// No description provided for @scanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan Barcode'**
  String get scanBarcode;

  /// No description provided for @scanFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Scan from Gallery'**
  String get scanFromGallery;

  /// No description provided for @screenshot.
  ///
  /// In en, this message translates to:
  /// **'Screenshot'**
  String get screenshot;

  /// No description provided for @screenshotSaved.
  ///
  /// In en, this message translates to:
  /// **'Screenshot saved'**
  String get screenshotSaved;

  /// No description provided for @scrollDownAndTapAddToHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Scroll down and tap \"Add to Home Screen\"'**
  String get scrollDownAndTapAddToHomeScreen;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchAndSelect.
  ///
  /// In en, this message translates to:
  /// **'Search and Select'**
  String get searchAndSelect;

  /// No description provided for @searchCountryCodeOrDialCode.
  ///
  /// In en, this message translates to:
  /// **'Search country, code, or dial code'**
  String get searchCountryCodeOrDialCode;

  /// No description provided for @seaView.
  ///
  /// In en, this message translates to:
  /// **'Sea view'**
  String get seaView;

  /// No description provided for @secureConnectionToTheCardReaderFailed.
  ///
  /// In en, this message translates to:
  /// **'Secure connection to the card reader failed'**
  String get secureConnectionToTheCardReaderFailed;

  /// No description provided for @secureConnectionToTheServerFailed.
  ///
  /// In en, this message translates to:
  /// **'Secure connection to the server failed'**
  String get secureConnectionToTheServerFailed;

  /// No description provided for @securityCameras.
  ///
  /// In en, this message translates to:
  /// **'Security cameras'**
  String get securityCameras;

  /// No description provided for @securityGuard.
  ///
  /// In en, this message translates to:
  /// **'Security guard'**
  String get securityGuard;

  /// No description provided for @seekBackward.
  ///
  /// In en, this message translates to:
  /// **'Seek backward'**
  String get seekBackward;

  /// No description provided for @seekForward.
  ///
  /// In en, this message translates to:
  /// **'Seek forward'**
  String get seekForward;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @selectAItem.
  ///
  /// In en, this message translates to:
  /// **'Select a {item}'**
  String selectAItem(Object item);

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @selectionAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Highlight accuracy'**
  String get selectionAccuracy;

  /// No description provided for @selectItem.
  ///
  /// In en, this message translates to:
  /// **'Select {item}'**
  String selectItem(Object item);

  /// No description provided for @sellGold.
  ///
  /// In en, this message translates to:
  /// **'Sell gold'**
  String get sellGold;

  /// No description provided for @sellingPrice.
  ///
  /// In en, this message translates to:
  /// **'Selling price'**
  String get sellingPrice;

  /// No description provided for @semiPro.
  ///
  /// In en, this message translates to:
  /// **'Semi-pro'**
  String get semiPro;

  /// No description provided for @semiProLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Competes in official tournaments'**
  String get semiProLevelDescription;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @sendItem.
  ///
  /// In en, this message translates to:
  /// **'Send {item}'**
  String sendItem(Object item);

  /// No description provided for @sentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to {mobile}'**
  String sentTo(Object mobile);

  /// No description provided for @sepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get sepia;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @serial.
  ///
  /// In en, this message translates to:
  /// **'Serial'**
  String get serial;

  /// No description provided for @serverAddressCouldNotBeFound.
  ///
  /// In en, this message translates to:
  /// **'Server address could not be found'**
  String get serverAddressCouldNotBeFound;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get serverError;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @setAsCover.
  ///
  /// In en, this message translates to:
  /// **'Set as cover'**
  String get setAsCover;

  /// No description provided for @setPointA.
  ///
  /// In en, this message translates to:
  /// **'Set point A'**
  String get setPointA;

  /// No description provided for @setPointB.
  ///
  /// In en, this message translates to:
  /// **'Set point B'**
  String get setPointB;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settleContract.
  ///
  /// In en, this message translates to:
  /// **'Settle and check out'**
  String get settleContract;

  /// No description provided for @settled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settled;

  /// No description provided for @shapes.
  ///
  /// In en, this message translates to:
  /// **'Shapes'**
  String get shapes;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @sharedKitchen.
  ///
  /// In en, this message translates to:
  /// **'Shared kitchen'**
  String get sharedKitchen;

  /// No description provided for @sharedParts.
  ///
  /// In en, this message translates to:
  /// **'Shared parts'**
  String get sharedParts;

  /// No description provided for @sharedPool.
  ///
  /// In en, this message translates to:
  /// **'Shared pool'**
  String get sharedPool;

  /// No description provided for @shift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shift;

  /// No description provided for @shiftRevenue.
  ///
  /// In en, this message translates to:
  /// **'Shift revenue'**
  String get shiftRevenue;

  /// No description provided for @shifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get shifts;

  /// No description provided for @shiftStarted.
  ///
  /// In en, this message translates to:
  /// **'Shift started'**
  String get shiftStarted;

  /// No description provided for @shortIntroduction.
  ///
  /// In en, this message translates to:
  /// **'Short Introduction'**
  String get shortIntroduction;

  /// No description provided for @shortStay.
  ///
  /// In en, this message translates to:
  /// **'Short stay'**
  String get shortStay;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @showFor.
  ///
  /// In en, this message translates to:
  /// **'Show on video for'**
  String get showFor;

  /// No description provided for @showInFolder.
  ///
  /// In en, this message translates to:
  /// **'Show in folder'**
  String get showInFolder;

  /// No description provided for @showItem.
  ///
  /// In en, this message translates to:
  /// **'Show {item}'**
  String showItem(Object item);

  /// No description provided for @shuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shuffle;

  /// No description provided for @shuttleService.
  ///
  /// In en, this message translates to:
  /// **'Shuttle service'**
  String get shuttleService;

  /// No description provided for @signInOrSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign in or sign up'**
  String get signInOrSignUp;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Sign in with mobile number'**
  String get signInWithMobileNumber;

  /// No description provided for @signInWithYourPhoneNumberNoPasswordNeeded.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your phone number no password needed'**
  String get signInWithYourPhoneNumberNoPasswordNeeded;

  /// No description provided for @simCardNumber.
  ///
  /// In en, this message translates to:
  /// **'SIM Card Number'**
  String get simCardNumber;

  /// No description provided for @simCardSerial.
  ///
  /// In en, this message translates to:
  /// **'SIM Card Serial'**
  String get simCardSerial;

  /// No description provided for @simultaneousDownloads.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous downloads'**
  String get simultaneousDownloads;

  /// No description provided for @singlePage.
  ///
  /// In en, this message translates to:
  /// **'Single page'**
  String get singlePage;

  /// No description provided for @siteManagement.
  ///
  /// In en, this message translates to:
  /// **'Site management'**
  String get siteManagement;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @skipThisVersion.
  ///
  /// In en, this message translates to:
  /// **'Skip this version'**
  String get skipThisVersion;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get sleepTimer;

  /// No description provided for @slotLength.
  ///
  /// In en, this message translates to:
  /// **'Slot length'**
  String get slotLength;

  /// No description provided for @slowDownYouAreMovingTooFast.
  ///
  /// In en, this message translates to:
  /// **'Slow down, you are moving too fast'**
  String get slowDownYouAreMovingTooFast;

  /// No description provided for @snooker.
  ///
  /// In en, this message translates to:
  /// **'Snooker'**
  String get snooker;

  /// No description provided for @solarPanels.
  ///
  /// In en, this message translates to:
  /// **'Solar panels'**
  String get solarPanels;

  /// No description provided for @solidFill.
  ///
  /// In en, this message translates to:
  /// **'Solid fill'**
  String get solidFill;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @south.
  ///
  /// In en, this message translates to:
  /// **'South'**
  String get south;

  /// No description provided for @spa.
  ///
  /// In en, this message translates to:
  /// **'Spa'**
  String get spa;

  /// No description provided for @specialPlates.
  ///
  /// In en, this message translates to:
  /// **'Special plates'**
  String get specialPlates;

  /// No description provided for @specs.
  ///
  /// In en, this message translates to:
  /// **'Specs'**
  String get specs;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @speedLimit.
  ///
  /// In en, this message translates to:
  /// **'Speed limit'**
  String get speedLimit;

  /// No description provided for @split.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get split;

  /// No description provided for @sport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get sport;

  /// No description provided for @sports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get sports;

  /// No description provided for @spotNumber.
  ///
  /// In en, this message translates to:
  /// **'Spot number'**
  String get spotNumber;

  /// No description provided for @spread.
  ///
  /// In en, this message translates to:
  /// **'Page layout'**
  String get spread;

  /// No description provided for @square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get square;

  /// No description provided for @squash.
  ///
  /// In en, this message translates to:
  /// **'Squash'**
  String get squash;

  /// No description provided for @squiggly.
  ///
  /// In en, this message translates to:
  /// **'Squiggly'**
  String get squiggly;

  /// No description provided for @staff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staff;

  /// No description provided for @stampDuty.
  ///
  /// In en, this message translates to:
  /// **'Stamp duty'**
  String get stampDuty;

  /// No description provided for @stars.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get stars;

  /// No description provided for @startAr.
  ///
  /// In en, this message translates to:
  /// **'Start AR'**
  String get startAr;

  /// No description provided for @startCapture.
  ///
  /// In en, this message translates to:
  /// **'Start capture'**
  String get startCapture;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @steel.
  ///
  /// In en, this message translates to:
  /// **'Steel'**
  String get steel;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOf(String step, String total);

  /// No description provided for @stock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @storageCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get storageCache;

  /// No description provided for @storageManager.
  ///
  /// In en, this message translates to:
  /// **'Storage Manager'**
  String get storageManager;

  /// No description provided for @storageRoom.
  ///
  /// In en, this message translates to:
  /// **'Storage room'**
  String get storageRoom;

  /// No description provided for @storageSupport.
  ///
  /// In en, this message translates to:
  /// **'App data'**
  String get storageSupport;

  /// No description provided for @storageTemp.
  ///
  /// In en, this message translates to:
  /// **'Temporary'**
  String get storageTemp;

  /// No description provided for @storageVault.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get storageVault;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @storeAddress.
  ///
  /// In en, this message translates to:
  /// **'Store Address'**
  String get storeAddress;

  /// No description provided for @storePhone.
  ///
  /// In en, this message translates to:
  /// **'Store Phone'**
  String get storePhone;

  /// No description provided for @stores.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get stores;

  /// No description provided for @storeType.
  ///
  /// In en, this message translates to:
  /// **'Store Type'**
  String get storeType;

  /// No description provided for @stretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get stretch;

  /// No description provided for @strikethrough.
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get strikethrough;

  /// No description provided for @strokeWidth.
  ///
  /// In en, this message translates to:
  /// **'Stroke width'**
  String get strokeWidth;

  /// No description provided for @students.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// No description provided for @studyRoom.
  ///
  /// In en, this message translates to:
  /// **'Study room'**
  String get studyRoom;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @submitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submitted;

  /// No description provided for @subscript.
  ///
  /// In en, this message translates to:
  /// **'Subscript'**
  String get subscript;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @subscriptionPlans.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans'**
  String get subscriptionPlans;

  /// No description provided for @subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptions;

  /// No description provided for @subscriptionsAndPlans.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions and plans'**
  String get subscriptionsAndPlans;

  /// No description provided for @subtitleDelay.
  ///
  /// In en, this message translates to:
  /// **'Subtitle delay'**
  String get subtitleDelay;

  /// No description provided for @subtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitles;

  /// No description provided for @subtitleSize.
  ///
  /// In en, this message translates to:
  /// **'Subtitle size'**
  String get subtitleSize;

  /// No description provided for @subtitleTrack.
  ///
  /// In en, this message translates to:
  /// **'Subtitle track'**
  String get subtitleTrack;

  /// No description provided for @successful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successful;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @superAdmin.
  ///
  /// In en, this message translates to:
  /// **'Super admin'**
  String get superAdmin;

  /// No description provided for @superscript.
  ///
  /// In en, this message translates to:
  /// **'Superscript'**
  String get superscript;

  /// No description provided for @supervision.
  ///
  /// In en, this message translates to:
  /// **'Supervision'**
  String get supervision;

  /// No description provided for @supervisor.
  ///
  /// In en, this message translates to:
  /// **'Supervisor'**
  String get supervisor;

  /// No description provided for @surface.
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get surface;

  /// No description provided for @surveying.
  ///
  /// In en, this message translates to:
  /// **'Surveying'**
  String get surveying;

  /// No description provided for @switchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch Camera'**
  String get switchCamera;

  /// No description provided for @switchToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Switch to calendar'**
  String get switchToCalendar;

  /// No description provided for @switchToTextInput.
  ///
  /// In en, this message translates to:
  /// **'Switch to text input'**
  String get switchToTextInput;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get syncing;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @table.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get table;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @tapAddInTheTopRightCorner.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Add\" in the top-right corner'**
  String get tapAddInTheTopRightCorner;

  /// No description provided for @tapTheShareButtonInSafarisToolbar.
  ///
  /// In en, this message translates to:
  /// **'Tap the Share button in Safari\'s toolbar'**
  String get tapTheShareButtonInSafarisToolbar;

  /// No description provided for @tapToAddAPoint.
  ///
  /// In en, this message translates to:
  /// **'Tap to add a point'**
  String get tapToAddAPoint;

  /// No description provided for @tapToBrowseYourFiles.
  ///
  /// In en, this message translates to:
  /// **'Tap to browse your files'**
  String get tapToBrowseYourFiles;

  /// No description provided for @tapToPlace.
  ///
  /// In en, this message translates to:
  /// **'Tap to place'**
  String get tapToPlace;

  /// No description provided for @tariff.
  ///
  /// In en, this message translates to:
  /// **'Tariff'**
  String get tariff;

  /// No description provided for @tariffs.
  ///
  /// In en, this message translates to:
  /// **'Tariffs'**
  String get tariffs;

  /// No description provided for @task.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get task;

  /// No description provided for @taxpayerName.
  ///
  /// In en, this message translates to:
  /// **'Taxpayer Name'**
  String get taxpayerName;

  /// No description provided for @teamMember.
  ///
  /// In en, this message translates to:
  /// **'Team member'**
  String get teamMember;

  /// No description provided for @telegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get telegram;

  /// No description provided for @tennis.
  ///
  /// In en, this message translates to:
  /// **'Tennis'**
  String get tennis;

  /// No description provided for @terminals.
  ///
  /// In en, this message translates to:
  /// **'Terminals'**
  String get terminals;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get termsAndConditions;

  /// No description provided for @terraceOrBalcony.
  ///
  /// In en, this message translates to:
  /// **'Terrace or balcony'**
  String get terraceOrBalcony;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get text;

  /// No description provided for @textBox.
  ///
  /// In en, this message translates to:
  /// **'Text box'**
  String get textBox;

  /// No description provided for @thanksForYourReview.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review'**
  String get thanksForYourReview;

  /// No description provided for @theCardReaderCodeIsNotValid.
  ///
  /// In en, this message translates to:
  /// **'The card reader code is not valid'**
  String get theCardReaderCodeIsNotValid;

  /// No description provided for @theCardReaderDidNotRespond.
  ///
  /// In en, this message translates to:
  /// **'The card reader did not respond'**
  String get theCardReaderDidNotRespond;

  /// No description provided for @theCardReaderDisconnected.
  ///
  /// In en, this message translates to:
  /// **'The card reader disconnected'**
  String get theCardReaderDisconnected;

  /// No description provided for @theCardReaderRejectedThisPhonePairAgain.
  ///
  /// In en, this message translates to:
  /// **'The card reader rejected this phone; pair again'**
  String get theCardReaderRejectedThisPhonePairAgain;

  /// No description provided for @theEnteredNationalCodeIsIncorrect.
  ///
  /// In en, this message translates to:
  /// **'The entered national code is incorrect.'**
  String get theEnteredNationalCodeIsIncorrect;

  /// No description provided for @theEnteredVerificationCodeIsIncorrect.
  ///
  /// In en, this message translates to:
  /// **'The entered verification code is incorrect.'**
  String get theEnteredVerificationCodeIsIncorrect;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @thePaymentHasNotBeenConfirmedYet.
  ///
  /// In en, this message translates to:
  /// **'The payment has not been confirmed yet'**
  String get thePaymentHasNotBeenConfirmedYet;

  /// No description provided for @theShiftWasClosed.
  ///
  /// In en, this message translates to:
  /// **'The shift was closed'**
  String get theShiftWasClosed;

  /// No description provided for @theVideoMustBeAtLeast4Seconds.
  ///
  /// In en, this message translates to:
  /// **'The video must be at least 4 seconds'**
  String get theVideoMustBeAtLeast4Seconds;

  /// No description provided for @thickness.
  ///
  /// In en, this message translates to:
  /// **'Thickness'**
  String get thickness;

  /// No description provided for @thisFieldIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'This field is invalid.'**
  String get thisFieldIsInvalid;

  /// No description provided for @thisFieldIsRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get thisFieldIsRequired;

  /// No description provided for @thisLinkIsBlocked.
  ///
  /// In en, this message translates to:
  /// **'This link is blocked'**
  String get thisLinkIsBlocked;

  /// No description provided for @thisPageCouldNotBeRendered.
  ///
  /// In en, this message translates to:
  /// **'This page could not be rendered'**
  String get thisPageCouldNotBeRendered;

  /// No description provided for @thumbnails.
  ///
  /// In en, this message translates to:
  /// **'Thumbnails'**
  String get thumbnails;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @tiles.
  ///
  /// In en, this message translates to:
  /// **'Tiles'**
  String get tiles;

  /// No description provided for @timber.
  ///
  /// In en, this message translates to:
  /// **'Timber'**
  String get timber;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @toman.
  ///
  /// In en, this message translates to:
  /// **'Toman'**
  String get toman;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @topUpWallet.
  ///
  /// In en, this message translates to:
  /// **'Top up wallet'**
  String get topUpWallet;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @totalItem.
  ///
  /// In en, this message translates to:
  /// **'Total {item}'**
  String totalItem(Object item);

  /// No description provided for @totalItems.
  ///
  /// In en, this message translates to:
  /// **'Total items'**
  String get totalItems;

  /// No description provided for @tournaments.
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get tournaments;

  /// No description provided for @trackingCode.
  ///
  /// In en, this message translates to:
  /// **'Tracking code'**
  String get trackingCode;

  /// No description provided for @trackingNumber.
  ///
  /// In en, this message translates to:
  /// **'Tracking Number'**
  String get trackingNumber;

  /// No description provided for @traditionalStay.
  ///
  /// In en, this message translates to:
  /// **'Traditional stay'**
  String get traditionalStay;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionId;

  /// No description provided for @transactionReceipt.
  ///
  /// In en, this message translates to:
  /// **'Transaction receipt'**
  String get transactionReceipt;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @transactionType.
  ///
  /// In en, this message translates to:
  /// **'Transaction type'**
  String get transactionType;

  /// No description provided for @transferFee.
  ///
  /// In en, this message translates to:
  /// **'Transfer fee'**
  String get transferFee;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @turkey.
  ///
  /// In en, this message translates to:
  /// **'Turkey'**
  String get turkey;

  /// No description provided for @turkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get turkish;

  /// No description provided for @twoPages.
  ///
  /// In en, this message translates to:
  /// **'Two pages'**
  String get twoPages;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @tyres.
  ///
  /// In en, this message translates to:
  /// **'Tyres'**
  String get tyres;

  /// No description provided for @unassigned.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get unassigned;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @underfloorHeating.
  ///
  /// In en, this message translates to:
  /// **'Underfloor heating'**
  String get underfloorHeating;

  /// No description provided for @underline.
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get underline;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @unexpectedErrorPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unexpected Error, Please try again'**
  String get unexpectedErrorPleaseTryAgain;

  /// No description provided for @uniqueTaxCode.
  ///
  /// In en, this message translates to:
  /// **'Unique Tax Code'**
  String get uniqueTaxCode;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @unitedArabEmirates.
  ///
  /// In en, this message translates to:
  /// **'United Arab Emirates'**
  String get unitedArabEmirates;

  /// No description provided for @universityWalkMinutes.
  ///
  /// In en, this message translates to:
  /// **'Walk to university (min)'**
  String get universityWalkMinutes;

  /// No description provided for @unknownArtist.
  ///
  /// In en, this message translates to:
  /// **'Unknown artist'**
  String get unknownArtist;

  /// No description provided for @unknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown title'**
  String get unknownTitle;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @unlockControls.
  ///
  /// In en, this message translates to:
  /// **'Unlock controls'**
  String get unlockControls;

  /// No description provided for @unmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmute;

  /// No description provided for @unpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get unpaid;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChanges;

  /// No description provided for @until.
  ///
  /// In en, this message translates to:
  /// **'until'**
  String get until;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailable;

  /// No description provided for @updateAvailableDescription.
  ///
  /// In en, this message translates to:
  /// **'A new version of the app is available. Update to get the latest features and fixes.'**
  String get updateAvailableDescription;

  /// No description provided for @updateRequired.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequired;

  /// No description provided for @updateRequiredDescription.
  ///
  /// In en, this message translates to:
  /// **'This version of the app is no longer supported. Please update to continue.'**
  String get updateRequiredDescription;

  /// No description provided for @url.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get url;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @useThisLocation.
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get useThisLocation;

  /// No description provided for @validUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get validUntil;

  /// No description provided for @valuation.
  ///
  /// In en, this message translates to:
  /// **'Valuation'**
  String get valuation;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @valueAddedTax.
  ///
  /// In en, this message translates to:
  /// **'Value added tax'**
  String get valueAddedTax;

  /// No description provided for @vehicleInspection.
  ///
  /// In en, this message translates to:
  /// **'Vehicle inspection'**
  String get vehicleInspection;

  /// No description provided for @vehicleParts.
  ///
  /// In en, this message translates to:
  /// **'Vehicle parts'**
  String get vehicleParts;

  /// No description provided for @vehicleRepair.
  ///
  /// In en, this message translates to:
  /// **'Vehicle repair'**
  String get vehicleRepair;

  /// No description provided for @vehicleTrade.
  ///
  /// In en, this message translates to:
  /// **'Vehicle trade'**
  String get vehicleTrade;

  /// No description provided for @vehicleTransport.
  ///
  /// In en, this message translates to:
  /// **'Vehicle transport'**
  String get vehicleTransport;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get vehicleType;

  /// No description provided for @venue.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get venue;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @verifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying'**
  String get verifying;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @videoFilters.
  ///
  /// In en, this message translates to:
  /// **'Video filters'**
  String get videoFilters;

  /// No description provided for @videoNotes.
  ///
  /// In en, this message translates to:
  /// **'Video notes'**
  String get videoNotes;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videos;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @viewInAr.
  ///
  /// In en, this message translates to:
  /// **'View in AR'**
  String get viewInAr;

  /// No description provided for @viewInYourSpace.
  ///
  /// In en, this message translates to:
  /// **'View in your space'**
  String get viewInYourSpace;

  /// No description provided for @viewItem.
  ///
  /// In en, this message translates to:
  /// **'View {item}'**
  String viewItem(Object item);

  /// No description provided for @villa.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get villa;

  /// No description provided for @virtualizer.
  ///
  /// In en, this message translates to:
  /// **'Virtualizer'**
  String get virtualizer;

  /// No description provided for @visaSponsor.
  ///
  /// In en, this message translates to:
  /// **'Visa sponsor'**
  String get visaSponsor;

  /// No description provided for @visible.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get visible;

  /// No description provided for @visitingHours.
  ///
  /// In en, this message translates to:
  /// **'Visiting hours'**
  String get visitingHours;

  /// No description provided for @visitorName.
  ///
  /// In en, this message translates to:
  /// **'Visitor Name'**
  String get visitorName;

  /// No description provided for @visitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit website'**
  String get visitWebsite;

  /// No description provided for @waitingForLocation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for location'**
  String get waitingForLocation;

  /// No description provided for @waitingForNetwork.
  ///
  /// In en, this message translates to:
  /// **'Waiting for network'**
  String get waitingForNetwork;

  /// No description provided for @waitingForWifi.
  ///
  /// In en, this message translates to:
  /// **'Waiting for wifi'**
  String get waitingForWifi;

  /// No description provided for @walkMinutes.
  ///
  /// In en, this message translates to:
  /// **'Time (min)'**
  String get walkMinutes;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @warehouse.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get warehouse;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @watermark.
  ///
  /// In en, this message translates to:
  /// **'Watermark'**
  String get watermark;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @west.
  ///
  /// In en, this message translates to:
  /// **'West'**
  String get west;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNew;

  /// No description provided for @wheelchairAccess.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair access'**
  String get wheelchairAccess;

  /// No description provided for @when.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get when;

  /// No description provided for @where.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get where;

  /// No description provided for @whiteFill.
  ///
  /// In en, this message translates to:
  /// **'White fill (cover)'**
  String get whiteFill;

  /// No description provided for @wiFi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wiFi;

  /// No description provided for @wifiOnly.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only'**
  String get wifiOnly;

  /// No description provided for @womenOnly.
  ///
  /// In en, this message translates to:
  /// **'Women only'**
  String get womenOnly;

  /// No description provided for @words.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get words;

  /// No description provided for @wordSpacing.
  ///
  /// In en, this message translates to:
  /// **'Word spacing'**
  String get wordSpacing;

  /// No description provided for @workingHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get workingHours;

  /// No description provided for @workPermitRequired.
  ///
  /// In en, this message translates to:
  /// **'Work permit required'**
  String get workPermitRequired;

  /// No description provided for @writeAReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeAReview;

  /// No description provided for @writeSomething.
  ///
  /// In en, this message translates to:
  /// **'Write something...'**
  String get writeSomething;

  /// No description provided for @writeYourNote.
  ///
  /// In en, this message translates to:
  /// **'Write your note…'**
  String get writeYourNote;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @youAreOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get youAreOffline;

  /// No description provided for @youHaveNoReservationsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no reservations yet'**
  String get youHaveNoReservationsYet;

  /// No description provided for @youHaveNotRegisteredAnyItemsYet.
  ///
  /// In en, this message translates to:
  /// **'You have not registered any {items} yet'**
  String youHaveNotRegisteredAnyItemsYet(Object items);

  /// No description provided for @youHaveNotSubmittedAnyTaxpayerRequestYet.
  ///
  /// In en, this message translates to:
  /// **'You have not submitted any taxpayer request yet.'**
  String get youHaveNotSubmittedAnyTaxpayerRequestYet;

  /// No description provided for @yourItem.
  ///
  /// In en, this message translates to:
  /// **'Your {item}'**
  String yourItem(Object item);

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get yourLocation;

  /// No description provided for @yourMobileNumberWasVerifiedAndYouAreSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Your mobile number was verified and you are signed in.'**
  String get yourMobileNumberWasVerifiedAndYouAreSignedIn;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yourRating;

  /// No description provided for @yourSessionHasExpiredPleaseSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get yourSessionHasExpiredPleaseSignInAgain;

  /// No description provided for @yourSubscriptionEndsSoon.
  ///
  /// In en, this message translates to:
  /// **'Your subscription ends soon'**
  String get yourSubscriptionEndsSoon;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get aboutUs;

  /// No description provided for @abracadabra.
  ///
  /// In en, this message translates to:
  /// **'Abracadabra!'**
  String get abracadabra;

  /// No description provided for @aCalmAndArtisticMobileWallpaperAbout.
  ///
  /// In en, this message translates to:
  /// **'A calm and artistic mobile wallpaper about '**
  String get aCalmAndArtisticMobileWallpaperAbout;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get accountSettings;

  /// No description provided for @aCheerfulUpbeatSummerPopSongAbout.
  ///
  /// In en, this message translates to:
  /// **'A cheerful, upbeat summer pop song about '**
  String get aCheerfulUpbeatSummerPopSongAbout;

  /// No description provided for @actionPlease.
  ///
  /// In en, this message translates to:
  /// **'Action please!'**
  String get actionPlease;

  /// No description provided for @activeSessions.
  ///
  /// In en, this message translates to:
  /// **'Active sessions'**
  String get activeSessions;

  /// No description provided for @addAFile.
  ///
  /// In en, this message translates to:
  /// **'Add a file'**
  String get addAFile;

  /// No description provided for @addGentleNaturalMotionToThisImage.
  ///
  /// In en, this message translates to:
  /// **'Add gentle, natural motion to this image: '**
  String get addGentleNaturalMotionToThisImage;

  /// No description provided for @addingAudio.
  ///
  /// In en, this message translates to:
  /// **'Adding audio'**
  String get addingAudio;

  /// No description provided for @advertisingAndMarketing.
  ///
  /// In en, this message translates to:
  /// **'Advertising and marketing'**
  String get advertisingAndMarketing;

  /// No description provided for @advertisingMusic.
  ///
  /// In en, this message translates to:
  /// **'Advertising music'**
  String get advertisingMusic;

  /// No description provided for @afterTheFirstPurchaseYouBothReceiveGiftCredit.
  ///
  /// In en, this message translates to:
  /// **'After the first purchase, you both receive gift credit.'**
  String get afterTheFirstPurchaseYouBothReceiveGiftCredit;

  /// No description provided for @allOfYourCreationsInOnePlace.
  ///
  /// In en, this message translates to:
  /// **'All of your creations in one place'**
  String get allOfYourCreationsInOnePlace;

  /// No description provided for @aMasterpiece.
  ///
  /// In en, this message translates to:
  /// **'A masterpiece!'**
  String get aMasterpiece;

  /// No description provided for @aMinimalistPromotionalPosterFor.
  ///
  /// In en, this message translates to:
  /// **'A minimalist promotional poster for '**
  String get aMinimalistPromotionalPosterFor;

  /// No description provided for @aMinimalModernLogoFor.
  ///
  /// In en, this message translates to:
  /// **'A minimal modern logo for '**
  String get aMinimalModernLogoFor;

  /// No description provided for @anEnergeticVerticalStoryAbout.
  ///
  /// In en, this message translates to:
  /// **'An energetic vertical story about '**
  String get anEnergeticVerticalStoryAbout;

  /// No description provided for @aProfessionalProductPhotoAgainstAPlainBackgroundWithSoftStudioLight.
  ///
  /// In en, this message translates to:
  /// **'A professional product photo against a plain background with soft studio light: '**
  String get aProfessionalProductPhotoAgainstAPlainBackgroundWithSoftStudioLight;

  /// No description provided for @aShortCinematicProductAdFor.
  ///
  /// In en, this message translates to:
  /// **'A short cinematic product ad for '**
  String get aShortCinematicProductAdFor;

  /// No description provided for @askAnythingAnIdeaATextOrAQuestion.
  ///
  /// In en, this message translates to:
  /// **'Ask anything: an idea, a text, or a question'**
  String get askAnythingAnIdeaATextOrAQuestion;

  /// No description provided for @askWriteAndCreateImagesAndVideosEverythingStartsHere.
  ///
  /// In en, this message translates to:
  /// **'Ask, write, and create images and videos; everything starts here.'**
  String get askWriteAndCreateImagesAndVideosEverythingStartsHere;

  /// No description provided for @aTextOrAnImageIsEnoughToMakeAShortVideoEvenWithSound.
  ///
  /// In en, this message translates to:
  /// **'A text or an image is enough to make a short video, even with sound.'**
  String get aTextOrAnImageIsEnoughToMakeAShortVideoEvenWithSound;

  /// No description provided for @aTraditionalIranianPieceWithSetarAndTombakIn.
  ///
  /// In en, this message translates to:
  /// **'A traditional Iranian piece with setar and tombak in '**
  String get aTraditionalIranianPieceWithSetarAndTombakIn;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get automatic;

  /// No description provided for @automaticLyrics.
  ///
  /// In en, this message translates to:
  /// **'Automatic lyrics'**
  String get automaticLyrics;

  /// No description provided for @automaticSinger.
  ///
  /// In en, this message translates to:
  /// **'Automatic singer'**
  String get automaticSinger;

  /// No description provided for @aWideWebsiteBannerAbout.
  ///
  /// In en, this message translates to:
  /// **'A wide website banner about '**
  String get aWideWebsiteBannerAbout;

  /// No description provided for @aWink.
  ///
  /// In en, this message translates to:
  /// **'A wink!'**
  String get aWink;

  /// No description provided for @backToAllModels.
  ///
  /// In en, this message translates to:
  /// **'Back to all models'**
  String get backToAllModels;

  /// No description provided for @backToGallery.
  ///
  /// In en, this message translates to:
  /// **'Back to gallery'**
  String get backToGallery;

  /// No description provided for @billingInformation.
  ///
  /// In en, this message translates to:
  /// **'Billing information'**
  String get billingInformation;

  /// No description provided for @buyCredit.
  ///
  /// In en, this message translates to:
  /// **'Buy credit'**
  String get buyCredit;

  /// No description provided for @bySigningInYouAcceptIhooshs.
  ///
  /// In en, this message translates to:
  /// **'By signing in, you accept ihoosh’s {terms} and {privacy}.'**
  String bySigningInYouAcceptIhooshs(String terms, String privacy);

  /// No description provided for @calmLofiMusicForFocusAndStudyWithPianoAndRainSounds.
  ///
  /// In en, this message translates to:
  /// **'Calm lo-fi music for focus and study with piano and rain sounds'**
  String get calmLofiMusicForFocusAndStudyWithPianoAndRainSounds;

  /// No description provided for @cancelGeneration.
  ///
  /// In en, this message translates to:
  /// **'Cancel generation'**
  String get cancelGeneration;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @changeTheModel.
  ///
  /// In en, this message translates to:
  /// **'Change the model'**
  String get changeTheModel;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @chatAndWriting.
  ///
  /// In en, this message translates to:
  /// **'Chat and writing'**
  String get chatAndWriting;

  /// No description provided for @chatImagesVideoAndMusicAllInOnePlace.
  ///
  /// In en, this message translates to:
  /// **'Chat, images, video and music, all in one place'**
  String get chatImagesVideoAndMusicAllInOnePlace;

  /// No description provided for @chatProjectsAndMore.
  ///
  /// In en, this message translates to:
  /// **'Chat, projects and more'**
  String get chatProjectsAndMore;

  /// No description provided for @chats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chats;

  /// No description provided for @chatWithIhooshOrganizeYourWorkIntoProjectsAndKeepEverythingSaved.
  ///
  /// In en, this message translates to:
  /// **'Chat with ihoosh, organize your work into projects and keep everything saved.'**
  String get chatWithIhooshOrganizeYourWorkIntoProjectsAndKeepEverythingSaved;

  /// No description provided for @chooseAnExampleToFillInItsPromptModelAndSettings.
  ///
  /// In en, this message translates to:
  /// **'Choose an example to fill in its prompt, model and settings'**
  String get chooseAnExampleToFillInItsPromptModelAndSettings;

  /// No description provided for @chooseFromYourDevice.
  ///
  /// In en, this message translates to:
  /// **'Choose from your device'**
  String get chooseFromYourDevice;

  /// No description provided for @chooseTheModel.
  ///
  /// In en, this message translates to:
  /// **'Choose the model'**
  String get chooseTheModel;

  /// No description provided for @cinematicInstrumental.
  ///
  /// In en, this message translates to:
  /// **'Cinematic instrumental'**
  String get cinematicInstrumental;

  /// No description provided for @combo.
  ///
  /// In en, this message translates to:
  /// **'Combo'**
  String get combo;

  /// No description provided for @continueTheVideo.
  ///
  /// In en, this message translates to:
  /// **'Continue the video'**
  String get continueTheVideo;

  /// No description provided for @costOfThisGeneration.
  ///
  /// In en, this message translates to:
  /// **'Cost of this generation'**
  String get costOfThisGeneration;

  /// No description provided for @createAnImage.
  ///
  /// In en, this message translates to:
  /// **'Create an image'**
  String get createAnImage;

  /// No description provided for @createAnythingYouImagineWithOneSentence.
  ///
  /// In en, this message translates to:
  /// **'Create anything you imagine with one sentence'**
  String get createAnythingYouImagineWithOneSentence;

  /// No description provided for @createASong.
  ///
  /// In en, this message translates to:
  /// **'Create a song'**
  String get createASong;

  /// No description provided for @createAVideo.
  ///
  /// In en, this message translates to:
  /// **'Create a video'**
  String get createAVideo;

  /// No description provided for @createAVideoForTheSong.
  ///
  /// In en, this message translates to:
  /// **'Create a video for the song'**
  String get createAVideoForTheSong;

  /// No description provided for @createAVideoFromThisImage.
  ///
  /// In en, this message translates to:
  /// **'Create a video from this image'**
  String get createAVideoFromThisImage;

  /// No description provided for @createdOn.
  ///
  /// In en, this message translates to:
  /// **'Created on'**
  String get createdOn;

  /// No description provided for @createImages.
  ///
  /// In en, this message translates to:
  /// **'Create images'**
  String get createImages;

  /// No description provided for @createImagesVideosAndMusicJustDescribeWhatYouWant.
  ///
  /// In en, this message translates to:
  /// **'Create images, videos and music; just describe what you want.'**
  String get createImagesVideosAndMusicJustDescribeWhatYouWant;

  /// No description provided for @createSongs.
  ///
  /// In en, this message translates to:
  /// **'Create songs'**
  String get createSongs;

  /// No description provided for @createVideos.
  ///
  /// In en, this message translates to:
  /// **'Create videos'**
  String get createVideos;

  /// No description provided for @createWithOneSentence.
  ///
  /// In en, this message translates to:
  /// **'Create with one sentence'**
  String get createWithOneSentence;

  /// No description provided for @createYourFirstImageVideoOrSongAndItWillBeSavedHere.
  ///
  /// In en, this message translates to:
  /// **'Create your first image, video, or song and it will be saved here.'**
  String get createYourFirstImageVideoOrSongAndItWillBeSavedHere;

  /// No description provided for @creatingTheFrames.
  ///
  /// In en, this message translates to:
  /// **'Creating the frames'**
  String get creatingTheFrames;

  /// No description provided for @creatingTheImages.
  ///
  /// In en, this message translates to:
  /// **'Creating the images…'**
  String get creatingTheImages;

  /// No description provided for @creatingTheSong.
  ///
  /// In en, this message translates to:
  /// **'Creating the song…'**
  String get creatingTheSong;

  /// No description provided for @creations.
  ///
  /// In en, this message translates to:
  /// **'Creations'**
  String get creations;

  /// No description provided for @creditAndPayments.
  ///
  /// In en, this message translates to:
  /// **'Credit and payments'**
  String get creditAndPayments;

  /// No description provided for @creditPackages.
  ///
  /// In en, this message translates to:
  /// **'Credit packages'**
  String get creditPackages;

  /// No description provided for @credits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get credits;

  /// No description provided for @cutThatWasGreat.
  ///
  /// In en, this message translates to:
  /// **'Cut! That was great!'**
  String get cutThatWasGreat;

  /// No description provided for @dataAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Data analysis'**
  String get dataAnalysis;

  /// No description provided for @deepThinking.
  ///
  /// In en, this message translates to:
  /// **'Deep thinking'**
  String get deepThinking;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deletingTheAccountPermanentlyRemovesYourChatsGalleryAndRemainingCredit.
  ///
  /// In en, this message translates to:
  /// **'Deleting the account permanently removes your chats, gallery, and remaining credit.'**
  String get deletingTheAccountPermanentlyRemovesYourChatsGalleryAndRemainingCredit;

  /// No description provided for @describeTheImageYouWant.
  ///
  /// In en, this message translates to:
  /// **'Describe the image you want'**
  String get describeTheImageYouWant;

  /// No description provided for @describeTheSongYouWant.
  ///
  /// In en, this message translates to:
  /// **'Describe the song you want'**
  String get describeTheSongYouWant;

  /// No description provided for @describeTheVideoYouWant.
  ///
  /// In en, this message translates to:
  /// **'Describe the video you want'**
  String get describeTheVideoYouWant;

  /// No description provided for @describeWhatYouWant.
  ///
  /// In en, this message translates to:
  /// **'Describe what you want'**
  String get describeWhatYouWant;

  /// No description provided for @devicesLastSignIn.
  ///
  /// In en, this message translates to:
  /// **'{count} devices · last sign-in {date}'**
  String devicesLastSignIn(String count, String date);

  /// No description provided for @didntReceiveTheText.
  ///
  /// In en, this message translates to:
  /// **'Didn’t receive the text?'**
  String get didntReceiveTheText;

  /// No description provided for @djI.
  ///
  /// In en, this message translates to:
  /// **'DJ i!'**
  String get djI;

  /// No description provided for @downloadImage.
  ///
  /// In en, this message translates to:
  /// **'Download image'**
  String get downloadImage;

  /// No description provided for @downloadInvoice.
  ///
  /// In en, this message translates to:
  /// **'Download invoice'**
  String get downloadInvoice;

  /// No description provided for @downloadMp3.
  ///
  /// In en, this message translates to:
  /// **'Download MP3'**
  String get downloadMp3;

  /// No description provided for @downloadMp4.
  ///
  /// In en, this message translates to:
  /// **'Download MP4'**
  String get downloadMp4;

  /// No description provided for @downloadWav.
  ///
  /// In en, this message translates to:
  /// **'Download WAV'**
  String get downloadWav;

  /// No description provided for @drawingTheImages.
  ///
  /// In en, this message translates to:
  /// **'Drawing the images'**
  String get drawingTheImages;

  /// No description provided for @editThePrompt.
  ///
  /// In en, this message translates to:
  /// **'Edit the prompt'**
  String get editThePrompt;

  /// No description provided for @editWithAPrompt.
  ///
  /// In en, this message translates to:
  /// **'Edit with a prompt'**
  String get editWithAPrompt;

  /// No description provided for @emailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get emailOptional;

  /// No description provided for @endFrame.
  ///
  /// In en, this message translates to:
  /// **'End frame'**
  String get endFrame;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter verification code'**
  String get enterVerificationCode;

  /// No description provided for @epicCinematicMusicWithStringsAndBigDrums.
  ///
  /// In en, this message translates to:
  /// **'Epic cinematic music with strings and big drums'**
  String get epicCinematicMusicWithStringsAndBigDrums;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @femaleSinger.
  ///
  /// In en, this message translates to:
  /// **'Female singer'**
  String get femaleSinger;

  /// No description provided for @filterByMaker.
  ///
  /// In en, this message translates to:
  /// **'Filter by maker'**
  String get filterByMaker;

  /// No description provided for @finalizing.
  ///
  /// In en, this message translates to:
  /// **'Finalizing'**
  String get finalizing;

  /// No description provided for @firstCreateAnImageAVideoOrASong.
  ///
  /// In en, this message translates to:
  /// **'First create an image, a video or a song so it’s saved here and you can come back whenever you want.'**
  String get firstCreateAnImageAVideoOrASong;

  /// No description provided for @forExampleAli.
  ///
  /// In en, this message translates to:
  /// **'For example, Ali'**
  String get forExampleAli;

  /// No description provided for @forExampleAlwaysAnswerShortlyAndInSimpleLanguage.
  ///
  /// In en, this message translates to:
  /// **'For example: always answer shortly and in simple language.'**
  String get forExampleAlwaysAnswerShortlyAndInSimpleLanguage;

  /// No description provided for @forTheBrandLaunchSuggestAShortSloganAndALogo.
  ///
  /// In en, this message translates to:
  /// **'For the brand launch, suggest a short slogan and a logo.'**
  String get forTheBrandLaunchSuggestAShortSloganAndALogo;

  /// No description provided for @fresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get fresh;

  /// No description provided for @fromALogoAndAPosterToAProductPhotoWeTurnWhatYouHaveInMindIntoAnImage.
  ///
  /// In en, this message translates to:
  /// **'From a logo and a poster to a product photo, we turn what you have in mind into an image.'**
  String get fromALogoAndAPosterToAProductPhotoWeTurnWhatYouHaveInMindIntoAnImage;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @gb.
  ///
  /// In en, this message translates to:
  /// **'GB'**
  String get gb;

  /// No description provided for @generating.
  ///
  /// In en, this message translates to:
  /// **'Generating'**
  String get generating;

  /// No description provided for @generationFailed.
  ///
  /// In en, this message translates to:
  /// **'Generation failed'**
  String get generationFailed;

  /// No description provided for @getATextOrANotificationWhenALongGenerationFinishes.
  ///
  /// In en, this message translates to:
  /// **'Get a text or a notification when a long generation finishes.'**
  String get getATextOrANotificationWhenALongGenerationFinishes;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @getTheCodeByVoiceCall.
  ///
  /// In en, this message translates to:
  /// **'Get the code by voice call'**
  String get getTheCodeByVoiceCall;

  /// No description provided for @giftCredits.
  ///
  /// In en, this message translates to:
  /// **'{amount} gift credits'**
  String giftCredits(String amount);

  /// No description provided for @giftCreditsReceived.
  ///
  /// In en, this message translates to:
  /// **'Gift credits received'**
  String get giftCreditsReceived;

  /// No description provided for @giftCreditsToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Gift credits to get started'**
  String get giftCreditsToGetStarted;

  /// No description provided for @goodEveningWhatShouldWeMakeToday.
  ///
  /// In en, this message translates to:
  /// **'Good evening, what should we make today?'**
  String get goodEveningWhatShouldWeMakeToday;

  /// No description provided for @goodMorningWhatShouldWeMakeToday.
  ///
  /// In en, this message translates to:
  /// **'Good morning, what should we make today?'**
  String get goodMorningWhatShouldWeMakeToday;

  /// No description provided for @goodNoonWhatShouldWeMakeToday.
  ///
  /// In en, this message translates to:
  /// **'Good noon, what should we make today?'**
  String get goodNoonWhatShouldWeMakeToday;

  /// No description provided for @greatIdea.
  ///
  /// In en, this message translates to:
  /// **'Great idea!'**
  String get greatIdea;

  /// No description provided for @hasNotOpenedTheLink.
  ///
  /// In en, this message translates to:
  /// **'Has not opened the link'**
  String get hasNotOpenedTheLink;

  /// No description provided for @haveAGoodNightWhatShouldWeMakeToday.
  ///
  /// In en, this message translates to:
  /// **'Have a good night, what should we make today?'**
  String get haveAGoodNightWhatShouldWeMakeToday;

  /// No description provided for @hiddenChat.
  ///
  /// In en, this message translates to:
  /// **'Hidden chat'**
  String get hiddenChat;

  /// No description provided for @hop.
  ///
  /// In en, this message translates to:
  /// **'Hop!'**
  String get hop;

  /// No description provided for @iGotSquashed.
  ///
  /// In en, this message translates to:
  /// **'I got squashed!'**
  String get iGotSquashed;

  /// No description provided for @iHavePreparedThreeSlogansAndLogoIdeasForYou.
  ///
  /// In en, this message translates to:
  /// **'I have prepared three slogans and logo ideas for you ✦'**
  String get iHavePreparedThreeSlogansAndLogoIdeasForYou;

  /// No description provided for @ihoosh.
  ///
  /// In en, this message translates to:
  /// **'ihoosh'**
  String get ihoosh;

  /// No description provided for @ihooshCouldNotStart.
  ///
  /// In en, this message translates to:
  /// **'ihoosh could not start.'**
  String get ihooshCouldNotStart;

  /// No description provided for @ihooshMayBeWrongCheckImportantInformation.
  ///
  /// In en, this message translates to:
  /// **'ihoosh may be wrong. Check important information.'**
  String get ihooshMayBeWrongCheckImportantInformation;

  /// No description provided for @iLoveYou.
  ///
  /// In en, this message translates to:
  /// **'I love you!'**
  String get iLoveYou;

  /// No description provided for @imagesVideoMusicAndChatAllInOnePlaceInPersian.
  ///
  /// In en, this message translates to:
  /// **'Images, video, music and chat\nAll in one place, in Persian'**
  String get imagesVideoMusicAndChatAllInOnePlaceInPersian;

  /// No description provided for @imagesYouCreatedImages.
  ///
  /// In en, this message translates to:
  /// **'Images you created. · {count} images'**
  String imagesYouCreatedImages(String count);

  /// No description provided for @imageToVideo.
  ///
  /// In en, this message translates to:
  /// **'Image to video'**
  String get imageToVideo;

  /// No description provided for @instagramStory.
  ///
  /// In en, this message translates to:
  /// **'Instagram story'**
  String get instagramStory;

  /// No description provided for @instrumental.
  ///
  /// In en, this message translates to:
  /// **'Instrumental'**
  String get instrumental;

  /// No description provided for @interfaceAndSupportEntirelyInPersian.
  ///
  /// In en, this message translates to:
  /// **'Interface and support entirely in Persian'**
  String get interfaceAndSupportEntirelyInPersian;

  /// No description provided for @inTheQueue.
  ///
  /// In en, this message translates to:
  /// **'In the queue'**
  String get inTheQueue;

  /// No description provided for @inviteAFriendAndYouBothGetGiftCredit.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend and you both get gift credit'**
  String get inviteAFriendAndYouBothGetGiftCredit;

  /// No description provided for @invitedFriends.
  ///
  /// In en, this message translates to:
  /// **'Invited friends'**
  String get invitedFriends;

  /// No description provided for @invitesSent.
  ///
  /// In en, this message translates to:
  /// **'Invites sent'**
  String get invitesSent;

  /// No description provided for @iPuffedUp.
  ///
  /// In en, this message translates to:
  /// **'I puffed up!'**
  String get iPuffedUp;

  /// No description provided for @iStoodUp.
  ///
  /// In en, this message translates to:
  /// **'I stood up!'**
  String get iStoodUp;

  /// No description provided for @kb.
  ///
  /// In en, this message translates to:
  /// **'KB'**
  String get kb;

  /// No description provided for @laLaLa.
  ///
  /// In en, this message translates to:
  /// **'La la la…'**
  String get laLaLa;

  /// No description provided for @letMeKnowWhenMyCreditDropsBelow500.
  ///
  /// In en, this message translates to:
  /// **'Let me know when my credit drops below 500.'**
  String get letMeKnowWhenMyCreditDropsBelow500;

  /// No description provided for @letsGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go!'**
  String get letsGo;

  /// No description provided for @logoAnimation.
  ///
  /// In en, this message translates to:
  /// **'Logo animation'**
  String get logoAnimation;

  /// No description provided for @lowCredit.
  ///
  /// In en, this message translates to:
  /// **'Low credit'**
  String get lowCredit;

  /// No description provided for @makeAnImage.
  ///
  /// In en, this message translates to:
  /// **'Make an image'**
  String get makeAnImage;

  /// No description provided for @makeAVideo.
  ///
  /// In en, this message translates to:
  /// **'Make a video'**
  String get makeAVideo;

  /// No description provided for @makeMyLogoAppearWithSmoothMotionAndParticlesOfLightOnADarkBackground.
  ///
  /// In en, this message translates to:
  /// **'Make my logo appear with smooth motion and particles of light on a dark background'**
  String get makeMyLogoAppearWithSmoothMotionAndParticlesOfLightOnADarkBackground;

  /// No description provided for @maleSinger.
  ///
  /// In en, this message translates to:
  /// **'Male singer'**
  String get maleSinger;

  /// No description provided for @mb.
  ///
  /// In en, this message translates to:
  /// **'MB'**
  String get mb;

  /// No description provided for @mobileNumberExample.
  ///
  /// In en, this message translates to:
  /// **'912 345 6789'**
  String get mobileNumberExample;

  /// No description provided for @mobileWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Mobile wallpaper'**
  String get mobileWallpaper;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @myGallery.
  ///
  /// In en, this message translates to:
  /// **'My gallery'**
  String get myGallery;

  /// No description provided for @myHeadGotDizzy.
  ///
  /// In en, this message translates to:
  /// **'My head got dizzy!'**
  String get myHeadGotDizzy;

  /// No description provided for @myOwnLyrics.
  ///
  /// In en, this message translates to:
  /// **'My own lyrics'**
  String get myOwnLyrics;

  /// No description provided for @newAcademyPostsAndNewFeatures.
  ///
  /// In en, this message translates to:
  /// **'New academy posts and new features.'**
  String get newAcademyPostsAndNewFeatures;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get newChat;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @newestCreations.
  ///
  /// In en, this message translates to:
  /// **'Newest creations'**
  String get newestCreations;

  /// No description provided for @newProject.
  ///
  /// In en, this message translates to:
  /// **'New project'**
  String get newProject;

  /// No description provided for @newsletterAndLessons.
  ///
  /// In en, this message translates to:
  /// **'Newsletter and lessons'**
  String get newsletterAndLessons;

  /// No description provided for @noConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get noConnection;

  /// No description provided for @noExamplesMatchThisSearch.
  ///
  /// In en, this message translates to:
  /// **'No examples match this search'**
  String get noExamplesMatchThisSearch;

  /// No description provided for @noModelWithThisNameWasFound.
  ///
  /// In en, this message translates to:
  /// **'No model with this name was found.'**
  String get noModelWithThisNameWasFound;

  /// No description provided for @noProject.
  ///
  /// In en, this message translates to:
  /// **'No project'**
  String get noProject;

  /// No description provided for @noProjectInstructionYet.
  ///
  /// In en, this message translates to:
  /// **'No project instruction yet.'**
  String get noProjectInstructionYet;

  /// No description provided for @notEnoughCredit.
  ///
  /// In en, this message translates to:
  /// **'Not enough credit.'**
  String get notEnoughCredit;

  /// No description provided for @numberOfImages.
  ///
  /// In en, this message translates to:
  /// **'Number of images'**
  String get numberOfImages;

  /// No description provided for @oldestCreations.
  ///
  /// In en, this message translates to:
  /// **'Oldest creations'**
  String get oldestCreations;

  /// No description provided for @oldestCreationsFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest creations first'**
  String get oldestCreationsFirst;

  /// No description provided for @oneTwoThreeFour.
  ///
  /// In en, this message translates to:
  /// **'One, two, three, four!'**
  String get oneTwoThreeFour;

  /// No description provided for @onlyUntilTheEndOfAban.
  ///
  /// In en, this message translates to:
  /// **'Only until the end of Aban'**
  String get onlyUntilTheEndOfAban;

  /// No description provided for @openProject.
  ///
  /// In en, this message translates to:
  /// **'Open project'**
  String get openProject;

  /// No description provided for @outOf.
  ///
  /// In en, this message translates to:
  /// **'out of'**
  String get outOf;

  /// No description provided for @payInTomansWithABankCard.
  ///
  /// In en, this message translates to:
  /// **'Pay in tomans with a bank card'**
  String get payInTomansWithABankCard;

  /// No description provided for @permanentlyDeleteTheAccount.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete the account'**
  String get permanentlyDeleteTheAccount;

  /// No description provided for @playIAnimations.
  ///
  /// In en, this message translates to:
  /// **'Play i animations'**
  String get playIAnimations;

  /// No description provided for @popcornIsReady.
  ///
  /// In en, this message translates to:
  /// **'Popcorn is ready!'**
  String get popcornIsReady;

  /// No description provided for @poster.
  ///
  /// In en, this message translates to:
  /// **'Poster'**
  String get poster;

  /// No description provided for @privacyAndData.
  ///
  /// In en, this message translates to:
  /// **'Privacy and data'**
  String get privacyAndData;

  /// No description provided for @productAd.
  ///
  /// In en, this message translates to:
  /// **'Product ad'**
  String get productAd;

  /// No description provided for @productPhoto.
  ///
  /// In en, this message translates to:
  /// **'Product photo'**
  String get productPhoto;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @projectChats.
  ///
  /// In en, this message translates to:
  /// **'Project chats'**
  String get projectChats;

  /// No description provided for @projectFiles.
  ///
  /// In en, this message translates to:
  /// **'Project files'**
  String get projectFiles;

  /// No description provided for @projectInstruction.
  ///
  /// In en, this message translates to:
  /// **'Project instruction'**
  String get projectInstruction;

  /// No description provided for @projectName.
  ///
  /// In en, this message translates to:
  /// **'Project name'**
  String get projectName;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @prompt.
  ///
  /// In en, this message translates to:
  /// **'Prompt'**
  String get prompt;

  /// No description provided for @purchaseCompleted.
  ///
  /// In en, this message translates to:
  /// **'Purchase completed'**
  String get purchaseCompleted;

  /// No description provided for @ratioAndQuality.
  ///
  /// In en, this message translates to:
  /// **'Ratio and quality'**
  String get ratioAndQuality;

  /// No description provided for @readyToUseImageExamples.
  ///
  /// In en, this message translates to:
  /// **'Ready-to-use image examples'**
  String get readyToUseImageExamples;

  /// No description provided for @readyToUseVideoExamples.
  ///
  /// In en, this message translates to:
  /// **'Ready-to-use video examples'**
  String get readyToUseVideoExamples;

  /// No description provided for @recentChats.
  ///
  /// In en, this message translates to:
  /// **'Recent chats'**
  String get recentChats;

  /// No description provided for @referenceImages.
  ///
  /// In en, this message translates to:
  /// **'Reference images'**
  String get referenceImages;

  /// No description provided for @resendTheCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend the code in {time}'**
  String resendTheCodeIn(String time);

  /// No description provided for @sayCheese.
  ///
  /// In en, this message translates to:
  /// **'Say cheese!'**
  String get sayCheese;

  /// No description provided for @searchByPromptOrModel.
  ///
  /// In en, this message translates to:
  /// **'Search by prompt or model'**
  String get searchByPromptOrModel;

  /// No description provided for @searchChats.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get searchChats;

  /// No description provided for @searchExamples.
  ///
  /// In en, this message translates to:
  /// **'Search examples'**
  String get searchExamples;

  /// No description provided for @searchModelsMakerOrCapability.
  ///
  /// In en, this message translates to:
  /// **'Search models, maker, or capability'**
  String get searchModelsMakerOrCapability;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'{count} seconds'**
  String seconds(String count);

  /// No description provided for @securityAndSignIn.
  ///
  /// In en, this message translates to:
  /// **'Security and sign-in'**
  String get securityAndSignIn;

  /// No description provided for @selectCreations.
  ///
  /// In en, this message translates to:
  /// **'Select creations'**
  String get selectCreations;

  /// No description provided for @sendYourLink.
  ///
  /// In en, this message translates to:
  /// **'Send your link'**
  String get sendYourLink;

  /// No description provided for @separateStems.
  ///
  /// In en, this message translates to:
  /// **'Separate stems'**
  String get separateStems;

  /// No description provided for @shhIPutOnAHatAndGlassesWhateverYouAskHereStaysBetweenUs.
  ///
  /// In en, this message translates to:
  /// **'Shh… I put on a hat and glasses; whatever you ask here stays between us.'**
  String get shhIPutOnAHatAndGlassesWhateverYouAskHereStaysBetweenUs;

  /// No description provided for @shortUpliftingMusicForAnAdvertisement.
  ///
  /// In en, this message translates to:
  /// **'Short, uplifting music for an advertisement: '**
  String get shortUpliftingMusicForAnAdvertisement;

  /// No description provided for @showTheCostBeforeGenerating.
  ///
  /// In en, this message translates to:
  /// **'Show the cost before generating'**
  String get showTheCostBeforeGenerating;

  /// No description provided for @signedUp.
  ///
  /// In en, this message translates to:
  /// **'Signed up'**
  String get signedUp;

  /// No description provided for @signedUpAndHasNotPurchasedYet.
  ///
  /// In en, this message translates to:
  /// **'Signed up and has not purchased yet'**
  String get signedUpAndHasNotPurchasedYet;

  /// No description provided for @simulatedPurchase.
  ///
  /// In en, this message translates to:
  /// **'Simulated purchase'**
  String get simulatedPurchase;

  /// No description provided for @singer.
  ///
  /// In en, this message translates to:
  /// **'Singer'**
  String get singer;

  /// No description provided for @skipTheIntroduction.
  ///
  /// In en, this message translates to:
  /// **'Skip the introduction'**
  String get skipTheIntroduction;

  /// No description provided for @songLyrics.
  ///
  /// In en, this message translates to:
  /// **'Song lyrics'**
  String get songLyrics;

  /// No description provided for @songStyle.
  ///
  /// In en, this message translates to:
  /// **'Song style'**
  String get songStyle;

  /// No description provided for @songsYouCreatedSongs.
  ///
  /// In en, this message translates to:
  /// **'Songs you created. · {count} songs'**
  String songsYouCreatedSongs(String count);

  /// No description provided for @songType.
  ///
  /// In en, this message translates to:
  /// **'Song type'**
  String get songType;

  /// No description provided for @soWeCanTailorIhooshToYourWork.
  ///
  /// In en, this message translates to:
  /// **'So we can tailor ihoosh to your work.'**
  String get soWeCanTailorIhooshToYourWork;

  /// No description provided for @specialOffer.
  ///
  /// In en, this message translates to:
  /// **'Special offer'**
  String get specialOffer;

  /// No description provided for @startFrame.
  ///
  /// In en, this message translates to:
  /// **'Start frame'**
  String get startFrame;

  /// No description provided for @storageOf.
  ///
  /// In en, this message translates to:
  /// **'Storage {used} of {total}'**
  String storageOf(String used, String total);

  /// No description provided for @storageSpace.
  ///
  /// In en, this message translates to:
  /// **'Storage space'**
  String get storageSpace;

  /// No description provided for @studyLofi.
  ///
  /// In en, this message translates to:
  /// **'Study lo-fi'**
  String get studyLofi;

  /// No description provided for @summarizeAFile.
  ///
  /// In en, this message translates to:
  /// **'Summarize a file'**
  String get summarizeAFile;

  /// No description provided for @summarizeThisFileInAFewKeyPoints.
  ///
  /// In en, this message translates to:
  /// **'Summarize this file in a few key points: '**
  String get summarizeThisFileInAFewKeyPoints;

  /// No description provided for @systemPrompt.
  ///
  /// In en, this message translates to:
  /// **'System prompt'**
  String get systemPrompt;

  /// No description provided for @systemPromptOn.
  ///
  /// In en, this message translates to:
  /// **'System prompt · on'**
  String get systemPromptOn;

  /// No description provided for @tapIToSeePlayfulReactions.
  ///
  /// In en, this message translates to:
  /// **'Tap i to see playful reactions.'**
  String get tapIToSeePlayfulReactions;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get terms;

  /// No description provided for @testInvoice.
  ///
  /// In en, this message translates to:
  /// **'Test invoice'**
  String get testInvoice;

  /// No description provided for @theConfirmationTextDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'The confirmation text does not match.'**
  String get theConfirmationTextDoesNotMatch;

  /// No description provided for @theCostOfEachGenerationIsShownBeforeItStarts.
  ///
  /// In en, this message translates to:
  /// **'The cost of each generation is shown before it starts.'**
  String get theCostOfEachGenerationIsShownBeforeItStarts;

  /// No description provided for @theFileCouldNotBeDownloaded.
  ///
  /// In en, this message translates to:
  /// **'The file could not be downloaded'**
  String get theFileCouldNotBeDownloaded;

  /// No description provided for @theGalleryIsStillEmpty.
  ///
  /// In en, this message translates to:
  /// **'The gallery is still empty'**
  String get theGalleryIsStillEmpty;

  /// No description provided for @theIhooshSignInServerAddressIsNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'The ihoosh sign-in server address is not configured.'**
  String get theIhooshSignInServerAddressIsNotConfigured;

  /// No description provided for @theModelCouldNotFinishThisRequestYourCreditWasNotCharged.
  ///
  /// In en, this message translates to:
  /// **'The model could not finish this request. Your credit was not charged.'**
  String get theModelCouldNotFinishThisRequestYourCreditWasNotCharged;

  /// No description provided for @thePreviewCouldNotBePlayed.
  ///
  /// In en, this message translates to:
  /// **'The preview could not be played'**
  String get thePreviewCouldNotBePlayed;

  /// No description provided for @theTopModelsAllInOnePlace.
  ///
  /// In en, this message translates to:
  /// **'The top models, all in one place'**
  String get theTopModelsAllInOnePlace;

  /// No description provided for @theVerificationCodeIsWrong.
  ///
  /// In en, this message translates to:
  /// **'The verification code is wrong.'**
  String get theVerificationCodeIsWrong;

  /// No description provided for @theySignInToIhooshWithTheirOwnMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'They sign in to ihoosh with their own mobile number.'**
  String get theySignInToIhooshWithTheirOwnMobileNumber;

  /// No description provided for @theyWillBeAddedToYourAccountAfterYouCompleteYourProfile.
  ///
  /// In en, this message translates to:
  /// **'They’ll be added to your account after you complete your profile.'**
  String get theyWillBeAddedToYourAccountAfterYouCompleteYourProfile;

  /// No description provided for @thisActionIsNotAvailableUntilTheApiIsReady.
  ///
  /// In en, this message translates to:
  /// **'This action is not available until the API is ready.'**
  String get thisActionIsNotAvailableUntilTheApiIsReady;

  /// No description provided for @thisChatIsNotSavedInHistoryAndIsNotUsedToImproveTheModels.
  ///
  /// In en, this message translates to:
  /// **'This chat is not saved in history and is not used to improve the models.'**
  String get thisChatIsNotSavedInHistoryAndIsNotUsedToImproveTheModels;

  /// No description provided for @thisChatIsNotSavedInHistoryOrUsedToImproveModels.
  ///
  /// In en, this message translates to:
  /// **'This chat isn’t saved in history or used to improve models'**
  String get thisChatIsNotSavedInHistoryOrUsedToImproveModels;

  /// No description provided for @thisPurchaseUsesTheTestService.
  ///
  /// In en, this message translates to:
  /// **'This purchase uses the test service'**
  String get thisPurchaseUsesTheTestService;

  /// No description provided for @thisReplyIsSimulatedUntilTheApiIsReady.
  ///
  /// In en, this message translates to:
  /// **'This reply is simulated until the API is ready.'**
  String get thisReplyIsSimulatedUntilTheApiIsReady;

  /// No description provided for @throughAMessengerATextOrSocialNetworks.
  ///
  /// In en, this message translates to:
  /// **'Through a messenger, a text, or social networks.'**
  String get throughAMessengerATextOrSocialNetworks;

  /// No description provided for @tipPressShiftEnterForANewLineIhooshMayBeWrongCheckImportantInformation.
  ///
  /// In en, this message translates to:
  /// **'Tip: press Shift + Enter for a new line · ihoosh may be wrong; check important information.'**
  String get tipPressShiftEnterForANewLineIhooshMayBeWrongCheckImportantInformation;

  /// No description provided for @toConfirmType.
  ///
  /// In en, this message translates to:
  /// **'To confirm, type {word}'**
  String toConfirmType(String word);

  /// No description provided for @traditionalIranianMusic.
  ///
  /// In en, this message translates to:
  /// **'Traditional Iranian music'**
  String get traditionalIranianMusic;

  /// No description provided for @translate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translate;

  /// No description provided for @translateThisTextIntoFormalEnglish.
  ///
  /// In en, this message translates to:
  /// **'Translate this text into formal English: '**
  String get translateThisTextIntoFormalEnglish;

  /// No description provided for @tryAnotherModel.
  ///
  /// In en, this message translates to:
  /// **'Try another model.'**
  String get tryAnotherModel;

  /// No description provided for @tryTheWorldsBestModelsWithoutFiltersAndInPersian.
  ///
  /// In en, this message translates to:
  /// **'Try the world’s best models without filters and in Persian.'**
  String get tryTheWorldsBestModelsWithoutFiltersAndInPersian;

  /// No description provided for @twentyPercentGiftCreditOnYourFirstPurchase.
  ///
  /// In en, this message translates to:
  /// **'Twenty percent gift credit on your first purchase'**
  String get twentyPercentGiftCreditOnYourFirstPurchase;

  /// No description provided for @understandingThePrompt.
  ///
  /// In en, this message translates to:
  /// **'Understanding the prompt'**
  String get understandingThePrompt;

  /// No description provided for @unreadNotifications.
  ///
  /// In en, this message translates to:
  /// **'{count} unread notifications'**
  String unreadNotifications(String count);

  /// No description provided for @upbeatPop.
  ///
  /// In en, this message translates to:
  /// **'Upbeat pop'**
  String get upbeatPop;

  /// No description provided for @uploadFromYourDevice.
  ///
  /// In en, this message translates to:
  /// **'Upload from your device'**
  String get uploadFromYourDevice;

  /// No description provided for @upscaleTo4K.
  ///
  /// In en, this message translates to:
  /// **'Upscale to 4K'**
  String get upscaleTo4K;

  /// No description provided for @upToImages.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} images'**
  String upToImages(String count);

  /// No description provided for @usageReport.
  ///
  /// In en, this message translates to:
  /// **'Usage report'**
  String get usageReport;

  /// No description provided for @userAccount.
  ///
  /// In en, this message translates to:
  /// **'User account'**
  String get userAccount;

  /// No description provided for @useThisExample.
  ///
  /// In en, this message translates to:
  /// **'Use this example'**
  String get useThisExample;

  /// No description provided for @veo31AndKling3WereAddedToTheVideoSection.
  ///
  /// In en, this message translates to:
  /// **'Veo 3.1 and Kling 3 were added to the video section'**
  String get veo31AndKling3WereAddedToTheVideoSection;

  /// No description provided for @verifyAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get verifyAndContinue;

  /// No description provided for @videosYouCreatedVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos you created. · {count} videos'**
  String videosYouCreatedVideos(String count);

  /// No description provided for @viewInYourGallery.
  ///
  /// In en, this message translates to:
  /// **'View in your gallery'**
  String get viewInYourGallery;

  /// No description provided for @viewPackages.
  ///
  /// In en, this message translates to:
  /// **'View packages'**
  String get viewPackages;

  /// No description provided for @websiteBanner.
  ///
  /// In en, this message translates to:
  /// **'Website banner'**
  String get websiteBanner;

  /// No description provided for @welcomeTellUsALittleAboutYourself.
  ///
  /// In en, this message translates to:
  /// **'Welcome! Tell us a little about yourself'**
  String get welcomeTellUsALittleAboutYourself;

  /// No description provided for @welcomeToIhoosh.
  ///
  /// In en, this message translates to:
  /// **'Welcome to ihoosh!'**
  String get welcomeToIhoosh;

  /// No description provided for @whatShouldWeSeeDescribeIt.
  ///
  /// In en, this message translates to:
  /// **'What should we see? Describe it'**
  String get whatShouldWeSeeDescribeIt;

  /// No description provided for @whatSongIsInYourHead.
  ///
  /// In en, this message translates to:
  /// **'What song is in your head?'**
  String get whatSongIsInYourHead;

  /// No description provided for @whatWillYouUseItForMost.
  ///
  /// In en, this message translates to:
  /// **'What will you use it for most?'**
  String get whatWillYouUseItForMost;

  /// No description provided for @whenAVideoOrSongIsReady.
  ///
  /// In en, this message translates to:
  /// **'When a video or song is ready'**
  String get whenAVideoOrSongIsReady;

  /// No description provided for @whenYourFriendSignsUpWithYourLinkAndMakesAFirstPurchaseYouBothGetGiftCredit.
  ///
  /// In en, this message translates to:
  /// **'When your friend signs up with your link and makes a first purchase, you both get gift credit.'**
  String get whenYourFriendSignsUpWithYourLinkAndMakesAFirstPurchaseYouBothGetGiftCredit;

  /// No description provided for @withAudio.
  ///
  /// In en, this message translates to:
  /// **'With audio'**
  String get withAudio;

  /// No description provided for @withLyrics.
  ///
  /// In en, this message translates to:
  /// **'With lyrics'**
  String get withLyrics;

  /// No description provided for @withoutAudio.
  ///
  /// In en, this message translates to:
  /// **'Without audio'**
  String get withoutAudio;

  /// No description provided for @writeAShortEngagingTextAbout.
  ///
  /// In en, this message translates to:
  /// **'Write a short engaging text about '**
  String get writeAShortEngagingTextAbout;

  /// No description provided for @writeAText.
  ///
  /// In en, this message translates to:
  /// **'Write a text'**
  String get writeAText;

  /// No description provided for @writeThePromptALittleSimplerOrMoreSpecific.
  ///
  /// In en, this message translates to:
  /// **'Write the prompt a little simpler or more specific.'**
  String get writeThePromptALittleSimplerOrMoreSpecific;

  /// No description provided for @writeTheSceneAndWeWillFilmIt.
  ///
  /// In en, this message translates to:
  /// **'Write the scene and we will film it'**
  String get writeTheSceneAndWeWillFilmIt;

  /// No description provided for @writeTheStyleTheMoodOrYourLyricsWeAreReadyToListen.
  ///
  /// In en, this message translates to:
  /// **'Write the style, the mood, or your lyrics; we are ready to listen.'**
  String get writeTheStyleTheMoodOrYourLyricsWeAreReadyToListen;

  /// No description provided for @writeYourOwnLyrics.
  ///
  /// In en, this message translates to:
  /// **'Write your own lyrics'**
  String get writeYourOwnLyrics;

  /// No description provided for @youAreOfflineWeWillContinueAutomaticallyWhenYouReconnect.
  ///
  /// In en, this message translates to:
  /// **'You are offline. We will continue automatically when you reconnect.'**
  String get youAreOfflineWeWillContinueAutomaticallyWhenYouReconnect;

  /// No description provided for @youBothGetTheGift.
  ///
  /// In en, this message translates to:
  /// **'You both get the gift'**
  String get youBothGetTheGift;

  /// No description provided for @yourCreationsWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your creations will appear here.'**
  String get yourCreationsWillAppearHere;

  /// No description provided for @yourFavoritesFromAllTypesItems.
  ///
  /// In en, this message translates to:
  /// **'Your favorites from all types · {count} items'**
  String yourFavoritesFromAllTypesItems(String count);

  /// No description provided for @yourFriendSignsUp.
  ///
  /// In en, this message translates to:
  /// **'Your friend signs up'**
  String get yourFriendSignsUp;

  /// No description provided for @youveReachedTheEndOfThePreview.
  ///
  /// In en, this message translates to:
  /// **'You’ve reached the end of the preview.'**
  String get youveReachedTheEndOfThePreview;

  /// No description provided for @zzz.
  ///
  /// In en, this message translates to:
  /// **'Zzz…'**
  String get zzz;

  /// No description provided for @aboutThisPlace.
  ///
  /// In en, this message translates to:
  /// **'About this place'**
  String get aboutThisPlace;

  /// No description provided for @aboutYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'About your business'**
  String get aboutYourBusiness;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @addressAndContact.
  ///
  /// In en, this message translates to:
  /// **'Address and contact'**
  String get addressAndContact;

  /// No description provided for @addRoomNumbersToYourRoomTypesFirst.
  ///
  /// In en, this message translates to:
  /// **'Add room numbers to your room types first'**
  String get addRoomNumbersToYourRoomTypesFirst;

  /// No description provided for @addToBill.
  ///
  /// In en, this message translates to:
  /// **'Add to bill'**
  String get addToBill;

  /// No description provided for @addYourBankAccountInSettings.
  ///
  /// In en, this message translates to:
  /// **'Add your bank account in settings'**
  String get addYourBankAccountInSettings;

  /// No description provided for @addYourFirstPlace.
  ///
  /// In en, this message translates to:
  /// **'Add your first place'**
  String get addYourFirstPlace;

  /// No description provided for @addYourFirstPlaceFromThePlacesTab.
  ///
  /// In en, this message translates to:
  /// **'Add your first place from the places tab'**
  String get addYourFirstPlaceFromThePlacesTab;

  /// No description provided for @addYourRoomsAndBedsFirst.
  ///
  /// In en, this message translates to:
  /// **'Add your rooms and beds first'**
  String get addYourRoomsAndBedsFirst;

  /// No description provided for @addYourRoomTypesFirst.
  ///
  /// In en, this message translates to:
  /// **'Add your room types first'**
  String get addYourRoomTypesFirst;

  /// No description provided for @allRooms.
  ///
  /// In en, this message translates to:
  /// **'All rooms'**
  String get allRooms;

  /// No description provided for @applicant.
  ///
  /// In en, this message translates to:
  /// **'Applicant'**
  String get applicant;

  /// No description provided for @applications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// No description provided for @applicationSent.
  ///
  /// In en, this message translates to:
  /// **'Your application is sent.'**
  String get applicationSent;

  /// No description provided for @applyForABedOnline.
  ///
  /// In en, this message translates to:
  /// **'Apply for a bed online'**
  String get applyForABedOnline;

  /// No description provided for @applyForResidence.
  ///
  /// In en, this message translates to:
  /// **'Apply for Residence'**
  String get applyForResidence;

  /// No description provided for @arriving.
  ///
  /// In en, this message translates to:
  /// **'Arriving'**
  String get arriving;

  /// No description provided for @arrivingToday.
  ///
  /// In en, this message translates to:
  /// **'Arriving today'**
  String get arrivingToday;

  /// No description provided for @askForAnEarlyPayout.
  ///
  /// In en, this message translates to:
  /// **'Ask for an early payout'**
  String get askForAnEarlyPayout;

  /// No description provided for @askTheOwnerToRenewTheSubscription.
  ///
  /// In en, this message translates to:
  /// **'Ask the owner to renew the subscription.'**
  String get askTheOwnerToRenewTheSubscription;

  /// No description provided for @atWork.
  ///
  /// In en, this message translates to:
  /// **'At work'**
  String get atWork;

  /// No description provided for @backOn.
  ///
  /// In en, this message translates to:
  /// **'Back on'**
  String get backOn;

  /// No description provided for @bankAccountForPayouts.
  ///
  /// In en, this message translates to:
  /// **'Bank account for payouts'**
  String get bankAccountForPayouts;

  /// No description provided for @bedAndDates.
  ///
  /// In en, this message translates to:
  /// **'Bed and dates'**
  String get bedAndDates;

  /// No description provided for @bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get bills;

  /// No description provided for @billsAreMadeAutomaticallyFromTheContract.
  ///
  /// In en, this message translates to:
  /// **'Bills are made automatically from the contract'**
  String get billsAreMadeAutomaticallyFromTheContract;

  /// No description provided for @board.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get board;

  /// No description provided for @bookingPolicies.
  ///
  /// In en, this message translates to:
  /// **'Terms & services'**
  String get bookingPolicies;

  /// No description provided for @bookingsAndCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Bookings and check in'**
  String get bookingsAndCheckIn;

  /// No description provided for @bookThisRoom.
  ///
  /// In en, this message translates to:
  /// **'Book this room'**
  String get bookThisRoom;

  /// No description provided for @businessDetails.
  ///
  /// In en, this message translates to:
  /// **'Business details'**
  String get businessDetails;

  /// No description provided for @byCard.
  ///
  /// In en, this message translates to:
  /// **'By card'**
  String get byCard;

  /// No description provided for @byContinuingYouAcceptTheTermsAndConditionsAndThePrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you accept the terms and conditions and the privacy policy.'**
  String get byContinuingYouAcceptTheTermsAndConditionsAndThePrivacyPolicy;

  /// No description provided for @bySigningInYouAcceptTheTerms.
  ///
  /// In en, this message translates to:
  /// **'By signing in you accept the terms'**
  String get bySigningInYouAcceptTheTerms;

  /// No description provided for @callTheDorm.
  ///
  /// In en, this message translates to:
  /// **'Call the dorm'**
  String get callTheDorm;

  /// No description provided for @callTheHotel.
  ///
  /// In en, this message translates to:
  /// **'Call the hotel'**
  String get callTheHotel;

  /// No description provided for @cancelBeforeTheFreeWindowEndsAndTheFullAmountGoesBackToYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Cancel before the free window ends and the full amount goes back to your wallet.'**
  String get cancelBeforeTheFreeWindowEndsAndTheFullAmountGoesBackToYourWallet;

  /// No description provided for @cancellationPolicy.
  ///
  /// In en, this message translates to:
  /// **'Cancellation policy'**
  String get cancellationPolicy;

  /// No description provided for @capacityIsFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get capacityIsFull;

  /// No description provided for @changed.
  ///
  /// In en, this message translates to:
  /// **'Changed'**
  String get changed;

  /// No description provided for @checkedSomeoneOut.
  ///
  /// In en, this message translates to:
  /// **'Checked someone out'**
  String get checkedSomeoneOut;

  /// No description provided for @checkOutExplanation.
  ///
  /// In en, this message translates to:
  /// **'Debts are taken from the deposit and the rest goes back to the resident\'s wallet. If the deposit is not enough, a bill is made for the rest.'**
  String get checkOutExplanation;

  /// No description provided for @chooseAPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose a payment method'**
  String get chooseAPaymentMethod;

  /// No description provided for @closedForBooking.
  ///
  /// In en, this message translates to:
  /// **'Closed for booking'**
  String get closedForBooking;

  /// No description provided for @closeTheDayExplanation.
  ///
  /// In en, this message translates to:
  /// **'Today\'s room revenue is posted to the books and guests who did not come are marked as no-show. Continue?'**
  String get closeTheDayExplanation;

  /// No description provided for @collected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get collected;

  /// No description provided for @confirmedRightAway.
  ///
  /// In en, this message translates to:
  /// **'Confirmed right away'**
  String get confirmedRightAway;

  /// No description provided for @contractPeriod.
  ///
  /// In en, this message translates to:
  /// **'Contract period'**
  String get contractPeriod;

  /// No description provided for @contractsAndAllDormInvoices.
  ///
  /// In en, this message translates to:
  /// **'Contracts and all dorm invoices'**
  String get contractsAndAllDormInvoices;

  /// No description provided for @contractsAndCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Contracts and check out'**
  String get contractsAndCheckOut;

  /// No description provided for @contractsAndResidents.
  ///
  /// In en, this message translates to:
  /// **'Contracts and residents'**
  String get contractsAndResidents;

  /// No description provided for @costIfAny.
  ///
  /// In en, this message translates to:
  /// **'Cost if any'**
  String get costIfAny;

  /// No description provided for @creditFromYourCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'Credit from your current plan'**
  String get creditFromYourCurrentPlan;

  /// No description provided for @customersAndResidents.
  ///
  /// In en, this message translates to:
  /// **'Customers and residents'**
  String get customersAndResidents;

  /// No description provided for @customersAreFoundByTheirPhoneNumberTheyNeedAnAccountInTheApp.
  ///
  /// In en, this message translates to:
  /// **'Customers are found by their phone number; they need an account in the app.'**
  String get customersAreFoundByTheirPhoneNumberTheyNeedAnAccountInTheApp;

  /// No description provided for @customersCanOpenItInTheirMapApp.
  ///
  /// In en, this message translates to:
  /// **'Customers can open it in their map app'**
  String get customersCanOpenItInTheirMapApp;

  /// No description provided for @customersPayInTheAppKhabroomDepositsToThisAccountDaily.
  ///
  /// In en, this message translates to:
  /// **'Customers pay in the app Khabroom deposits to this account daily'**
  String get customersPayInTheAppKhabroomDepositsToThisAccountDaily;

  /// No description provided for @dailyRent.
  ///
  /// In en, this message translates to:
  /// **'Daily rent'**
  String get dailyRent;

  /// No description provided for @damagesToDeduct.
  ///
  /// In en, this message translates to:
  /// **'Damages to deduct'**
  String get damagesToDeduct;

  /// No description provided for @daysFree.
  ///
  /// In en, this message translates to:
  /// **'Days free'**
  String get daysFree;

  /// No description provided for @deleteBills.
  ///
  /// In en, this message translates to:
  /// **'Delete bills'**
  String get deleteBills;

  /// No description provided for @deleteBookings.
  ///
  /// In en, this message translates to:
  /// **'Delete bookings'**
  String get deleteBookings;

  /// No description provided for @deleteContracts.
  ///
  /// In en, this message translates to:
  /// **'Delete contracts'**
  String get deleteContracts;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deleted;

  /// No description provided for @deletingAPlaceRemovesItsRoomsBookingsAndPhotosThisCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'Deleting a place removes its rooms, bookings and photos. This cannot be undone.'**
  String get deletingAPlaceRemovesItsRoomsBookingsAndPhotosThisCannotBeUndone;

  /// No description provided for @deposited.
  ///
  /// In en, this message translates to:
  /// **'Deposited'**
  String get deposited;

  /// No description provided for @depositedToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Deposited to your account'**
  String get depositedToYourAccount;

  /// No description provided for @depositPerBed.
  ///
  /// In en, this message translates to:
  /// **'Deposit per bed'**
  String get depositPerBed;

  /// No description provided for @depositReturned.
  ///
  /// In en, this message translates to:
  /// **'Deposit returned'**
  String get depositReturned;

  /// No description provided for @didNotShowUp.
  ///
  /// In en, this message translates to:
  /// **'Did not show up'**
  String get didNotShowUp;

  /// No description provided for @dormContracts.
  ///
  /// In en, this message translates to:
  /// **'Dorm contracts'**
  String get dormContracts;

  /// No description provided for @dormOrHotelStartWithAFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'Dorm or hotel, start with a free trial'**
  String get dormOrHotelStartWithAFreeTrial;

  /// No description provided for @dormServices.
  ///
  /// In en, this message translates to:
  /// **'Dorm Services'**
  String get dormServices;

  /// No description provided for @doYouRunAHotelOrADormManageItHereReservationsResidentsBillsAndPayouts.
  ///
  /// In en, this message translates to:
  /// **'Do you run a hotel or a dorm? Manage it here: reservations, residents, bills and payouts.'**
  String get doYouRunAHotelOrADormManageItHereReservationsResidentsBillsAndPayouts;

  /// No description provided for @earlyPayoutExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your request is sent to Khabroom and paid after review.'**
  String get earlyPayoutExplanation;

  /// No description provided for @editRoomsAndDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit rooms and details'**
  String get editRoomsAndDetails;

  /// No description provided for @endsOn.
  ///
  /// In en, this message translates to:
  /// **'Ends on'**
  String get endsOn;

  /// No description provided for @enterTheCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get enterTheCode;

  /// No description provided for @extra.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get extra;

  /// No description provided for @forExample101To104.
  ///
  /// In en, this message translates to:
  /// **'For example 101 to 104'**
  String get forExample101To104;

  /// No description provided for @forExample20OrMinus10.
  ///
  /// In en, this message translates to:
  /// **'For example 20 or -10'**
  String get forExample20OrMinus10;

  /// No description provided for @forExampleChickenAndRice.
  ///
  /// In en, this message translates to:
  /// **'For example chicken and rice'**
  String get forExampleChickenAndRice;

  /// No description provided for @forExampleDoubleRoom.
  ///
  /// In en, this message translates to:
  /// **'For example double room'**
  String get forExampleDoubleRoom;

  /// No description provided for @forExampleNowruz.
  ///
  /// In en, this message translates to:
  /// **'For example nowruz'**
  String get forExampleNowruz;

  /// No description provided for @forExampleRoom102.
  ///
  /// In en, this message translates to:
  /// **'For example room 102'**
  String get forExampleRoom102;

  /// No description provided for @forExampleRoom204Bathroom.
  ///
  /// In en, this message translates to:
  /// **'For example room 204 bathroom'**
  String get forExampleRoom204Bathroom;

  /// No description provided for @forExampleRoomServiceOrMinibar.
  ///
  /// In en, this message translates to:
  /// **'For example room service or minibar'**
  String get forExampleRoomServiceOrMinibar;

  /// No description provided for @forExampleYasGroup.
  ///
  /// In en, this message translates to:
  /// **'For example yas group'**
  String get forExampleYasGroup;

  /// No description provided for @forTheWholeBusiness.
  ///
  /// In en, this message translates to:
  /// **'For the whole business'**
  String get forTheWholeBusiness;

  /// No description provided for @freeBeds.
  ///
  /// In en, this message translates to:
  /// **'Free beds'**
  String get freeBeds;

  /// No description provided for @getCode.
  ///
  /// In en, this message translates to:
  /// **'Get code'**
  String get getCode;

  /// No description provided for @giveItTo.
  ///
  /// In en, this message translates to:
  /// **'Give it to'**
  String get giveItTo;

  /// No description provided for @guardianOptional.
  ///
  /// In en, this message translates to:
  /// **'Guardian optional'**
  String get guardianOptional;

  /// No description provided for @guestDetails.
  ///
  /// In en, this message translates to:
  /// **'Guest details'**
  String get guestDetails;

  /// No description provided for @hotelReservation.
  ///
  /// In en, this message translates to:
  /// **'Hotel reservation'**
  String get hotelReservation;

  /// No description provided for @howManyPortions.
  ///
  /// In en, this message translates to:
  /// **'How many portions'**
  String get howManyPortions;

  /// No description provided for @howManyRooms.
  ///
  /// In en, this message translates to:
  /// **'How many rooms'**
  String get howManyRooms;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgress;

  /// No description provided for @inReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get inReview;

  /// No description provided for @khabroomFee.
  ///
  /// In en, this message translates to:
  /// **'Khabroom fee'**
  String get khabroomFee;

  /// No description provided for @kilometerUnit.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get kilometerUnit;

  /// No description provided for @lastClosedDay.
  ///
  /// In en, this message translates to:
  /// **'Last closed day'**
  String get lastClosedDay;

  /// No description provided for @lateFeePercentPerDay.
  ///
  /// In en, this message translates to:
  /// **'Late fee percent per day'**
  String get lateFeePercentPerDay;

  /// No description provided for @leaveAPlaceEmptyAndTheyWillNotSeeIt.
  ///
  /// In en, this message translates to:
  /// **'Leave a place empty and they will not see it'**
  String get leaveAPlaceEmptyAndTheyWillNotSeeIt;

  /// No description provided for @leavingDate.
  ///
  /// In en, this message translates to:
  /// **'Leaving date'**
  String get leavingDate;

  /// No description provided for @leavingSoon.
  ///
  /// In en, this message translates to:
  /// **'Leaving soon'**
  String get leavingSoon;

  /// No description provided for @leavingToday.
  ///
  /// In en, this message translates to:
  /// **'Leaving today'**
  String get leavingToday;

  /// No description provided for @livingHere.
  ///
  /// In en, this message translates to:
  /// **'Living here'**
  String get livingHere;

  /// No description provided for @locationIsSet.
  ///
  /// In en, this message translates to:
  /// **'Location is set'**
  String get locationIsSet;

  /// No description provided for @mainGuest.
  ///
  /// In en, this message translates to:
  /// **'Main guest'**
  String get mainGuest;

  /// No description provided for @maintenanceRequest.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Request'**
  String get maintenanceRequest;

  /// No description provided for @makeAndEditBills.
  ///
  /// In en, this message translates to:
  /// **'Make and edit bills'**
  String get makeAndEditBills;

  /// No description provided for @makeResident.
  ///
  /// In en, this message translates to:
  /// **'Make resident'**
  String get makeResident;

  /// No description provided for @markAsDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markAsDone;

  /// No description provided for @meals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get meals;

  /// No description provided for @menuAndReservations.
  ///
  /// In en, this message translates to:
  /// **'Menu and reserVATions'**
  String get menuAndReservations;

  /// No description provided for @messageToTheApplicant.
  ///
  /// In en, this message translates to:
  /// **'Message to the applicant'**
  String get messageToTheApplicant;

  /// No description provided for @meterUnit.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get meterUnit;

  /// No description provided for @money.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get money;

  /// No description provided for @moneyYourCustomersPaidThatIsNotInYourAccountYet.
  ///
  /// In en, this message translates to:
  /// **'Money your customers paid that is not in your account yet'**
  String get moneyYourCustomersPaidThatIsNotInYourAccountYet;

  /// No description provided for @monthlyInvoices.
  ///
  /// In en, this message translates to:
  /// **'Monthly invoices'**
  String get monthlyInvoices;

  /// No description provided for @monthlyRent.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent'**
  String get monthlyRent;

  /// No description provided for @monthlyRentPerBed.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent per bed'**
  String get monthlyRentPerBed;

  /// No description provided for @moveToAnotherBed.
  ///
  /// In en, this message translates to:
  /// **'Move to another bed'**
  String get moveToAnotherBed;

  /// No description provided for @myBusinesses.
  ///
  /// In en, this message translates to:
  /// **'My businesses'**
  String get myBusinesses;

  /// No description provided for @myPayments.
  ///
  /// In en, this message translates to:
  /// **'My payments'**
  String get myPayments;

  /// No description provided for @myPersonalAccount.
  ///
  /// In en, this message translates to:
  /// **'My personal account'**
  String get myPersonalAccount;

  /// No description provided for @myPlaces.
  ///
  /// In en, this message translates to:
  /// **'My places'**
  String get myPlaces;

  /// No description provided for @myShifts.
  ///
  /// In en, this message translates to:
  /// **'My shifts'**
  String get myShifts;

  /// No description provided for @myStaysPaymentsAndOrders.
  ///
  /// In en, this message translates to:
  /// **'My stays payments and orders'**
  String get myStaysPaymentsAndOrders;

  /// No description provided for @myTasks.
  ///
  /// In en, this message translates to:
  /// **'My tasks'**
  String get myTasks;

  /// No description provided for @nameBankAccountAndTax.
  ///
  /// In en, this message translates to:
  /// **'Name bank account and tax'**
  String get nameBankAccountAndTax;

  /// No description provided for @nationalIdOptional.
  ///
  /// In en, this message translates to:
  /// **'National ID (optional)'**
  String get nationalIdOptional;

  /// No description provided for @newCheckOutDate.
  ///
  /// In en, this message translates to:
  /// **'New check out date'**
  String get newCheckOutDate;

  /// No description provided for @newMeal.
  ///
  /// In en, this message translates to:
  /// **'New meal'**
  String get newMeal;

  /// No description provided for @newPersonTheyCanSignInLaterWithThisNumber.
  ///
  /// In en, this message translates to:
  /// **'New person they can sign in later with this number'**
  String get newPersonTheyCanSignInLaterWithThisNumber;

  /// No description provided for @newPlace.
  ///
  /// In en, this message translates to:
  /// **'New place'**
  String get newPlace;

  /// No description provided for @newPlacesAreShownToCustomersAfterKhabroomApprovesThem.
  ///
  /// In en, this message translates to:
  /// **'New places are shown to customers after Khabroom approves them'**
  String get newPlacesAreShownToCustomersAfterKhabroomApprovesThem;

  /// No description provided for @newPriceRule.
  ///
  /// In en, this message translates to:
  /// **'New price rule'**
  String get newPriceRule;

  /// No description provided for @newRecord.
  ///
  /// In en, this message translates to:
  /// **'New record'**
  String get newRecord;

  /// No description provided for @newRentIfItChanges.
  ///
  /// In en, this message translates to:
  /// **'New rent if it changes'**
  String get newRentIfItChanges;

  /// No description provided for @newResidentForThisBed.
  ///
  /// In en, this message translates to:
  /// **'New resident for this bed'**
  String get newResidentForThisBed;

  /// No description provided for @newRoomType.
  ///
  /// In en, this message translates to:
  /// **'New room type'**
  String get newRoomType;

  /// No description provided for @noAccountWithThisPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'No account with this phone number'**
  String get noAccountWithThisPhoneNumber;

  /// No description provided for @noApplicationsHere.
  ///
  /// In en, this message translates to:
  /// **'No applications here'**
  String get noApplicationsHere;

  /// No description provided for @noBillsHere.
  ///
  /// In en, this message translates to:
  /// **'No bills here'**
  String get noBillsHere;

  /// No description provided for @noBillsYet.
  ///
  /// In en, this message translates to:
  /// **'No bills yet'**
  String get noBillsYet;

  /// No description provided for @nobodyYet.
  ///
  /// In en, this message translates to:
  /// **'Nobody yet'**
  String get nobodyYet;

  /// No description provided for @noBookingsHere.
  ///
  /// In en, this message translates to:
  /// **'No bookings here'**
  String get noBookingsHere;

  /// No description provided for @noCustomersYetMarkGuestsFromTheirBookingOrContract.
  ///
  /// In en, this message translates to:
  /// **'No customers yet. Mark guests from their booking or contract.'**
  String get noCustomersYetMarkGuestsFromTheirBookingOrContract;

  /// No description provided for @noMealsPlanned.
  ///
  /// In en, this message translates to:
  /// **'No meals planned'**
  String get noMealsPlanned;

  /// No description provided for @noOneHere.
  ///
  /// In en, this message translates to:
  /// **'No one here'**
  String get noOneHere;

  /// No description provided for @noOneWithThisNumberLivesHere.
  ///
  /// In en, this message translates to:
  /// **'No one with this number lives here'**
  String get noOneWithThisNumberLivesHere;

  /// No description provided for @noPayoutsYet.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet'**
  String get noPayoutsYet;

  /// No description provided for @noPlacesHaveBeenAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No places have been added yet'**
  String get noPlacesHaveBeenAddedYet;

  /// No description provided for @noPlacesYet.
  ///
  /// In en, this message translates to:
  /// **'No places yet'**
  String get noPlacesYet;

  /// No description provided for @noPriceRulesEveryNightUsesTheRoomPrice.
  ///
  /// In en, this message translates to:
  /// **'No price rules every night uses the room price'**
  String get noPriceRulesEveryNightUsesTheRoomPrice;

  /// No description provided for @noRoomIsFreeForTheseDates.
  ///
  /// In en, this message translates to:
  /// **'No room is free for these dates'**
  String get noRoomIsFreeForTheseDates;

  /// No description provided for @noRoomsAreAvailableForTheseDates.
  ///
  /// In en, this message translates to:
  /// **'No rooms are available for these dates'**
  String get noRoomsAreAvailableForTheseDates;

  /// No description provided for @noShiftsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'No shifts this week'**
  String get noShiftsThisWeek;

  /// No description provided for @noShow.
  ///
  /// In en, this message translates to:
  /// **'No Show'**
  String get noShow;

  /// No description provided for @nothingDoneYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing done yet'**
  String get nothingDoneYet;

  /// No description provided for @nothingHappenedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing happened yet'**
  String get nothingHappenedYet;

  /// No description provided for @nothingNewSinceTheLastPayout.
  ///
  /// In en, this message translates to:
  /// **'Nothing new since the last payout'**
  String get nothingNewSinceTheLastPayout;

  /// No description provided for @nothingRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded yet'**
  String get nothingRecordedYet;

  /// No description provided for @nothingToDo.
  ///
  /// In en, this message translates to:
  /// **'Nothing to do'**
  String get nothingToDo;

  /// No description provided for @noticesAndRequests.
  ///
  /// In en, this message translates to:
  /// **'Notices and Requests'**
  String get noticesAndRequests;

  /// No description provided for @notPaid.
  ///
  /// In en, this message translates to:
  /// **'Not paid'**
  String get notPaid;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get noTransactions;

  /// No description provided for @notYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get notYet;

  /// No description provided for @numberOfBeds.
  ///
  /// In en, this message translates to:
  /// **'Number of beds'**
  String get numberOfBeds;

  /// No description provided for @occupiedBeds.
  ///
  /// In en, this message translates to:
  /// **'Occupied beds'**
  String get occupiedBeds;

  /// No description provided for @occupiedRooms.
  ///
  /// In en, this message translates to:
  /// **'Occupied rooms'**
  String get occupiedRooms;

  /// No description provided for @onlyOnTheseDays.
  ///
  /// In en, this message translates to:
  /// **'Only on these days'**
  String get onlyOnTheseDays;

  /// No description provided for @openForBooking.
  ///
  /// In en, this message translates to:
  /// **'Open for booking'**
  String get openForBooking;

  /// No description provided for @overdueBills.
  ///
  /// In en, this message translates to:
  /// **'Overdue bills'**
  String get overdueBills;

  /// No description provided for @overTheRoomCapacity.
  ///
  /// In en, this message translates to:
  /// **'Over the room capacity'**
  String get overTheRoomCapacity;

  /// No description provided for @ownerEverything.
  ///
  /// In en, this message translates to:
  /// **'Owner · everything'**
  String get ownerEverything;

  /// No description provided for @paidFullyFromYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Paid fully from your wallet'**
  String get paidFullyFromYourWallet;

  /// No description provided for @paidOut.
  ///
  /// In en, this message translates to:
  /// **'Paid out'**
  String get paidOut;

  /// No description provided for @paidOutDaily.
  ///
  /// In en, this message translates to:
  /// **'Paid out daily'**
  String get paidOutDaily;

  /// No description provided for @payFromWalletFirst.
  ///
  /// In en, this message translates to:
  /// **'Pay from wallet first'**
  String get payFromWalletFirst;

  /// No description provided for @payFromYourWalletBalance.
  ///
  /// In en, this message translates to:
  /// **'Pay from your wallet balance'**
  String get payFromYourWalletBalance;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @payOnlineWithABankCard.
  ///
  /// In en, this message translates to:
  /// **'Pay online with a bank card'**
  String get payOnlineWithABankCard;

  /// No description provided for @payouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get payouts;

  /// No description provided for @payoutsFromKhabroom.
  ///
  /// In en, this message translates to:
  /// **'Payouts from Khabroom'**
  String get payoutsFromKhabroom;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get people;

  /// No description provided for @peoplePerRoom.
  ///
  /// In en, this message translates to:
  /// **'People per room'**
  String get peoplePerRoom;

  /// No description provided for @peopleWhoWantToStay.
  ///
  /// In en, this message translates to:
  /// **'People who want to stay'**
  String get peopleWhoWantToStay;

  /// No description provided for @perNight.
  ///
  /// In en, this message translates to:
  /// **'per night'**
  String get perNight;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInformation;

  /// No description provided for @pickAPlan.
  ///
  /// In en, this message translates to:
  /// **'Pick a plan'**
  String get pickAPlan;

  /// No description provided for @pickARoom.
  ///
  /// In en, this message translates to:
  /// **'Pick a room'**
  String get pickARoom;

  /// No description provided for @pickTheCoverPhotoItIsShownFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick the cover photo it is shown first'**
  String get pickTheCoverPhotoItIsShownFirst;

  /// No description provided for @pickYourDatesToSeePrices.
  ///
  /// In en, this message translates to:
  /// **'Pick your dates to see prices'**
  String get pickYourDatesToSeePrices;

  /// No description provided for @places.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get places;

  /// No description provided for @pleaseChooseTheCity.
  ///
  /// In en, this message translates to:
  /// **'Please choose the city'**
  String get pleaseChooseTheCity;

  /// No description provided for @positionInLine.
  ///
  /// In en, this message translates to:
  /// **'Position in line'**
  String get positionInLine;

  /// No description provided for @priceChangePercent.
  ///
  /// In en, this message translates to:
  /// **'Price change percent'**
  String get priceChangePercent;

  /// No description provided for @pricesAndClosedDays.
  ///
  /// In en, this message translates to:
  /// **'Prices and closed days'**
  String get pricesAndClosedDays;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @propertyInformation.
  ///
  /// In en, this message translates to:
  /// **'Property information'**
  String get propertyInformation;

  /// No description provided for @receivedThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Received this month'**
  String get receivedThisMonth;

  /// No description provided for @receivePayments.
  ///
  /// In en, this message translates to:
  /// **'Receive payments'**
  String get receivePayments;

  /// No description provided for @reception.
  ///
  /// In en, this message translates to:
  /// **'Reception'**
  String get reception;

  /// No description provided for @recordedAPayment.
  ///
  /// In en, this message translates to:
  /// **'Recorded a payment'**
  String get recordedAPayment;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// No description provided for @registerYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'Register your business'**
  String get registerYourBusiness;

  /// No description provided for @removeFromTeam.
  ///
  /// In en, this message translates to:
  /// **'Remove from team'**
  String get removeFromTeam;

  /// No description provided for @renewItToKeepUsingReservationsResidentsAndYourPlaces.
  ///
  /// In en, this message translates to:
  /// **'Renew it to keep using reservations, residents and your places.'**
  String get renewItToKeepUsingReservationsResidentsAndYourPlaces;

  /// No description provided for @renewOrAddASystem.
  ///
  /// In en, this message translates to:
  /// **'Renew or add a system'**
  String get renewOrAddASystem;

  /// No description provided for @rentAndPayments.
  ///
  /// In en, this message translates to:
  /// **'Rent and payments'**
  String get rentAndPayments;

  /// No description provided for @repairsCleaningAndToDos.
  ///
  /// In en, this message translates to:
  /// **'Repairs cleaning and to dos'**
  String get repairsCleaningAndToDos;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @residentsPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Residents phone number'**
  String get residentsPhoneNumber;

  /// No description provided for @roomCapacity.
  ///
  /// In en, this message translates to:
  /// **'Room capacity'**
  String get roomCapacity;

  /// No description provided for @roomNumbers.
  ///
  /// In en, this message translates to:
  /// **'Room numbers'**
  String get roomNumbers;

  /// No description provided for @roomsAndBeds.
  ///
  /// In en, this message translates to:
  /// **'Rooms and beds'**
  String get roomsAndBeds;

  /// No description provided for @roomTypeName.
  ///
  /// In en, this message translates to:
  /// **'Room type name'**
  String get roomTypeName;

  /// No description provided for @rulesAndPolicies.
  ///
  /// In en, this message translates to:
  /// **'Rules and policies'**
  String get rulesAndPolicies;

  /// No description provided for @saveBooking.
  ///
  /// In en, this message translates to:
  /// **'Save booking'**
  String get saveBooking;

  /// No description provided for @saveContract.
  ///
  /// In en, this message translates to:
  /// **'Save contract'**
  String get saveContract;

  /// No description provided for @searchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get searchByName;

  /// No description provided for @seeTheNumbers.
  ///
  /// In en, this message translates to:
  /// **'See the numbers'**
  String get seeTheNumbers;

  /// No description provided for @selectDates.
  ///
  /// In en, this message translates to:
  /// **'Select dates'**
  String get selectDates;

  /// No description provided for @sendYourApplicationFromThisPageOnceTheManagerApprovesItAndSignsTheContractTheContractAndItsMonthlyInvoicesShowUpUnderDormContracts.
  ///
  /// In en, this message translates to:
  /// **'Send your application from this page. Once the manager approves it and signs the contract, the contract and its monthly invoices show up under Dorm contracts.'**
  String get sendYourApplicationFromThisPageOnceTheManagerApprovesItAndSignsTheContractTheContractAndItsMonthlyInvoicesShowUpUnderDormContracts;

  /// No description provided for @sentForReviewItIsShownToCustomersOnceItIsApproved.
  ///
  /// In en, this message translates to:
  /// **'Sent for review. It is shown to customers once it is approved.'**
  String get sentForReviewItIsShownToCustomersOnceItIsApproved;

  /// No description provided for @shiftDone.
  ///
  /// In en, this message translates to:
  /// **'Shift done'**
  String get shiftDone;

  /// No description provided for @shiftsAndTasks.
  ///
  /// In en, this message translates to:
  /// **'Shifts and tasks'**
  String get shiftsAndTasks;

  /// No description provided for @shownAfterKhabroomApprovesIt.
  ///
  /// In en, this message translates to:
  /// **'Shown after Khabroom approves it'**
  String get shownAfterKhabroomApprovesIt;

  /// No description provided for @showToCustomers.
  ///
  /// In en, this message translates to:
  /// **'Show to customers'**
  String get showToCustomers;

  /// No description provided for @signInToSeeYourPayments.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your payments'**
  String get signInToSeeYourPayments;

  /// No description provided for @signInToSeeYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your profile'**
  String get signInToSeeYourProfile;

  /// No description provided for @signInToSeeYourReservations.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your reserVATions'**
  String get signInToSeeYourReservations;

  /// No description provided for @sizeInSquareMeters.
  ///
  /// In en, this message translates to:
  /// **'Size in square meters'**
  String get sizeInSquareMeters;

  /// No description provided for @startingFrom.
  ///
  /// In en, this message translates to:
  /// **'Starting from'**
  String get startingFrom;

  /// No description provided for @startMyBusiness.
  ///
  /// In en, this message translates to:
  /// **'Start my business'**
  String get startMyBusiness;

  /// No description provided for @startsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts on'**
  String get startsOn;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @staying.
  ///
  /// In en, this message translates to:
  /// **'Staying'**
  String get staying;

  /// No description provided for @switchBetweenYourAccountAndYourBusinesses.
  ///
  /// In en, this message translates to:
  /// **'Switch between your account and your businesses'**
  String get switchBetweenYourAccountAndYourBusinesses;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @taxDetails.
  ///
  /// In en, this message translates to:
  /// **'Tax details'**
  String get taxDetails;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @theDayWasClosed.
  ///
  /// In en, this message translates to:
  /// **'The day was closed'**
  String get theDayWasClosed;

  /// No description provided for @theOwnerHasNotGivenYouAccessToAnyPlaceYet.
  ///
  /// In en, this message translates to:
  /// **'The owner has not given you access to any place yet'**
  String get theOwnerHasNotGivenYouAccessToAnyPlaceYet;

  /// No description provided for @thereIsNoFreeBed.
  ///
  /// In en, this message translates to:
  /// **'There is no free bed'**
  String get thereIsNoFreeBed;

  /// No description provided for @theySignInWithThisNumberAndSeeThisBusinessInTheirList.
  ///
  /// In en, this message translates to:
  /// **'They sign in with this number and see this business in their list'**
  String get theySignInWithThisNumberAndSeeThisBusinessInTheirList;

  /// No description provided for @theyWillNoLongerSeeThisBusiness.
  ///
  /// In en, this message translates to:
  /// **'They will no longer see this business'**
  String get theyWillNoLongerSeeThisBusiness;

  /// No description provided for @thisPersonHasAnAccount.
  ///
  /// In en, this message translates to:
  /// **'This person has an account'**
  String get thisPersonHasAnAccount;

  /// No description provided for @thisRoomIsFullForTheseDates.
  ///
  /// In en, this message translates to:
  /// **'This room is full for these dates'**
  String get thisRoomIsFullForTheseDates;

  /// No description provided for @toClean.
  ///
  /// In en, this message translates to:
  /// **'To clean'**
  String get toClean;

  /// No description provided for @toCollect.
  ///
  /// In en, this message translates to:
  /// **'To collect'**
  String get toCollect;

  /// No description provided for @toDo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get toDo;

  /// No description provided for @topUpAmountRange.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount between 1,000 and 50,000,000 tomans.'**
  String get topUpAmountRange;

  /// No description provided for @topUpAndTransactions.
  ///
  /// In en, this message translates to:
  /// **'Top up and transactions'**
  String get topUpAndTransactions;

  /// No description provided for @totalToPay.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get totalToPay;

  /// No description provided for @trial.
  ///
  /// In en, this message translates to:
  /// **'Trial'**
  String get trial;

  /// No description provided for @turnOffToHideItForAWhile.
  ///
  /// In en, this message translates to:
  /// **'Turn off to hide it for a while'**
  String get turnOffToHideItForAWhile;

  /// No description provided for @unpaidBills.
  ///
  /// In en, this message translates to:
  /// **'Unpaid bills'**
  String get unpaidBills;

  /// No description provided for @vipAndBlacklist.
  ///
  /// In en, this message translates to:
  /// **'VIP and blacklist'**
  String get vipAndBlacklist;

  /// No description provided for @visitorPhone.
  ///
  /// In en, this message translates to:
  /// **'Visitor phone'**
  String get visitorPhone;

  /// No description provided for @visitorsLeavesAndNotices.
  ///
  /// In en, this message translates to:
  /// **'Visitors leaves and notices'**
  String get visitorsLeavesAndNotices;

  /// No description provided for @waitingForPayment.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment'**
  String get waitingForPayment;

  /// No description provided for @waitingForPayout.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payout'**
  String get waitingForPayout;

  /// No description provided for @walletAndCard.
  ///
  /// In en, this message translates to:
  /// **'Wallet and card'**
  String get walletAndCard;

  /// No description provided for @wantsToComeFrom.
  ///
  /// In en, this message translates to:
  /// **'Wants to come from'**
  String get wantsToComeFrom;

  /// No description provided for @weSentACodeTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a code to'**
  String get weSentACodeTo;

  /// No description provided for @whatCustomersSee.
  ///
  /// In en, this message translates to:
  /// **'What customers see'**
  String get whatCustomersSee;

  /// No description provided for @whatIsItFor.
  ///
  /// In en, this message translates to:
  /// **'What is it for'**
  String get whatIsItFor;

  /// No description provided for @whatIsOnTheMenu.
  ///
  /// In en, this message translates to:
  /// **'What is on the menu'**
  String get whatIsOnTheMenu;

  /// No description provided for @whatNeedsDoing.
  ///
  /// In en, this message translates to:
  /// **'What needs doing'**
  String get whatNeedsDoing;

  /// No description provided for @whatResidentsSay.
  ///
  /// In en, this message translates to:
  /// **'What residents say'**
  String get whatResidentsSay;

  /// No description provided for @whatsHappeningToday.
  ///
  /// In en, this message translates to:
  /// **'Whats happening today'**
  String get whatsHappeningToday;

  /// No description provided for @whatWasDone.
  ///
  /// In en, this message translates to:
  /// **'What was done'**
  String get whatWasDone;

  /// No description provided for @whatYouHave.
  ///
  /// In en, this message translates to:
  /// **'What you have'**
  String get whatYouHave;

  /// No description provided for @whereAreYouStaying.
  ///
  /// In en, this message translates to:
  /// **'Where are you staying?'**
  String get whereAreYouStaying;

  /// No description provided for @whereDoYouWantToWork.
  ///
  /// In en, this message translates to:
  /// **'Where do you want to work'**
  String get whereDoYouWantToWork;

  /// No description provided for @whereShouldWePayYou.
  ///
  /// In en, this message translates to:
  /// **'Where should we pay you'**
  String get whereShouldWePayYou;

  /// No description provided for @who.
  ///
  /// In en, this message translates to:
  /// **'Who'**
  String get who;

  /// No description provided for @whoDidWhat.
  ///
  /// In en, this message translates to:
  /// **'Who did what'**
  String get whoDidWhat;

  /// No description provided for @whoIsComing.
  ///
  /// In en, this message translates to:
  /// **'Who is coming'**
  String get whoIsComing;

  /// No description provided for @whoIsIt.
  ///
  /// In en, this message translates to:
  /// **'Who is it'**
  String get whoIsIt;

  /// No description provided for @whoSleepsWhere.
  ///
  /// In en, this message translates to:
  /// **'Who sleeps where'**
  String get whoSleepsWhere;

  /// No description provided for @whoWorksWhen.
  ///
  /// In en, this message translates to:
  /// **'Who works when'**
  String get whoWorksWhen;

  /// No description provided for @youAreOnTheFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'You are on the free trial'**
  String get youAreOnTheFreeTrial;

  /// No description provided for @youCanAddDormsAndHotelsToItLater.
  ///
  /// In en, this message translates to:
  /// **'You can add dorms and hotels to it later'**
  String get youCanAddDormsAndHotelsToItLater;

  /// No description provided for @youHaveNoContracts.
  ///
  /// In en, this message translates to:
  /// **'You have no contracts'**
  String get youHaveNoContracts;

  /// No description provided for @youHaveNoInvoices.
  ///
  /// In en, this message translates to:
  /// **'You have no invoices'**
  String get youHaveNoInvoices;

  /// No description provided for @youHaveNothingToPay.
  ///
  /// In en, this message translates to:
  /// **'You have nothing to pay'**
  String get youHaveNothingToPay;

  /// No description provided for @yourPlanDoesNotIncludeAnyPlaceTypeAddTheHotelOrDormSystemToIt.
  ///
  /// In en, this message translates to:
  /// **'Your plan does not include any place type. Add the hotel or dorm system to it.'**
  String get yourPlanDoesNotIncludeAnyPlaceTypeAddTheHotelOrDormSystemToIt;

  /// No description provided for @yourReservationIsRegistered.
  ///
  /// In en, this message translates to:
  /// **'Your reservation is registered'**
  String get yourReservationIsRegistered;

  /// No description provided for @yourReviewHelpsOtherGuests.
  ///
  /// In en, this message translates to:
  /// **'Your review helps other guests'**
  String get yourReviewHelpsOtherGuests;

  /// No description provided for @yourShiftToday.
  ///
  /// In en, this message translates to:
  /// **'Your shift today'**
  String get yourShiftToday;

  /// No description provided for @yourSubscriptionHasEnded.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has ended'**
  String get yourSubscriptionHasEnded;

  /// No description provided for @yourSubscriptionHasEndedRenewItToAddPlaces.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has ended. Renew it to add places.'**
  String get yourSubscriptionHasEndedRenewItToAddPlaces;

  /// No description provided for @yourWalletIsChargedOnlyAfterTheCardPaymentSucceeds.
  ///
  /// In en, this message translates to:
  /// **'Your wallet is charged only after the card payment succeeds'**
  String get yourWalletIsChargedOnlyAfterTheCardPaymentSucceeds;

  /// No description provided for @youStartWithTheFreeTrialAndPayWhenItEnds.
  ///
  /// In en, this message translates to:
  /// **'You start with the free trial and pay when it ends'**
  String get youStartWithTheFreeTrialAndPayWhenItEnds;

  /// No description provided for @absBrakes.
  ///
  /// In en, this message translates to:
  /// **'ABS brakes'**
  String get absBrakes;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @acceptsASwap.
  ///
  /// In en, this message translates to:
  /// **'Accepts a swap'**
  String get acceptsASwap;

  /// No description provided for @accident.
  ///
  /// In en, this message translates to:
  /// **'Accident'**
  String get accident;

  /// No description provided for @accidentFree.
  ///
  /// In en, this message translates to:
  /// **'Accident free'**
  String get accidentFree;

  /// No description provided for @adaptiveCruiseControl.
  ///
  /// In en, this message translates to:
  /// **'Adaptive cruise control'**
  String get adaptiveCruiseControl;

  /// No description provided for @airbags.
  ///
  /// In en, this message translates to:
  /// **'Airbags'**
  String get airbags;

  /// No description provided for @alloyWheels.
  ///
  /// In en, this message translates to:
  /// **'Alloy wheels'**
  String get alloyWheels;

  /// No description provided for @allWheelDrive.
  ///
  /// In en, this message translates to:
  /// **'All wheel drive'**
  String get allWheelDrive;

  /// No description provided for @architect.
  ///
  /// In en, this message translates to:
  /// **'Architect'**
  String get architect;

  /// No description provided for @arrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get arrived;

  /// No description provided for @auction.
  ///
  /// In en, this message translates to:
  /// **'Auction'**
  String get auction;

  /// No description provided for @auctionFee.
  ///
  /// In en, this message translates to:
  /// **'Auction fee'**
  String get auctionFee;

  /// No description provided for @automaticGearbox.
  ///
  /// In en, this message translates to:
  /// **'Automatic gearbox'**
  String get automaticGearbox;

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @basket.
  ///
  /// In en, this message translates to:
  /// **'Basket'**
  String get basket;

  /// No description provided for @battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get battery;

  /// No description provided for @batteryCharging.
  ///
  /// In en, this message translates to:
  /// **'Battery charging'**
  String get batteryCharging;

  /// No description provided for @bicycle.
  ///
  /// In en, this message translates to:
  /// **'Bicycle'**
  String get bicycle;

  /// No description provided for @blindSpotMonitor.
  ///
  /// In en, this message translates to:
  /// **'Blind spot monitor'**
  String get blindSpotMonitor;

  /// No description provided for @bluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get bluetooth;

  /// No description provided for @buildingWorks.
  ///
  /// In en, this message translates to:
  /// **'Building works'**
  String get buildingWorks;

  /// No description provided for @bus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get bus;

  /// No description provided for @buyAndSell.
  ///
  /// In en, this message translates to:
  /// **'Buy and sell'**
  String get buyAndSell;

  /// No description provided for @camper.
  ///
  /// In en, this message translates to:
  /// **'Camper'**
  String get camper;

  /// No description provided for @cancelledByTheProvider.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by the provider'**
  String get cancelledByTheProvider;

  /// No description provided for @car.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get car;

  /// No description provided for @carDealer.
  ///
  /// In en, this message translates to:
  /// **'Car dealer'**
  String get carDealer;

  /// No description provided for @carplay.
  ///
  /// In en, this message translates to:
  /// **'CarPlay'**
  String get carplay;

  /// No description provided for @carRental.
  ///
  /// In en, this message translates to:
  /// **'Car rental'**
  String get carRental;

  /// No description provided for @childSeatAnchors.
  ///
  /// In en, this message translates to:
  /// **'Child seat anchors'**
  String get childSeatAnchors;

  /// No description provided for @clearanceCertificates.
  ///
  /// In en, this message translates to:
  /// **'Clearance certificates'**
  String get clearanceCertificates;

  /// No description provided for @cng.
  ///
  /// In en, this message translates to:
  /// **'CNG'**
  String get cng;

  /// No description provided for @comesToYou.
  ///
  /// In en, this message translates to:
  /// **'Comes to you'**
  String get comesToYou;

  /// No description provided for @contested.
  ///
  /// In en, this message translates to:
  /// **'Contested'**
  String get contested;

  /// No description provided for @convertible.
  ///
  /// In en, this message translates to:
  /// **'Convertible'**
  String get convertible;

  /// No description provided for @cosmetic.
  ///
  /// In en, this message translates to:
  /// **'Cosmetic'**
  String get cosmetic;

  /// No description provided for @coupe.
  ///
  /// In en, this message translates to:
  /// **'Coupe'**
  String get coupe;

  /// No description provided for @cruiseControl.
  ///
  /// In en, this message translates to:
  /// **'Cruise control'**
  String get cruiseControl;

  /// No description provided for @dealerServiced.
  ///
  /// In en, this message translates to:
  /// **'Dealer serviced'**
  String get dealerServiced;

  /// No description provided for @declined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declined;

  /// No description provided for @deliversToTheBuyer.
  ///
  /// In en, this message translates to:
  /// **'Delivers to the buyer'**
  String get deliversToTheBuyer;

  /// No description provided for @deliveryToYourPlace.
  ///
  /// In en, this message translates to:
  /// **'Delivery to your place'**
  String get deliveryToYourPlace;

  /// No description provided for @depositPayment.
  ///
  /// In en, this message translates to:
  /// **'Deposit payment'**
  String get depositPayment;

  /// No description provided for @diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis'**
  String get diagnosis;

  /// No description provided for @diesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get diesel;

  /// No description provided for @disputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get disputed;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @doesNotFit.
  ///
  /// In en, this message translates to:
  /// **'Does not fit'**
  String get doesNotFit;

  /// No description provided for @drivingLesson.
  ///
  /// In en, this message translates to:
  /// **'Driving lesson'**
  String get drivingLesson;

  /// No description provided for @drivingSchool.
  ///
  /// In en, this message translates to:
  /// **'Driving school'**
  String get drivingSchool;

  /// No description provided for @electric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get electric;

  /// No description provided for @electricBicycle.
  ///
  /// In en, this message translates to:
  /// **'Electric bicycle'**
  String get electricBicycle;

  /// No description provided for @electricVehicleInspection.
  ///
  /// In en, this message translates to:
  /// **'Electric vehicle inspection'**
  String get electricVehicleInspection;

  /// No description provided for @emergencyWork.
  ///
  /// In en, this message translates to:
  /// **'Emergency work'**
  String get emergencyWork;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @engineer.
  ///
  /// In en, this message translates to:
  /// **'Engineer'**
  String get engineer;

  /// No description provided for @entryAllowed.
  ///
  /// In en, this message translates to:
  /// **'Entry allowed'**
  String get entryAllowed;

  /// No description provided for @equipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipment;

  /// No description provided for @estateCar.
  ///
  /// In en, this message translates to:
  /// **'Estate car'**
  String get estateCar;

  /// No description provided for @extraDriver.
  ///
  /// In en, this message translates to:
  /// **'Extra driver'**
  String get extraDriver;

  /// No description provided for @extraGuest.
  ///
  /// In en, this message translates to:
  /// **'Extra guest'**
  String get extraGuest;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @finalReport.
  ///
  /// In en, this message translates to:
  /// **'Final report'**
  String get finalReport;

  /// No description provided for @fine.
  ///
  /// In en, this message translates to:
  /// **'Fine'**
  String get fine;

  /// No description provided for @firstRegistration.
  ///
  /// In en, this message translates to:
  /// **'First registration'**
  String get firstRegistration;

  /// No description provided for @flatTyre.
  ///
  /// In en, this message translates to:
  /// **'Flat tyre'**
  String get flatTyre;

  /// No description provided for @frontBrakePads.
  ///
  /// In en, this message translates to:
  /// **'Front brake pads'**
  String get frontBrakePads;

  /// No description provided for @frontWheelDrive.
  ///
  /// In en, this message translates to:
  /// **'Front wheel drive'**
  String get frontWheelDrive;

  /// No description provided for @fuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuel;

  /// No description provided for @fuelDelivery.
  ///
  /// In en, this message translates to:
  /// **'Fuel delivery'**
  String get fuelDelivery;

  /// No description provided for @fullInspection.
  ///
  /// In en, this message translates to:
  /// **'Full inspection'**
  String get fullInspection;

  /// No description provided for @fullToFull.
  ///
  /// In en, this message translates to:
  /// **'Full to full'**
  String get fullToFull;

  /// No description provided for @fullyElectric.
  ///
  /// In en, this message translates to:
  /// **'Fully electric'**
  String get fullyElectric;

  /// No description provided for @garage.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get garage;

  /// No description provided for @hatchback.
  ///
  /// In en, this message translates to:
  /// **'Hatchback'**
  String get hatchback;

  /// No description provided for @heatedSeats.
  ///
  /// In en, this message translates to:
  /// **'Heated seats'**
  String get heatedSeats;

  /// No description provided for @helmet.
  ///
  /// In en, this message translates to:
  /// **'Helmet'**
  String get helmet;

  /// No description provided for @hourlyRental.
  ///
  /// In en, this message translates to:
  /// **'Hourly rental'**
  String get hourlyRental;

  /// No description provided for @hybrid.
  ///
  /// In en, this message translates to:
  /// **'Hybrid'**
  String get hybrid;

  /// No description provided for @includedInThePrice.
  ///
  /// In en, this message translates to:
  /// **'Included in the price'**
  String get includedInThePrice;

  /// No description provided for @insuranceCover.
  ///
  /// In en, this message translates to:
  /// **'Insurance cover'**
  String get insuranceCover;

  /// No description provided for @insuranceVerified.
  ///
  /// In en, this message translates to:
  /// **'Insurance verified'**
  String get insuranceVerified;

  /// No description provided for @inTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get inTransit;

  /// No description provided for @itIsBroken.
  ///
  /// In en, this message translates to:
  /// **'It is broken'**
  String get itIsBroken;

  /// No description provided for @jumpStart.
  ///
  /// In en, this message translates to:
  /// **'Jump start'**
  String get jumpStart;

  /// No description provided for @keptForYou.
  ///
  /// In en, this message translates to:
  /// **'Kept for you'**
  String get keptForYou;

  /// No description provided for @keyLeftInside.
  ///
  /// In en, this message translates to:
  /// **'Key left inside'**
  String get keyLeftInside;

  /// No description provided for @keylessEntry.
  ///
  /// In en, this message translates to:
  /// **'Keyless entry'**
  String get keylessEntry;

  /// No description provided for @kickScooter.
  ///
  /// In en, this message translates to:
  /// **'Kick scooter'**
  String get kickScooter;

  /// No description provided for @kilometer.
  ///
  /// In en, this message translates to:
  /// **'Kilometer'**
  String get kilometer;

  /// No description provided for @laneAssist.
  ///
  /// In en, this message translates to:
  /// **'Lane assist'**
  String get laneAssist;

  /// No description provided for @lateCancellation.
  ///
  /// In en, this message translates to:
  /// **'Late cancellation'**
  String get lateCancellation;

  /// No description provided for @leatherSeats.
  ///
  /// In en, this message translates to:
  /// **'Leather seats'**
  String get leatherSeats;

  /// No description provided for @lock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get lock;

  /// No description provided for @longRental.
  ///
  /// In en, this message translates to:
  /// **'Long rental'**
  String get longRental;

  /// No description provided for @lpg.
  ///
  /// In en, this message translates to:
  /// **'LPG'**
  String get lpg;

  /// No description provided for @maintenanceService.
  ///
  /// In en, this message translates to:
  /// **'Maintenance service'**
  String get maintenanceService;

  /// No description provided for @manualGearbox.
  ///
  /// In en, this message translates to:
  /// **'Manual gearbox'**
  String get manualGearbox;

  /// No description provided for @mile.
  ///
  /// In en, this message translates to:
  /// **'Mile'**
  String get mile;

  /// No description provided for @minivan.
  ///
  /// In en, this message translates to:
  /// **'Minivan'**
  String get minivan;

  /// No description provided for @minor.
  ///
  /// In en, this message translates to:
  /// **'Minor'**
  String get minor;

  /// No description provided for @mortgageBroker.
  ///
  /// In en, this message translates to:
  /// **'Mortgage broker'**
  String get mortgageBroker;

  /// No description provided for @motorcycle.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle'**
  String get motorcycle;

  /// No description provided for @motorScooter.
  ///
  /// In en, this message translates to:
  /// **'Motor scooter'**
  String get motorScooter;

  /// No description provided for @navigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navigation;

  /// No description provided for @needsYourApproval.
  ///
  /// In en, this message translates to:
  /// **'Needs your approval'**
  String get needsYourApproval;

  /// No description provided for @newDriversWelcome.
  ///
  /// In en, this message translates to:
  /// **'New drivers welcome'**
  String get newDriversWelcome;

  /// No description provided for @nightAway.
  ///
  /// In en, this message translates to:
  /// **'Night away'**
  String get nightAway;

  /// No description provided for @notRecommended.
  ///
  /// In en, this message translates to:
  /// **'Not recommended'**
  String get notRecommended;

  /// No description provided for @notWanted.
  ///
  /// In en, this message translates to:
  /// **'Not wanted'**
  String get notWanted;

  /// No description provided for @oilChange.
  ///
  /// In en, this message translates to:
  /// **'Oil change'**
  String get oilChange;

  /// No description provided for @oneOwner.
  ///
  /// In en, this message translates to:
  /// **'One owner'**
  String get oneOwner;

  /// No description provided for @onTheWaitingList.
  ///
  /// In en, this message translates to:
  /// **'On the waiting list'**
  String get onTheWaitingList;

  /// No description provided for @orderItems.
  ///
  /// In en, this message translates to:
  /// **'Order items'**
  String get orderItems;

  /// No description provided for @ownerChange.
  ///
  /// In en, this message translates to:
  /// **'Owner change'**
  String get ownerChange;

  /// No description provided for @parkingSensors.
  ///
  /// In en, this message translates to:
  /// **'Parking sensors'**
  String get parkingSensors;

  /// No description provided for @parts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get parts;

  /// No description provided for @partsSeller.
  ///
  /// In en, this message translates to:
  /// **'Parts seller'**
  String get partsSeller;

  /// No description provided for @pausedMinutes.
  ///
  /// In en, this message translates to:
  /// **'Paused minutes'**
  String get pausedMinutes;

  /// No description provided for @petrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol'**
  String get petrol;

  /// No description provided for @pickupTruck.
  ///
  /// In en, this message translates to:
  /// **'Pickup truck'**
  String get pickupTruck;

  /// No description provided for @plugInHybrid.
  ///
  /// In en, this message translates to:
  /// **'Plug-in hybrid'**
  String get plugInHybrid;

  /// No description provided for @powerOfAttorney.
  ///
  /// In en, this message translates to:
  /// **'Power of attorney'**
  String get powerOfAttorney;

  /// No description provided for @preparingTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Preparing the order'**
  String get preparingTheOrder;

  /// No description provided for @profileApproved.
  ///
  /// In en, this message translates to:
  /// **'Profile approved'**
  String get profileApproved;

  /// No description provided for @profileDraft.
  ///
  /// In en, this message translates to:
  /// **'Profile draft'**
  String get profileDraft;

  /// No description provided for @profileInReview.
  ///
  /// In en, this message translates to:
  /// **'Profile in review'**
  String get profileInReview;

  /// No description provided for @profileRejected.
  ///
  /// In en, this message translates to:
  /// **'Profile rejected'**
  String get profileRejected;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @purchaseOrder.
  ///
  /// In en, this message translates to:
  /// **'Purchase order'**
  String get purchaseOrder;

  /// No description provided for @quickInspection.
  ///
  /// In en, this message translates to:
  /// **'Quick inspection'**
  String get quickInspection;

  /// No description provided for @rearBrakePads.
  ///
  /// In en, this message translates to:
  /// **'Rear brake pads'**
  String get rearBrakePads;

  /// No description provided for @rearCamera.
  ///
  /// In en, this message translates to:
  /// **'Rear camera'**
  String get rearCamera;

  /// No description provided for @rearWheelDrive.
  ///
  /// In en, this message translates to:
  /// **'Rear wheel drive'**
  String get rearWheelDrive;

  /// No description provided for @reasonNeeded.
  ///
  /// In en, this message translates to:
  /// **'Reason needed'**
  String get reasonNeeded;

  /// No description provided for @receivedBack.
  ///
  /// In en, this message translates to:
  /// **'Received back'**
  String get receivedBack;

  /// No description provided for @refunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get refunded;

  /// No description provided for @refused.
  ///
  /// In en, this message translates to:
  /// **'Refused'**
  String get refused;

  /// No description provided for @released.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get released;

  /// No description provided for @rentalsWithoutDeposit.
  ///
  /// In en, this message translates to:
  /// **'Rentals without deposit'**
  String get rentalsWithoutDeposit;

  /// No description provided for @repair.
  ///
  /// In en, this message translates to:
  /// **'Repair'**
  String get repair;

  /// No description provided for @repairFirst.
  ///
  /// In en, this message translates to:
  /// **'Repair first'**
  String get repairFirst;

  /// No description provided for @rescuesPerYear.
  ///
  /// In en, this message translates to:
  /// **'Rescues per year'**
  String get rescuesPerYear;

  /// No description provided for @returnAsked.
  ///
  /// In en, this message translates to:
  /// **'Return asked'**
  String get returnAsked;

  /// No description provided for @returnElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Return elsewhere'**
  String get returnElsewhere;

  /// No description provided for @returnIsLate.
  ///
  /// In en, this message translates to:
  /// **'Return is late'**
  String get returnIsLate;

  /// No description provided for @roadsideHelp.
  ///
  /// In en, this message translates to:
  /// **'Roadside help'**
  String get roadsideHelp;

  /// No description provided for @roadworthyTest.
  ///
  /// In en, this message translates to:
  /// **'Roadworthy test'**
  String get roadworthyTest;

  /// No description provided for @roofRack.
  ///
  /// In en, this message translates to:
  /// **'Roof rack'**
  String get roofRack;

  /// No description provided for @roomInspection.
  ///
  /// In en, this message translates to:
  /// **'Room inspection'**
  String get roomInspection;

  /// No description provided for @ruleViolation.
  ///
  /// In en, this message translates to:
  /// **'Rule violation'**
  String get ruleViolation;

  /// No description provided for @safePayment.
  ///
  /// In en, this message translates to:
  /// **'Safe payment'**
  String get safePayment;

  /// No description provided for @sameToSame.
  ///
  /// In en, this message translates to:
  /// **'Same to same'**
  String get sameToSame;

  /// No description provided for @sedan.
  ///
  /// In en, this message translates to:
  /// **'Sedan'**
  String get sedan;

  /// No description provided for @serious.
  ///
  /// In en, this message translates to:
  /// **'Serious'**
  String get serious;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @shippingFee.
  ///
  /// In en, this message translates to:
  /// **'Shipping fee'**
  String get shippingFee;

  /// No description provided for @signed.
  ///
  /// In en, this message translates to:
  /// **'Signed'**
  String get signed;

  /// No description provided for @spareWheel.
  ///
  /// In en, this message translates to:
  /// **'Spare wheel'**
  String get spareWheel;

  /// No description provided for @staffMembers.
  ///
  /// In en, this message translates to:
  /// **'Staff members'**
  String get staffMembers;

  /// No description provided for @stayPrice.
  ///
  /// In en, this message translates to:
  /// **'Stay price'**
  String get stayPrice;

  /// No description provided for @sunroof.
  ///
  /// In en, this message translates to:
  /// **'Sunroof'**
  String get sunroof;

  /// No description provided for @suv.
  ///
  /// In en, this message translates to:
  /// **'SUV'**
  String get suv;

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get tax;

  /// No description provided for @testDrive.
  ///
  /// In en, this message translates to:
  /// **'Test drive'**
  String get testDrive;

  /// No description provided for @timeSlot.
  ///
  /// In en, this message translates to:
  /// **'Time slot'**
  String get timeSlot;

  /// No description provided for @toll.
  ///
  /// In en, this message translates to:
  /// **'Toll'**
  String get toll;

  /// No description provided for @towBar.
  ///
  /// In en, this message translates to:
  /// **'Tow bar'**
  String get towBar;

  /// No description provided for @towing.
  ///
  /// In en, this message translates to:
  /// **'Towing'**
  String get towing;

  /// No description provided for @trailer.
  ///
  /// In en, this message translates to:
  /// **'Trailer'**
  String get trailer;

  /// No description provided for @truck.
  ///
  /// In en, this message translates to:
  /// **'Truck'**
  String get truck;

  /// No description provided for @tyreChange.
  ///
  /// In en, this message translates to:
  /// **'Tyre change'**
  String get tyreChange;

  /// No description provided for @unlimitedMileage.
  ///
  /// In en, this message translates to:
  /// **'Unlimited mileage'**
  String get unlimitedMileage;

  /// No description provided for @unlockFee.
  ///
  /// In en, this message translates to:
  /// **'Unlock fee'**
  String get unlockFee;

  /// No description provided for @unsold.
  ///
  /// In en, this message translates to:
  /// **'Unsold'**
  String get unsold;

  /// No description provided for @van.
  ///
  /// In en, this message translates to:
  /// **'Van'**
  String get van;

  /// No description provided for @vehicleInExchange.
  ///
  /// In en, this message translates to:
  /// **'Vehicle in exchange'**
  String get vehicleInExchange;

  /// No description provided for @vehicleInspectionReport.
  ///
  /// In en, this message translates to:
  /// **'Vehicle inspection report'**
  String get vehicleInspectionReport;

  /// No description provided for @vehicleInspector.
  ///
  /// In en, this message translates to:
  /// **'Vehicle inspector'**
  String get vehicleInspector;

  /// No description provided for @vehicleListings.
  ///
  /// In en, this message translates to:
  /// **'Vehicle listings'**
  String get vehicleListings;

  /// No description provided for @vehicleReceived.
  ///
  /// In en, this message translates to:
  /// **'Vehicle received'**
  String get vehicleReceived;

  /// No description provided for @vehicleReturned.
  ///
  /// In en, this message translates to:
  /// **'Vehicle returned'**
  String get vehicleReturned;

  /// No description provided for @visitor.
  ///
  /// In en, this message translates to:
  /// **'Visitor'**
  String get visitor;

  /// No description provided for @warranty.
  ///
  /// In en, this message translates to:
  /// **'Warranty'**
  String get warranty;

  /// No description provided for @wheelAlignment.
  ///
  /// In en, this message translates to:
  /// **'Wheel alignment'**
  String get wheelAlignment;

  /// No description provided for @wiperBlades.
  ///
  /// In en, this message translates to:
  /// **'Wiper blades'**
  String get wiperBlades;

  /// No description provided for @withoutAnAppointment.
  ///
  /// In en, this message translates to:
  /// **'Without an appointment'**
  String get withoutAnAppointment;

  /// No description provided for @womanProvider.
  ///
  /// In en, this message translates to:
  /// **'Woman provider'**
  String get womanProvider;

  /// No description provided for @workdaysOnly.
  ///
  /// In en, this message translates to:
  /// **'Workdays only'**
  String get workdaysOnly;

  /// No description provided for @workplace.
  ///
  /// In en, this message translates to:
  /// **'Workplace'**
  String get workplace;

  /// No description provided for @wrongItem.
  ///
  /// In en, this message translates to:
  /// **'Wrong item'**
  String get wrongItem;

  /// No description provided for @areYouSureYouWantToDeleteAllCachedFilesFromYourDevice.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all cached files from your device?'**
  String get areYouSureYouWantToDeleteAllCachedFilesFromYourDevice;

  /// No description provided for @areYouSureYouWantToDeleteName.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String areYouSureYouWantToDeleteName(Object name);

  /// No description provided for @clearStorageUsedByApp.
  ///
  /// In en, this message translates to:
  /// **'Clear storage used by app'**
  String get clearStorageUsedByApp;

  /// No description provided for @dataFetchedCount.
  ///
  /// In en, this message translates to:
  /// **'Data fetched ({count})'**
  String dataFetchedCount(Object count);

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @downloadingPercentTapToCancel.
  ///
  /// In en, this message translates to:
  /// **'Downloading... {percent}% (tap to cancel)'**
  String downloadingPercentTapToCancel(Object percent);

  /// No description provided for @eBooks.
  ///
  /// In en, this message translates to:
  /// **'EBooks'**
  String get eBooks;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @errorReadingItem.
  ///
  /// In en, this message translates to:
  /// **'Error reading {item}'**
  String errorReadingItem(Object item);

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @invalidServerResponse.
  ///
  /// In en, this message translates to:
  /// **'Invalid server response'**
  String get invalidServerResponse;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @nameDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted successfully'**
  String nameDeletedSuccessfully(Object name);

  /// No description provided for @nameDownloadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'{name} downloaded successfully'**
  String nameDownloadedSuccessfully(Object name);

  /// No description provided for @noEBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No eBooks found'**
  String get noEBooksFound;

  /// No description provided for @noFilesToDelete.
  ///
  /// In en, this message translates to:
  /// **'No files to delete'**
  String get noFilesToDelete;

  /// No description provided for @noVideosFound.
  ///
  /// In en, this message translates to:
  /// **'No videos found'**
  String get noVideosFound;

  /// No description provided for @sizeCanBeFreed.
  ///
  /// In en, this message translates to:
  /// **'{size} can be freed'**
  String sizeCanBeFreed(Object size);

  /// No description provided for @sizeDeletedFromYourDevice.
  ///
  /// In en, this message translates to:
  /// **'{size} deleted from your device.'**
  String sizeDeletedFromYourDevice(Object size);

  /// No description provided for @someFilesCouldNotBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Some files could not be deleted'**
  String get someFilesCouldNotBeDeleted;

  /// No description provided for @someItemsCouldNotBeLoadedTapRefreshToTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Some items could not be loaded. Tap Refresh to try again.'**
  String get someItemsCouldNotBeLoadedTapRefreshToTryAgain;

  /// No description provided for @thisItemIsNotAvailableRightNowTapRefreshAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'This item is not available right now. Tap Refresh and try again.'**
  String get thisItemIsNotAvailableRightNowTapRefreshAndTryAgain;

  /// No description provided for @videosAndVoices.
  ///
  /// In en, this message translates to:
  /// **'Videos & Voices'**
  String get videosAndVoices;

  /// No description provided for @zeroBytesAllocated.
  ///
  /// In en, this message translates to:
  /// **'Zero bytes allocated'**
  String get zeroBytesAllocated;

  /// No description provided for @addPhotosOfThePlace.
  ///
  /// In en, this message translates to:
  /// **'At least 3 photos of the courts and facilities'**
  String get addPhotosOfThePlace;

  /// No description provided for @addressOnMap.
  ///
  /// In en, this message translates to:
  /// **'Address on the map'**
  String get addressOnMap;

  /// No description provided for @addSet.
  ///
  /// In en, this message translates to:
  /// **'+ Set'**
  String get addSet;

  /// No description provided for @addSpecialPrice.
  ///
  /// In en, this message translates to:
  /// **'Add a special price'**
  String get addSpecialPrice;

  /// No description provided for @addYourFirstCourt.
  ///
  /// In en, this message translates to:
  /// **'Add your first court so players can book it'**
  String get addYourFirstCourt;

  /// No description provided for @advancePerGroup.
  ///
  /// In en, this message translates to:
  /// **'Advance per group'**
  String get advancePerGroup;

  /// No description provided for @allowPayingAtTheVenue.
  ///
  /// In en, this message translates to:
  /// **'Players may pay at the venue'**
  String get allowPayingAtTheVenue;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get alreadyHaveAnAccount;

  /// No description provided for @amenityCafe.
  ///
  /// In en, this message translates to:
  /// **'Café'**
  String get amenityCafe;

  /// No description provided for @amenityIndoor.
  ///
  /// In en, this message translates to:
  /// **'Indoor'**
  String get amenityIndoor;

  /// No description provided for @amenityLight.
  ///
  /// In en, this message translates to:
  /// **'Floodlights'**
  String get amenityLight;

  /// No description provided for @amenityLocker.
  ///
  /// In en, this message translates to:
  /// **'Lockers'**
  String get amenityLocker;

  /// No description provided for @amenityRent.
  ///
  /// In en, this message translates to:
  /// **'Racket rental'**
  String get amenityRent;

  /// No description provided for @amenityShower.
  ///
  /// In en, this message translates to:
  /// **'Showers'**
  String get amenityShower;

  /// No description provided for @americanoDescription.
  ///
  /// In en, this message translates to:
  /// **'Partners rotate every round; individual points add up.'**
  String get americanoDescription;

  /// No description provided for @approveWhoJoins.
  ///
  /// In en, this message translates to:
  /// **'I approve who joins'**
  String get approveWhoJoins;

  /// No description provided for @badges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badges;

  /// No description provided for @beTheFirstToReply.
  ///
  /// In en, this message translates to:
  /// **'Be the first to reply'**
  String get beTheFirstToReply;

  /// No description provided for @blockDescription.
  ///
  /// In en, this message translates to:
  /// **'They won\'t see your posts or message you, and you won\'t see theirs.'**
  String get blockDescription;

  /// No description provided for @blocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blocked;

  /// No description provided for @blockedUsers.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get blockedUsers;

  /// No description provided for @bookACourt.
  ///
  /// In en, this message translates to:
  /// **'Book a court'**
  String get bookACourt;

  /// No description provided for @bookedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Booked!'**
  String get bookedSuccessfully;

  /// No description provided for @bookingsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Bookings this month'**
  String get bookingsThisMonth;

  /// No description provided for @boxes.
  ///
  /// In en, this message translates to:
  /// **'Boxes'**
  String get boxes;

  /// No description provided for @boxNumber.
  ///
  /// In en, this message translates to:
  /// **'Box {number}'**
  String boxNumber(Object number);

  /// No description provided for @boxSize.
  ///
  /// In en, this message translates to:
  /// **'Players per box'**
  String get boxSize;

  /// No description provided for @bracket.
  ///
  /// In en, this message translates to:
  /// **'Bracket'**
  String get bracket;

  /// No description provided for @byLevel.
  ///
  /// In en, this message translates to:
  /// **'By level'**
  String get byLevel;

  /// No description provided for @byPoints.
  ///
  /// In en, this message translates to:
  /// **'By points'**
  String get byPoints;

  /// No description provided for @cancelBookingPolicy.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation until {hours} hours before; after that a part of the price is kept.'**
  String cancelBookingPolicy(Object hours);

  /// No description provided for @challenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get challenge;

  /// No description provided for @chatWithHost.
  ///
  /// In en, this message translates to:
  /// **'Chat with host'**
  String get chatWithHost;

  /// No description provided for @checkOutVenue.
  ///
  /// In en, this message translates to:
  /// **'Check out {name} on Sportopia'**
  String checkOutVenue(Object name);

  /// No description provided for @chooseAVenue.
  ///
  /// In en, this message translates to:
  /// **'Choose a venue'**
  String get chooseAVenue;

  /// No description provided for @chooseYourSports.
  ///
  /// In en, this message translates to:
  /// **'Which sports do you play?'**
  String get chooseYourSports;

  /// No description provided for @chooseYourSportsDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick as many as you like. You can change this later.'**
  String get chooseYourSportsDescription;

  /// No description provided for @closedOnThisDay.
  ///
  /// In en, this message translates to:
  /// **'No free times on this day'**
  String get closedOnThisDay;

  /// No description provided for @closures.
  ///
  /// In en, this message translates to:
  /// **'Closures'**
  String get closures;

  /// No description provided for @club.
  ///
  /// In en, this message translates to:
  /// **'Club'**
  String get club;

  /// No description provided for @clubs.
  ///
  /// In en, this message translates to:
  /// **'Clubs'**
  String get clubs;

  /// No description provided for @confirmAndPay.
  ///
  /// In en, this message translates to:
  /// **'Confirm & pay'**
  String get confirmAndPay;

  /// No description provided for @costPerPerson.
  ///
  /// In en, this message translates to:
  /// **'Cost per person'**
  String get costPerPerson;

  /// No description provided for @courtNameExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Court 1'**
  String get courtNameExample;

  /// No description provided for @createAGameHere.
  ///
  /// In en, this message translates to:
  /// **'Create a game here'**
  String get createAGameHere;

  /// No description provided for @createAnAccountToFindPartnersAndJoinTournaments.
  ///
  /// In en, this message translates to:
  /// **'Create an account to find partners and join tournaments.'**
  String get createAnAccountToFindPartnersAndJoinTournaments;

  /// No description provided for @createTournament.
  ///
  /// In en, this message translates to:
  /// **'Create tournament'**
  String get createTournament;

  /// No description provided for @deleteConversation.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get deleteConversation;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign up'**
  String get dontHaveAnAccount;

  /// No description provided for @doubleEliminationDescription.
  ///
  /// In en, this message translates to:
  /// **'Out after two losses; a losers bracket gives a second chance.'**
  String get doubleEliminationDescription;

  /// No description provided for @drawn.
  ///
  /// In en, this message translates to:
  /// **'D'**
  String get drawn;

  /// No description provided for @edited.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get edited;

  /// No description provided for @enterScore.
  ///
  /// In en, this message translates to:
  /// **'Enter score'**
  String get enterScore;

  /// No description provided for @enterYourEmailToReceiveAResetCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your email to receive a reset code.'**
  String get enterYourEmailToReceiveAResetCode;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @feed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get feed;

  /// No description provided for @finalMatch.
  ///
  /// In en, this message translates to:
  /// **'Final'**
  String get finalMatch;

  /// No description provided for @findPartner.
  ///
  /// In en, this message translates to:
  /// **'Find partner'**
  String get findPartner;

  /// No description provided for @findPartnersBookCourtsWinTitles.
  ///
  /// In en, this message translates to:
  /// **'Find partners, book courts, win titles.'**
  String get findPartnersBookCourtsWinTitles;

  /// No description provided for @findPlayers.
  ///
  /// In en, this message translates to:
  /// **'Find players'**
  String get findPlayers;

  /// No description provided for @findPlayersForThisBooking.
  ///
  /// In en, this message translates to:
  /// **'Want to find players for this booking?'**
  String get findPlayersForThisBooking;

  /// No description provided for @findPlayersForYourGame.
  ///
  /// In en, this message translates to:
  /// **'Find players for your game'**
  String get findPlayersForYourGame;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @followPlayersToSeeTheirPosts.
  ///
  /// In en, this message translates to:
  /// **'Follow players to see their posts here'**
  String get followPlayersToSeeTheirPosts;

  /// No description provided for @followTournament.
  ///
  /// In en, this message translates to:
  /// **'Follow {name} live on Sportopia'**
  String followTournament(Object name);

  /// No description provided for @forMyLevel.
  ///
  /// In en, this message translates to:
  /// **'For my level'**
  String get forMyLevel;

  /// No description provided for @freeCancellationUntilHoursBefore.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation until {hours} hours before'**
  String freeCancellationUntilHoursBefore(Object hours);

  /// No description provided for @friendlyGamesDontChangeLevels.
  ///
  /// In en, this message translates to:
  /// **'The result won\'t change anyone\'s level'**
  String get friendlyGamesDontChangeLevels;

  /// No description provided for @friendsJoinedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} friends joined with your code'**
  String friendsJoinedCount(Object count);

  /// No description provided for @game.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get game;

  /// No description provided for @groupChat.
  ///
  /// In en, this message translates to:
  /// **'Group chat'**
  String get groupChat;

  /// No description provided for @groupCount.
  ///
  /// In en, this message translates to:
  /// **'Number of groups'**
  String get groupCount;

  /// No description provided for @groupsKnockoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Round robin in groups, top two advance to knockout.'**
  String get groupsKnockoutDescription;

  /// No description provided for @hiName.
  ///
  /// In en, this message translates to:
  /// **'Hi {name}'**
  String hiName(Object name);

  /// No description provided for @imIn.
  ///
  /// In en, this message translates to:
  /// **'I\'m in'**
  String get imIn;

  /// No description provided for @invitationCodeOptional.
  ///
  /// In en, this message translates to:
  /// **'Invitation code (optional)'**
  String get invitationCodeOptional;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @inviteFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get inviteFriends;

  /// No description provided for @inviteFriendsDescription.
  ///
  /// In en, this message translates to:
  /// **'Share your code; your friends enter it when they sign up.'**
  String get inviteFriendsDescription;

  /// No description provided for @inviteText.
  ///
  /// In en, this message translates to:
  /// **'Join me on Sportopia — find partners, book courts and win titles. My invitation code: {code}'**
  String inviteText(Object code);

  /// No description provided for @joined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joined;

  /// No description provided for @joinMyGame.
  ///
  /// In en, this message translates to:
  /// **'Join my {sport} game — {time}'**
  String joinMyGame(Object sport, Object time);

  /// No description provided for @joinRequests.
  ///
  /// In en, this message translates to:
  /// **'Join requests'**
  String get joinRequests;

  /// No description provided for @ladderDescription.
  ///
  /// In en, this message translates to:
  /// **'Challenge higher ranks; monthly promotion and relegation between boxes.'**
  String get ladderDescription;

  /// No description provided for @leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboard;

  /// No description provided for @leaveTheGame.
  ///
  /// In en, this message translates to:
  /// **'Leave the game'**
  String get leaveTheGame;

  /// No description provided for @levelAdjustsAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Your level adjusts automatically after every recorded match'**
  String get levelAdjustsAutomatically;

  /// No description provided for @levelHistory.
  ///
  /// In en, this message translates to:
  /// **'Level history'**
  String get levelHistory;

  /// No description provided for @levelRange.
  ///
  /// In en, this message translates to:
  /// **'Level range'**
  String get levelRange;

  /// No description provided for @listACourt.
  ///
  /// In en, this message translates to:
  /// **'List a court'**
  String get listACourt;

  /// No description provided for @listAShop.
  ///
  /// In en, this message translates to:
  /// **'List a shop'**
  String get listAShop;

  /// No description provided for @listYourCourtOrShop.
  ///
  /// In en, this message translates to:
  /// **'List your court or shop'**
  String get listYourCourtOrShop;

  /// No description provided for @lost.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get lost;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @mexicanoDescription.
  ///
  /// In en, this message translates to:
  /// **'Like Americano, but each round pairs by current ranking.'**
  String get mexicanoDescription;

  /// No description provided for @minutesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesCount(Object count);

  /// No description provided for @myGames.
  ///
  /// In en, this message translates to:
  /// **'My games'**
  String get myGames;

  /// No description provided for @myTournaments.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get myTournaments;

  /// No description provided for @myVenues.
  ///
  /// In en, this message translates to:
  /// **'My venues'**
  String get myVenues;

  /// No description provided for @nearYou.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get nearYou;

  /// No description provided for @newStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get newStory;

  /// No description provided for @nextSeason.
  ///
  /// In en, this message translates to:
  /// **'Start the next period'**
  String get nextSeason;

  /// No description provided for @noBookingsOnThisDay.
  ///
  /// In en, this message translates to:
  /// **'No bookings on this day'**
  String get noBookingsOnThisDay;

  /// No description provided for @noConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noConversationsYet;

  /// No description provided for @noGamesYet.
  ///
  /// In en, this message translates to:
  /// **'No games yet'**
  String get noGamesYet;

  /// No description provided for @noOpenGamesBeTheFirst.
  ///
  /// In en, this message translates to:
  /// **'No open games — create the first one'**
  String get noOpenGamesBeTheFirst;

  /// No description provided for @onlyMyFollowers.
  ///
  /// In en, this message translates to:
  /// **'Only my followers'**
  String get onlyMyFollowers;

  /// No description provided for @open24Hours.
  ///
  /// In en, this message translates to:
  /// **'Open 24 hours'**
  String get open24Hours;

  /// No description provided for @openTheLinkedItem.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openTheLinkedItem;

  /// No description provided for @orTypeThePlace.
  ///
  /// In en, this message translates to:
  /// **'or type the place'**
  String get orTypeThePlace;

  /// No description provided for @participantType.
  ///
  /// In en, this message translates to:
  /// **'Participant type'**
  String get participantType;

  /// No description provided for @partnerEmail.
  ///
  /// In en, this message translates to:
  /// **'Partner\'s email'**
  String get partnerEmail;

  /// No description provided for @payAtTheVenue.
  ///
  /// In en, this message translates to:
  /// **'Pay at the venue'**
  String get payAtTheVenue;

  /// No description provided for @payMyShare.
  ///
  /// In en, this message translates to:
  /// **'Pay my share'**
  String get payMyShare;

  /// No description provided for @payTheOrganizerAtTheVenue.
  ///
  /// In en, this message translates to:
  /// **'Pay the organizer at the venue'**
  String get payTheOrganizerAtTheVenue;

  /// No description provided for @perPerson.
  ///
  /// In en, this message translates to:
  /// **'Per person'**
  String get perPerson;

  /// No description provided for @pickATime.
  ///
  /// In en, this message translates to:
  /// **'Pick a time'**
  String get pickATime;

  /// No description provided for @pickTheTeams.
  ///
  /// In en, this message translates to:
  /// **'Pick the teams'**
  String get pickTheTeams;

  /// No description provided for @placeOf.
  ///
  /// In en, this message translates to:
  /// **'Place {rank} of {count}'**
  String placeOf(Object rank, Object count);

  /// No description provided for @playARecordedMatchToSeeYourLevelMove.
  ///
  /// In en, this message translates to:
  /// **'Play a recorded match to see your level move'**
  String get playARecordedMatchToSeeYourLevelMove;

  /// No description provided for @played.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get played;

  /// No description provided for @playersNeeded.
  ///
  /// In en, this message translates to:
  /// **'Players needed'**
  String get playersNeeded;

  /// No description provided for @podium.
  ///
  /// In en, this message translates to:
  /// **'Podium'**
  String get podium;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Pts'**
  String get points;

  /// No description provided for @pointsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pts'**
  String pointsCount(Object count);

  /// No description provided for @pointsPerMatch.
  ///
  /// In en, this message translates to:
  /// **'Points per match'**
  String get pointsPerMatch;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @quarterFinal.
  ///
  /// In en, this message translates to:
  /// **'Quarter-final'**
  String get quarterFinal;

  /// No description provided for @raceTo.
  ///
  /// In en, this message translates to:
  /// **'Race to'**
  String get raceTo;

  /// No description provided for @refundedIfYouWithdrawBeforeTheStart.
  ///
  /// In en, this message translates to:
  /// **'Refunded if you withdraw before the start'**
  String get refundedIfYouWithdrawBeforeTheStart;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'You\'re registered'**
  String get registered;

  /// No description provided for @replies.
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get replies;

  /// No description provided for @requested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get requested;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @revenueThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Revenue this month'**
  String get revenueThisMonth;

  /// No description provided for @roundRobinDescription.
  ///
  /// In en, this message translates to:
  /// **'Everyone plays everyone; ranked by points and difference.'**
  String get roundRobinDescription;

  /// No description provided for @rounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get rounds;

  /// No description provided for @sameLevelPlayers.
  ///
  /// In en, this message translates to:
  /// **'Same-level players'**
  String get sameLevelPlayers;

  /// No description provided for @sayHello.
  ///
  /// In en, this message translates to:
  /// **'Say hello 👋'**
  String get sayHello;

  /// No description provided for @searchCourtsAndShops.
  ///
  /// In en, this message translates to:
  /// **'Search courts and shops…'**
  String get searchCourtsAndShops;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @semiFinal.
  ///
  /// In en, this message translates to:
  /// **'Semi-final'**
  String get semiFinal;

  /// No description provided for @setsToWin.
  ///
  /// In en, this message translates to:
  /// **'Sets to win'**
  String get setsToWin;

  /// No description provided for @setYourLevel.
  ///
  /// In en, this message translates to:
  /// **'What\'s your level?'**
  String get setYourLevel;

  /// No description provided for @setYourLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Used to match partners and tournaments. It calibrates itself after a few games.'**
  String get setYourLevelDescription;

  /// No description provided for @shareInTheFeed.
  ///
  /// In en, this message translates to:
  /// **'Share in the feed'**
  String get shareInTheFeed;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share the result'**
  String get shareResult;

  /// No description provided for @shop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// No description provided for @shops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get shops;

  /// No description provided for @shown.
  ///
  /// In en, this message translates to:
  /// **'Shown'**
  String get shown;

  /// No description provided for @singleEliminationDescription.
  ///
  /// In en, this message translates to:
  /// **'Loser is out, winner advances.'**
  String get singleEliminationDescription;

  /// No description provided for @specialPrices.
  ///
  /// In en, this message translates to:
  /// **'Special prices'**
  String get specialPrices;

  /// No description provided for @splitCostWithFriends.
  ///
  /// In en, this message translates to:
  /// **'Split the cost with friends'**
  String get splitCostWithFriends;

  /// No description provided for @spotsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} spots left'**
  String spotsLeft(Object count);

  /// No description provided for @standings.
  ///
  /// In en, this message translates to:
  /// **'Standings'**
  String get standings;

  /// No description provided for @submitAndPublish.
  ///
  /// In en, this message translates to:
  /// **'Submit & publish'**
  String get submitAndPublish;

  /// No description provided for @superTiebreak.
  ///
  /// In en, this message translates to:
  /// **'Deciding set as a super tiebreak (to 10)'**
  String get superTiebreak;

  /// No description provided for @swissDescription.
  ///
  /// In en, this message translates to:
  /// **'Each round you face someone on a similar score, no elimination.'**
  String get swissDescription;

  /// No description provided for @teamName.
  ///
  /// In en, this message translates to:
  /// **'Team name (optional)'**
  String get teamName;

  /// No description provided for @thanksForYourReport.
  ///
  /// In en, this message translates to:
  /// **'Thanks, we\'ll review your report'**
  String get thanksForYourReport;

  /// No description provided for @theLinkedItemIsSharedWithThePost.
  ///
  /// In en, this message translates to:
  /// **'It will be shared with the post'**
  String get theLinkedItemIsSharedWithThePost;

  /// No description provided for @theReservationWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'The reservation was cancelled'**
  String get theReservationWasCancelled;

  /// No description provided for @thirdPlaceMatch.
  ///
  /// In en, this message translates to:
  /// **'Play a third place match'**
  String get thirdPlaceMatch;

  /// No description provided for @thisMessageWasDeleted.
  ///
  /// In en, this message translates to:
  /// **'This message was deleted'**
  String get thisMessageWasDeleted;

  /// No description provided for @thisSeason.
  ///
  /// In en, this message translates to:
  /// **'This season'**
  String get thisSeason;

  /// No description provided for @thisVenueHasNoCourtsYet.
  ///
  /// In en, this message translates to:
  /// **'This venue has no courts yet'**
  String get thisVenueHasNoCourtsYet;

  /// No description provided for @trophies.
  ///
  /// In en, this message translates to:
  /// **'Trophies'**
  String get trophies;

  /// No description provided for @unrated.
  ///
  /// In en, this message translates to:
  /// **'Results don\'t change player levels'**
  String get unrated;

  /// No description provided for @upcomingTournaments.
  ///
  /// In en, this message translates to:
  /// **'Upcoming tournaments'**
  String get upcomingTournaments;

  /// No description provided for @venuesAreListedAfterReview.
  ///
  /// In en, this message translates to:
  /// **'It is listed on the map after review.'**
  String get venuesAreListedAfterReview;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get viewProfile;

  /// No description provided for @views.
  ///
  /// In en, this message translates to:
  /// **'views'**
  String get views;

  /// No description provided for @viewVenue.
  ///
  /// In en, this message translates to:
  /// **'View venue'**
  String get viewVenue;

  /// No description provided for @weeksInARow.
  ///
  /// In en, this message translates to:
  /// **'weeks in a row'**
  String get weeksInARow;

  /// No description provided for @whatArePlayingToday.
  ///
  /// In en, this message translates to:
  /// **'What are you playing today?'**
  String get whatArePlayingToday;

  /// No description provided for @whatIsWrongWithIt.
  ///
  /// In en, this message translates to:
  /// **'What\'s wrong with it?'**
  String get whatIsWrongWithIt;

  /// No description provided for @whatsOnYourMind.
  ///
  /// In en, this message translates to:
  /// **'What\'s on your mind?'**
  String get whatsOnYourMind;

  /// No description provided for @whereIsTheGame.
  ///
  /// In en, this message translates to:
  /// **'Choose a venue or type the place'**
  String get whereIsTheGame;

  /// No description provided for @winRate.
  ///
  /// In en, this message translates to:
  /// **'Win rate'**
  String get winRate;

  /// No description provided for @wins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get wins;

  /// No description provided for @winStreak.
  ///
  /// In en, this message translates to:
  /// **'wins in a row'**
  String get winStreak;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @won.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get won;

  /// No description provided for @writeAReply.
  ///
  /// In en, this message translates to:
  /// **'Write a reply…'**
  String get writeAReply;

  /// No description provided for @writeSomethingOrAddAPhoto.
  ///
  /// In en, this message translates to:
  /// **'Write something or add a photo'**
  String get writeSomethingOrAddAPhoto;

  /// No description provided for @youHaveNotBlockedAnyone.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t blocked anyone'**
  String get youHaveNotBlockedAnyone;

  /// No description provided for @youJoinedTheGame.
  ///
  /// In en, this message translates to:
  /// **'You joined the game'**
  String get youJoinedTheGame;

  /// No description provided for @yourExperience.
  ///
  /// In en, this message translates to:
  /// **'How was it?'**
  String get yourExperience;

  /// No description provided for @yourLevelDoesNotFit.
  ///
  /// In en, this message translates to:
  /// **'Your level is outside this tournament\'s range'**
  String get yourLevelDoesNotFit;

  /// No description provided for @yourLevelFits.
  ///
  /// In en, this message translates to:
  /// **'Your level fits this tournament'**
  String get yourLevelFits;

  /// No description provided for @yourRequestWasSent.
  ///
  /// In en, this message translates to:
  /// **'Your request was sent'**
  String get yourRequestWasSent;

  /// No description provided for @yourShareIsPaidNow.
  ///
  /// In en, this message translates to:
  /// **'Your share is paid now from the wallet'**
  String get yourShareIsPaidNow;

  /// No description provided for @yourShareIsUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Your share is unpaid'**
  String get yourShareIsUnpaid;

  /// No description provided for @yourVenueWasSentForReview.
  ///
  /// In en, this message translates to:
  /// **'Sent for review — it shows on the map once approved'**
  String get yourVenueWasSentForReview;

  /// No description provided for @acceptTheClubRulesFirst.
  ///
  /// In en, this message translates to:
  /// **'Accept the club rules first'**
  String get acceptTheClubRulesFirst;

  /// No description provided for @addressAndWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'Address and working hours'**
  String get addressAndWorkingHours;

  /// No description provided for @addYourPassport.
  ///
  /// In en, this message translates to:
  /// **'Add your passport'**
  String get addYourPassport;

  /// No description provided for @aFewShortQuestionsSoSuggestionsFitYou.
  ///
  /// In en, this message translates to:
  /// **'A few short questions so suggestions fit you'**
  String get aFewShortQuestionsSoSuggestionsFitYou;

  /// No description provided for @afterSigningInItContinuesAndYouComeBackToThisPage.
  ///
  /// In en, this message translates to:
  /// **'After signing in, it continues by itself and you come back to this page.'**
  String get afterSigningInItContinuesAndYouComeBackToThisPage;

  /// No description provided for @afterSigningInWhatYouWantedToDoContinues.
  ///
  /// In en, this message translates to:
  /// **'After signing in, what you wanted to do continues.'**
  String get afterSigningInWhatYouWantedToDoContinues;

  /// No description provided for @allYourAppsInOnePlace.
  ///
  /// In en, this message translates to:
  /// **'All your apps in one place'**
  String get allYourAppsInOnePlace;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get apple;

  /// No description provided for @apps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get apps;

  /// No description provided for @autoTranslation.
  ///
  /// In en, this message translates to:
  /// **'Auto translation'**
  String get autoTranslation;

  /// No description provided for @beforeOrAfterYouArrive.
  ///
  /// In en, this message translates to:
  /// **'Before or after you arrive'**
  String get beforeOrAfterYouArrive;

  /// No description provided for @beingPrepared.
  ///
  /// In en, this message translates to:
  /// **'Being prepared'**
  String get beingPrepared;

  /// No description provided for @bookATimeShowYourPickUpCodeAndGetYourGoldFromTheSameStore.
  ///
  /// In en, this message translates to:
  /// **'Book a time, show your pick-up code and get your gold from the same store.'**
  String get bookATimeShowYourPickUpCodeAndGetYourGoldFromTheSameStore;

  /// No description provided for @buyByAmountOrWeight.
  ///
  /// In en, this message translates to:
  /// **'Buy by amount or weight'**
  String get buyByAmountOrWeight;

  /// No description provided for @buyGoldEvenWithLittleMoney.
  ///
  /// In en, this message translates to:
  /// **'Buy gold, even with little money'**
  String get buyGoldEvenWithLittleMoney;

  /// No description provided for @buyRealGoldGramByGramWithAnyBudget.
  ///
  /// In en, this message translates to:
  /// **'Buy real gold, gram by gram, with any budget'**
  String get buyRealGoldGramByGramWithAnyBudget;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @capitalItem.
  ///
  /// In en, this message translates to:
  /// **'Capital: {item}'**
  String capitalItem(Object item);

  /// No description provided for @chooseADestination.
  ///
  /// In en, this message translates to:
  /// **'Choose a destination'**
  String get chooseADestination;

  /// No description provided for @citiesAndPlaces.
  ///
  /// In en, this message translates to:
  /// **'{cities} cities · {places} places'**
  String citiesAndPlaces(Object cities, Object places);

  /// No description provided for @cityCountry.
  ///
  /// In en, this message translates to:
  /// **'{city}, {country}'**
  String cityCountry(Object city, Object country);

  /// No description provided for @clubRules.
  ///
  /// In en, this message translates to:
  /// **'Club rules'**
  String get clubRules;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @connectWithTravelersAndGuides.
  ///
  /// In en, this message translates to:
  /// **'Connect with travelers and guides'**
  String get connectWithTravelersAndGuides;

  /// No description provided for @continueAsName.
  ///
  /// In en, this message translates to:
  /// **'Continue as {name}'**
  String continueAsName(Object name);

  /// No description provided for @continueWithoutSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Continue without signing in'**
  String get continueWithoutSigningIn;

  /// No description provided for @continueWithThisAccount.
  ///
  /// In en, this message translates to:
  /// **'Continue with this account'**
  String get continueWithThisAccount;

  /// No description provided for @countryOfResidence.
  ///
  /// In en, this message translates to:
  /// **'Country of residence'**
  String get countryOfResidence;

  /// No description provided for @coveredCountries.
  ///
  /// In en, this message translates to:
  /// **'Covered countries'**
  String get coveredCountries;

  /// No description provided for @createYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Create your profile'**
  String get createYourProfile;

  /// No description provided for @distanceUnit.
  ///
  /// In en, this message translates to:
  /// **'Distance unit'**
  String get distanceUnit;

  /// No description provided for @doneOfTotalDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String doneOfTotalDone(Object done, Object total);

  /// No description provided for @embassyOfCountryInCity.
  ///
  /// In en, this message translates to:
  /// **'Embassy of {country} in {city}'**
  String embassyOfCountryInCity(Object country, Object city);

  /// No description provided for @everyPlaceYouVisitIsRecordedWithAPhotoEarnBadgesAndCompleteTheCountry.
  ///
  /// In en, this message translates to:
  /// **'Every place you visit is recorded with a photo. Earn badges and complete the country.'**
  String get everyPlaceYouVisitIsRecordedWithAPhotoEarnBadgesAndCompleteTheCountry;

  /// No description provided for @everythingIsReadyWhereverYouGo.
  ///
  /// In en, this message translates to:
  /// **'Everything is ready wherever you go'**
  String get everythingIsReadyWhereverYouGo;

  /// No description provided for @exploreAndRaiseYourProgress.
  ///
  /// In en, this message translates to:
  /// **'Explore and raise your progress'**
  String get exploreAndRaiseYourProgress;

  /// No description provided for @findAGoldsmith.
  ///
  /// In en, this message translates to:
  /// **'Find a goldsmith'**
  String get findAGoldsmith;

  /// No description provided for @findATravelCompanion.
  ///
  /// In en, this message translates to:
  /// **'Find a travel companion'**
  String get findATravelCompanion;

  /// No description provided for @findATrustedGoldsmithNearYouAndAcceptTheirClubRules.
  ///
  /// In en, this message translates to:
  /// **'Find a trusted goldsmith near you and accept their club rules.'**
  String get findATrustedGoldsmithNearYouAndAcceptTheirClubRules;

  /// No description provided for @firstPurchase.
  ///
  /// In en, this message translates to:
  /// **'First purchase'**
  String get firstPurchase;

  /// No description provided for @getReadyBeforeYouArrive.
  ///
  /// In en, this message translates to:
  /// **'Get ready before you arrive'**
  String get getReadyBeforeYouArrive;

  /// No description provided for @getYourSimCardInternetTaxiAndHotelBeforeYouArriveWithSupportInYourLanguage.
  ///
  /// In en, this message translates to:
  /// **'Get your SIM card, internet, taxi and hotel before you arrive, with support in your language.'**
  String get getYourSimCardInternetTaxiAndHotelBeforeYouArriveWithSupportInYourLanguage;

  /// No description provided for @giveAnyAmountToYourTrustedGoldsmithAndItIsSetAsideGramByGramAtTheDailyRate.
  ///
  /// In en, this message translates to:
  /// **'Give any amount to your trusted goldsmith and it is set aside gram by gram at the daily rate.'**
  String get giveAnyAmountToYourTrustedGoldsmithAndItIsSetAsideGramByGramAtTheDailyRate;

  /// No description provided for @gold18KDailyRateItem.
  ///
  /// In en, this message translates to:
  /// **'18K gold · daily market rate {item}'**
  String gold18KDailyRateItem(Object item);

  /// No description provided for @gold18KPerGram.
  ///
  /// In en, this message translates to:
  /// **'18K gold · per gram'**
  String get gold18KPerGram;

  /// No description provided for @goldsmithNameMarketOrNeighbourhood.
  ///
  /// In en, this message translates to:
  /// **'Goldsmith name, market or neighbourhood'**
  String get goldsmithNameMarketOrNeighbourhood;

  /// No description provided for @goldsmiths.
  ///
  /// In en, this message translates to:
  /// **'Goldsmiths'**
  String get goldsmiths;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @helloGuest.
  ///
  /// In en, this message translates to:
  /// **'Hello, guest'**
  String get helloGuest;

  /// No description provided for @helloItem.
  ///
  /// In en, this message translates to:
  /// **'Hello, {item}'**
  String helloItem(Object item);

  /// No description provided for @hoursAhead.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours ahead'**
  String hoursAhead(Object hours);

  /// No description provided for @hoursBehind.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours behind'**
  String hoursBehind(Object hours);

  /// No description provided for @howDoYouUseItem.
  ///
  /// In en, this message translates to:
  /// **'How do you use {item}?'**
  String howDoYouUseItem(Object item);

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorks;

  /// No description provided for @howMuchGoldDoesThisAmountBuy.
  ///
  /// In en, this message translates to:
  /// **'How much gold does this amount buy?'**
  String get howMuchGoldDoesThisAmountBuy;

  /// No description provided for @howMuchOfCountryWillYouExplore.
  ///
  /// In en, this message translates to:
  /// **'How much of {country} will you explore?'**
  String howMuchOfCountryWillYouExplore(Object country);

  /// No description provided for @iAmATraveler.
  ///
  /// In en, this message translates to:
  /// **'I am a traveler'**
  String get iAmATraveler;

  /// No description provided for @iHaveReadAndAcceptTheClubRulesAndCustodyTermsOfItem.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the club rules and custody terms of {item}.'**
  String iHaveReadAndAcceptTheClubRulesAndCustodyTermsOfItem(Object item);

  /// No description provided for @iProvideServices.
  ///
  /// In en, this message translates to:
  /// **'I provide services'**
  String get iProvideServices;

  /// No description provided for @itemMillion.
  ///
  /// In en, this message translates to:
  /// **'{item} M'**
  String itemMillion(Object item);

  /// No description provided for @itIsConvertedToGramsAtTheDailyRateAndRecordedInYourCustodyReceipt.
  ///
  /// In en, this message translates to:
  /// **'It is converted to grams at the daily rate and recorded in your custody receipt.'**
  String get itIsConvertedToGramsAtTheDailyRateAndRecordedInYourCustodyReceipt;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @joinAClub.
  ///
  /// In en, this message translates to:
  /// **'Join a club'**
  String get joinAClub;

  /// No description provided for @joinTheClubForFree.
  ///
  /// In en, this message translates to:
  /// **'Join the club for free'**
  String get joinTheClubForFree;

  /// No description provided for @joinTheClubOfAGoldsmithNearYouYourBalanceIsPhysicalGoldHeldByThem.
  ///
  /// In en, this message translates to:
  /// **'Join the club of a goldsmith near you. Your balance is physical gold held by them, not a number to trade.'**
  String get joinTheClubOfAGoldsmithNearYouYourBalanceIsPhysicalGoldHeldByThem;

  /// No description provided for @justArrivedDoTheseFirstToGetAroundEasily.
  ///
  /// In en, this message translates to:
  /// **'Just arrived? Do these first to get around easily.'**
  String get justArrivedDoTheseFirstToGetAroundEasily;

  /// No description provided for @languageAndRegion.
  ///
  /// In en, this message translates to:
  /// **'Language and region'**
  String get languageAndRegion;

  /// No description provided for @letsGoWithoutSigningUp.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go, without signing up'**
  String get letsGoWithoutSigningUp;

  /// No description provided for @letsStart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start'**
  String get letsStart;

  /// No description provided for @makingCharge.
  ///
  /// In en, this message translates to:
  /// **'Making charge'**
  String get makingCharge;

  /// No description provided for @marketDailyRate.
  ///
  /// In en, this message translates to:
  /// **'Market daily rate'**
  String get marketDailyRate;

  /// No description provided for @maximumQuantity.
  ///
  /// In en, this message translates to:
  /// **'Maximum quantity'**
  String get maximumQuantity;

  /// No description provided for @membersItem.
  ///
  /// In en, this message translates to:
  /// **'{item} members'**
  String membersItem(Object item);

  /// No description provided for @minimumPurchaseItem.
  ///
  /// In en, this message translates to:
  /// **'Minimum purchase {item}'**
  String minimumPurchaseItem(Object item);

  /// No description provided for @minimumQuantity.
  ///
  /// In en, this message translates to:
  /// **'Minimum quantity'**
  String get minimumQuantity;

  /// No description provided for @minutesAhead.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes ahead'**
  String minutesAhead(Object minutes);

  /// No description provided for @minutesBehind.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes behind'**
  String minutesBehind(Object minutes);

  /// No description provided for @nationalityPassport.
  ///
  /// In en, this message translates to:
  /// **'Nationality (passport)'**
  String get nationalityPassport;

  /// No description provided for @noGoldsmithHasJoinedYet.
  ///
  /// In en, this message translates to:
  /// **'No goldsmith has joined yet.'**
  String get noGoldsmithHasJoinedYet;

  /// No description provided for @noRuleForYourPassport.
  ///
  /// In en, this message translates to:
  /// **'No rule for your passport'**
  String get noRuleForYourPassport;

  /// No description provided for @noSeparateSignUpYourAccountIsCreatedOnFirstSignIn.
  ///
  /// In en, this message translates to:
  /// **'No separate sign-up; your account is created on first sign-in.'**
  String get noSeparateSignUpYourAccountIsCreatedOnFirstSignIn;

  /// No description provided for @notVerifiedYet.
  ///
  /// In en, this message translates to:
  /// **'Not verified yet'**
  String get notVerifiedYet;

  /// No description provided for @notVisitedYet.
  ///
  /// In en, this message translates to:
  /// **'Not visited yet'**
  String get notVisitedYet;

  /// No description provided for @oneAccountForAllApps.
  ///
  /// In en, this message translates to:
  /// **'One account for all apps'**
  String get oneAccountForAllApps;

  /// No description provided for @oneAccountForEveryAppInTheFamilySignInToOneAndYouAreSignedInToAll.
  ///
  /// In en, this message translates to:
  /// **'One account for every app in the family. Sign in to one and you are signed in to all.'**
  String get oneAccountForEveryAppInTheFamilySignInToOneAndYouAreSignedInToAll;

  /// No description provided for @percentExplored.
  ///
  /// In en, this message translates to:
  /// **'{percent}% explored'**
  String percentExplored(Object percent);

  /// No description provided for @percentItem.
  ///
  /// In en, this message translates to:
  /// **'{item}%'**
  String percentItem(Object item);

  /// No description provided for @percentOfCountryExplored.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of {country} explored'**
  String percentOfCountryExplored(Object percent, Object country);

  /// No description provided for @perItem.
  ///
  /// In en, this message translates to:
  /// **'Per {item}'**
  String perItem(Object item);

  /// No description provided for @pickADestinationToSeeItsVisaEntryKitAndPlaces.
  ///
  /// In en, this message translates to:
  /// **'Pick a destination to see its visa, entry kit and places.'**
  String get pickADestinationToSeeItsVisaEntryKitAndPlaces;

  /// No description provided for @pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick up'**
  String get pickUp;

  /// No description provided for @pickUpAnyPartOfYourBalanceInPersonFromTheSameStoreByAppointment.
  ///
  /// In en, this message translates to:
  /// **'Pick up any part of your balance in person from the same store by appointment.'**
  String get pickUpAnyPartOfYourBalanceInPersonFromTheSameStoreByAppointment;

  /// No description provided for @pickUpInPerson.
  ///
  /// In en, this message translates to:
  /// **'Pick up in person'**
  String get pickUpInPerson;

  /// No description provided for @placesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} places'**
  String placesCount(Object count);

  /// No description provided for @placesToSee.
  ///
  /// In en, this message translates to:
  /// **'Places to see'**
  String get placesToSee;

  /// No description provided for @placesTravelServicesAndTheTravelerCommunity.
  ///
  /// In en, this message translates to:
  /// **'Places, travel services and the traveler community'**
  String get placesTravelServicesAndTheTravelerCommunity;

  /// No description provided for @rahnavard.
  ///
  /// In en, this message translates to:
  /// **'Rahnavard'**
  String get rahnavard;

  /// No description provided for @realGoldWithARealGoldsmith.
  ///
  /// In en, this message translates to:
  /// **'Real gold with a real goldsmith'**
  String get realGoldWithARealGoldsmith;

  /// No description provided for @sameTime.
  ///
  /// In en, this message translates to:
  /// **'Same time'**
  String get sameTime;

  /// No description provided for @saveAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get saveAndContinue;

  /// No description provided for @searchCountry.
  ///
  /// In en, this message translates to:
  /// **'Search country'**
  String get searchCountry;

  /// No description provided for @setCountryAsYourDestination.
  ///
  /// In en, this message translates to:
  /// **'Set {country} as your destination'**
  String setCountryAsYourDestination(Object country);

  /// No description provided for @sharePhotosAndVideosBookLocalGuidesAndTranslatorsOrOfferYourOwnService.
  ///
  /// In en, this message translates to:
  /// **'Share photos and videos, book local guides and translators, or offer your own service.'**
  String get sharePhotosAndVideosBookLocalGuidesAndTranslatorsOrOfferYourOwnService;

  /// No description provided for @shareRidesStaysAndTripsWithOtherTravellers.
  ///
  /// In en, this message translates to:
  /// **'Share rides, stays and trips with other travellers'**
  String get shareRidesStaysAndTripsWithOtherTravellers;

  /// No description provided for @showPricesIn.
  ///
  /// In en, this message translates to:
  /// **'Show prices in'**
  String get showPricesIn;

  /// No description provided for @signedInAsItem.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {item}'**
  String signedInAsItem(Object item);

  /// No description provided for @signedInOnAppOnThisPhone.
  ///
  /// In en, this message translates to:
  /// **'Signed in on {app} on this phone'**
  String signedInOnAppOnThisPhone(Object app);

  /// No description provided for @signInAndEveryPlaceYouVisitIsRecorded.
  ///
  /// In en, this message translates to:
  /// **'Sign in and every place you visit is recorded.'**
  String get signInAndEveryPlaceYouVisitIsRecorded;

  /// No description provided for @signingInHereSignsYouInToEveryApp.
  ///
  /// In en, this message translates to:
  /// **'Signing in here signs you in to every app.'**
  String get signingInHereSignsYouInToEveryApp;

  /// No description provided for @signInOnceAndYouAreSignedInToEveryApp.
  ///
  /// In en, this message translates to:
  /// **'Sign in once and you are signed in to every app.'**
  String get signInOnceAndYouAreSignedInToEveryApp;

  /// No description provided for @signInToBook.
  ///
  /// In en, this message translates to:
  /// **'Sign in to book'**
  String get signInToBook;

  /// No description provided for @signInToBuyAndPay.
  ///
  /// In en, this message translates to:
  /// **'Sign in to buy and pay'**
  String get signInToBuyAndPay;

  /// No description provided for @signInToBuyJoinAClubAndPickUpBrowsingIsFree.
  ///
  /// In en, this message translates to:
  /// **'Sign in to buy, join a club and pick up; browsing is free.'**
  String get signInToBuyJoinAClubAndPickUpBrowsingIsFree;

  /// No description provided for @signInToFollow.
  ///
  /// In en, this message translates to:
  /// **'Sign in to follow'**
  String get signInToFollow;

  /// No description provided for @signInToItem.
  ///
  /// In en, this message translates to:
  /// **'Sign in to {item}'**
  String signInToItem(Object item);

  /// No description provided for @signInToJoin.
  ///
  /// In en, this message translates to:
  /// **'Sign in to join'**
  String get signInToJoin;

  /// No description provided for @signInToPickUp.
  ///
  /// In en, this message translates to:
  /// **'Sign in to pick up'**
  String get signInToPickUp;

  /// No description provided for @signInToSave.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save'**
  String get signInToSave;

  /// No description provided for @signInToSaveYourRegionCalendarAndUnits.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your region, calendar and units.'**
  String get signInToSaveYourRegionCalendarAndUnits;

  /// No description provided for @signInToWriteAPost.
  ///
  /// In en, this message translates to:
  /// **'Sign in to write a post'**
  String get signInToWriteAPost;

  /// No description provided for @signInWithAnotherAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in with another account'**
  String get signInWithAnotherAccount;

  /// No description provided for @signInWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get signInWithEmail;

  /// No description provided for @silverPerGram.
  ///
  /// In en, this message translates to:
  /// **'Silver · per gram'**
  String get silverPerGram;

  /// No description provided for @superApp.
  ///
  /// In en, this message translates to:
  /// **'Super App'**
  String get superApp;

  /// No description provided for @takeItPhysicallyWheneverYouWant.
  ///
  /// In en, this message translates to:
  /// **'Take it physically whenever you want'**
  String get takeItPhysicallyWheneverYouWant;

  /// No description provided for @tapAnAppToOpenIt.
  ///
  /// In en, this message translates to:
  /// **'Tap an app to open it'**
  String get tapAnAppToOpenIt;

  /// No description provided for @theDailyRateIsNotAvailableRightNow.
  ///
  /// In en, this message translates to:
  /// **'The daily rate is not available right now'**
  String get theDailyRateIsNotAvailableRightNow;

  /// No description provided for @theOriginalTextIsAlwaysOneTapAway.
  ///
  /// In en, this message translates to:
  /// **'The original text is always one tap away.'**
  String get theOriginalTextIsAlwaysOneTapAway;

  /// No description provided for @theRestOfItemIsOpenWithoutSigningIn.
  ///
  /// In en, this message translates to:
  /// **'The rest of {item} is open without signing in.'**
  String theRestOfItemIsOpenWithoutSigningIn(Object item);

  /// No description provided for @theStoreSetsItsOwnRateEachPurchaseIsFixedAtTheRateOfThatMoment.
  ///
  /// In en, this message translates to:
  /// **'The store sets its own rate. Each purchase is fixed at the rate of that moment.'**
  String get theStoreSetsItsOwnRateEachPurchaseIsFixedAtTheRateOfThatMoment;

  /// No description provided for @thisAccountAlsoWorksInTheOtherAppsOfTheFamily.
  ///
  /// In en, this message translates to:
  /// **'This account also works in the other apps of the family.'**
  String get thisAccountAlsoWorksInTheOtherAppsOfTheFamily;

  /// No description provided for @thisAccountIsNoLongerAvailableHerePleaseSignIn.
  ///
  /// In en, this message translates to:
  /// **'This account is no longer available here, please sign in'**
  String get thisAccountIsNoLongerAvailableHerePleaseSignIn;

  /// No description provided for @thisClubIsNotTakingNewPurchasesRightNow.
  ///
  /// In en, this message translates to:
  /// **'This club is not taking new purchases right now'**
  String get thisClubIsNotTakingNewPurchasesRightNow;

  /// No description provided for @timeDifferenceWithYourTime.
  ///
  /// In en, this message translates to:
  /// **'Time difference with your time'**
  String get timeDifferenceWithYourTime;

  /// No description provided for @todaysRate.
  ///
  /// In en, this message translates to:
  /// **'Today\'s rate'**
  String get todaysRate;

  /// No description provided for @todaysRatePerItem.
  ///
  /// In en, this message translates to:
  /// **'Today\'s rate per {item}'**
  String todaysRatePerItem(Object item);

  /// No description provided for @tourGuideTranslatorDriverPhotographerStayOrBusiness.
  ///
  /// In en, this message translates to:
  /// **'Tour guide, translator, driver, photographer, stay or business'**
  String get tourGuideTranslatorDriverPhotographerStayOrBusiness;

  /// No description provided for @translatePostsCommentsAndChats.
  ///
  /// In en, this message translates to:
  /// **'Translate posts, comments and chats'**
  String get translatePostsCommentsAndChats;

  /// No description provided for @trustedGoldsmithsCustomerClub.
  ///
  /// In en, this message translates to:
  /// **'Trusted goldsmiths\' customer club'**
  String get trustedGoldsmithsCustomerClub;

  /// No description provided for @updatedAtItem.
  ///
  /// In en, this message translates to:
  /// **'Updated {item}'**
  String updatedAtItem(Object item);

  /// No description provided for @verifiedByItem.
  ///
  /// In en, this message translates to:
  /// **'Verified by {item}'**
  String verifiedByItem(Object item);

  /// No description provided for @visa.
  ///
  /// In en, this message translates to:
  /// **'Visa'**
  String get visa;

  /// No description provided for @visaAndTravelTipsFollowYourPassport.
  ///
  /// In en, this message translates to:
  /// **'Visa and travel tips follow your passport.'**
  String get visaAndTravelTipsFollowYourPassport;

  /// No description provided for @visaEmbassyAndTipsFollowYourPassportPricesShowInLocalCurrencyWithYourEquivalent.
  ///
  /// In en, this message translates to:
  /// **'Visa, embassy and tips follow your passport; prices show in local currency with your equivalent.'**
  String get visaEmbassyAndTipsFollowYourPassportPricesShowInLocalCurrencyWithYourEquivalent;

  /// No description provided for @visaWithYourPassportItem.
  ///
  /// In en, this message translates to:
  /// **'Visa with your passport ({item})'**
  String visaWithYourPassportItem(Object item);

  /// No description provided for @visited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get visited;

  /// No description provided for @visitedOfTotalPlacesCities.
  ///
  /// In en, this message translates to:
  /// **'{visited} of {total} places · {cities} cities'**
  String visitedOfTotalPlacesCities(Object visited, Object total, Object cities);

  /// No description provided for @vitrin.
  ///
  /// In en, this message translates to:
  /// **'Vitrin'**
  String get vitrin;

  /// No description provided for @weEmailYouASignInCode.
  ///
  /// In en, this message translates to:
  /// **'We email you a sign-in code'**
  String get weEmailYouASignInCode;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcomeTo;

  /// No description provided for @whatAreYouInterestedIn.
  ///
  /// In en, this message translates to:
  /// **'What are you interested in?'**
  String get whatAreYouInterestedIn;

  /// No description provided for @whereAreYouTravelling.
  ///
  /// In en, this message translates to:
  /// **'Where are you travelling?'**
  String get whereAreYouTravelling;

  /// No description provided for @youAreAMember.
  ///
  /// In en, this message translates to:
  /// **'You are a member'**
  String get youAreAMember;

  /// No description provided for @youAreAMemberOfTheClubOfItem.
  ///
  /// In en, this message translates to:
  /// **'You are a member of the club of {item}'**
  String youAreAMemberOfTheClubOfItem(Object item);

  /// No description provided for @youAreBrowsingAsAGuest.
  ///
  /// In en, this message translates to:
  /// **'You are browsing as a guest'**
  String get youAreBrowsingAsAGuest;

  /// No description provided for @youCanBrowseWithoutSigningInSigningInIsOnlyForPersonalActions.
  ///
  /// In en, this message translates to:
  /// **'You can browse without signing in; signing in is only for personal actions.'**
  String get youCanBrowseWithoutSigningInSigningInIsOnlyForPersonalActions;

  /// No description provided for @youCanPickBothOneAccountTwoModesChangeItLaterInYourAccount.
  ///
  /// In en, this message translates to:
  /// **'You can pick both: one account, two modes. Change it later in your account.'**
  String get youCanPickBothOneAccountTwoModesChangeItLaterInYourAccount;

  /// No description provided for @youJoinedTheClubOfItem.
  ///
  /// In en, this message translates to:
  /// **'You joined the club of {item}'**
  String youJoinedTheClubOfItem(Object item);

  /// No description provided for @yourAssetsAndReceiptsGatherHere.
  ///
  /// In en, this message translates to:
  /// **'Your assets and receipts gather here'**
  String get yourAssetsAndReceiptsGatherHere;

  /// No description provided for @yourCurrentDestination.
  ///
  /// In en, this message translates to:
  /// **'Your current destination'**
  String get yourCurrentDestination;

  /// No description provided for @yourMoneyBecomesGramsAtTheDailyRateAndIsHeldByYourLocalGoldsmithPickItUpInPersonAnytime.
  ///
  /// In en, this message translates to:
  /// **'Your money becomes grams at the daily rate and is held by your local goldsmith; pick it up in person anytime.'**
  String get yourMoneyBecomesGramsAtTheDailyRateAndIsHeldByYourLocalGoldsmithPickItUpInPersonAnytime;

  /// No description provided for @yourWalletProfileAndVerificationAreTheSameInEveryApp.
  ///
  /// In en, this message translates to:
  /// **'Your wallet, profile and verification are the same in every app.'**
  String get yourWalletProfileAndVerificationAreTheSameInEveryApp;

  /// No description provided for @zarrin.
  ///
  /// In en, this message translates to:
  /// **'Zarrin'**
  String get zarrin;

  /// No description provided for @a3dModelForEveryProduct.
  ///
  /// In en, this message translates to:
  /// **'A 3D model for every product'**
  String get a3dModelForEveryProduct;

  /// No description provided for @a3dModelShowsBuyersEverySideOfYourProduct.
  ///
  /// In en, this message translates to:
  /// **'A 3D model shows buyers every side of your product.'**
  String get a3dModelShowsBuyersEverySideOfYourProduct;

  /// No description provided for @aboutStore.
  ///
  /// In en, this message translates to:
  /// **'About Store'**
  String get aboutStore;

  /// No description provided for @activateSubscription.
  ///
  /// In en, this message translates to:
  /// **'Activate subscription'**
  String get activateSubscription;

  /// No description provided for @activeUntilDate.
  ///
  /// In en, this message translates to:
  /// **'Active until {date}.'**
  String activeUntilDate(Object date);

  /// No description provided for @addAnotherLink.
  ///
  /// In en, this message translates to:
  /// **'Add another link'**
  String get addAnotherLink;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @addedToSelections.
  ///
  /// In en, this message translates to:
  /// **'Added to selections'**
  String get addedToSelections;

  /// No description provided for @addMoreMembersWithAHigherPlan.
  ///
  /// In en, this message translates to:
  /// **'Add more members with a higher plan.'**
  String get addMoreMembersWithAHigherPlan;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @addressAndLocation.
  ///
  /// In en, this message translates to:
  /// **'Address And Location'**
  String get addressAndLocation;

  /// No description provided for @addressAndMap.
  ///
  /// In en, this message translates to:
  /// **'Address And Map'**
  String get addressAndMap;

  /// No description provided for @addressStep.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressStep;

  /// No description provided for @addSpec.
  ///
  /// In en, this message translates to:
  /// **'Add spec'**
  String get addSpec;

  /// No description provided for @addTeamMembersByMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Add team members by mobile number'**
  String get addTeamMembersByMobileNumber;

  /// No description provided for @addToSelections.
  ///
  /// In en, this message translates to:
  /// **'Add To Selections'**
  String get addToSelections;

  /// No description provided for @aFewStepsLeftUntilCustomersSeeYouFully.
  ///
  /// In en, this message translates to:
  /// **'A few steps left until customers see you fully'**
  String get aFewStepsLeftUntilCustomersSeeYouFully;

  /// No description provided for @aheadOnTheLeft.
  ///
  /// In en, this message translates to:
  /// **'Ahead on the left'**
  String get aheadOnTheLeft;

  /// No description provided for @aheadOnTheRight.
  ///
  /// In en, this message translates to:
  /// **'Ahead on the right'**
  String get aheadOnTheRight;

  /// No description provided for @alertBelow.
  ///
  /// In en, this message translates to:
  /// **'Alert below'**
  String get alertBelow;

  /// No description provided for @alertsForEachStore.
  ///
  /// In en, this message translates to:
  /// **'Alerts for each store'**
  String get alertsForEachStore;

  /// No description provided for @allMoves.
  ///
  /// In en, this message translates to:
  /// **'All moves'**
  String get allMoves;

  /// No description provided for @allShetabMemberCards.
  ///
  /// In en, this message translates to:
  /// **'All Shetab member cards'**
  String get allShetabMemberCards;

  /// No description provided for @allStock.
  ///
  /// In en, this message translates to:
  /// **'All stock'**
  String get allStock;

  /// No description provided for @amountToman.
  ///
  /// In en, this message translates to:
  /// **'Amount (Toman)'**
  String get amountToman;

  /// No description provided for @amountTomanForMonths.
  ///
  /// In en, this message translates to:
  /// **'{amount} toman for {months} months'**
  String amountTomanForMonths(Object amount, Object months);

  /// No description provided for @appReceivesNoMoneyPaymentGoesDirectlyToTheSellersAccount.
  ///
  /// In en, this message translates to:
  /// **'{app} receives no money; payment goes directly to the seller\'s account.'**
  String appReceivesNoMoneyPaymentGoesDirectlyToTheSellersAccount(Object app);

  /// No description provided for @approximateProfit.
  ///
  /// In en, this message translates to:
  /// **'Approximate profit'**
  String get approximateProfit;

  /// No description provided for @appWallet.
  ///
  /// In en, this message translates to:
  /// **'{app} wallet'**
  String appWallet(Object app);

  /// No description provided for @aQrForEachTableShowsTheCustomerTheirTableNumber.
  ///
  /// In en, this message translates to:
  /// **'A QR for each table shows the customer their table number.'**
  String get aQrForEachTableShowsTheCustomerTheirTableNumber;

  /// No description provided for @areYouSureYouWantToDeleteThisCategory.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this category?'**
  String get areYouSureYouWantToDeleteThisCategory;

  /// No description provided for @areYouSureYouWantToDeleteThisProduct.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this product?'**
  String get areYouSureYouWantToDeleteThisProduct;

  /// No description provided for @areYouSureYouWantToDeleteThisStore.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this store?'**
  String get areYouSureYouWantToDeleteThisStore;

  /// No description provided for @areYouSureYouWantToRemoveThisTeamMember.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this team member?'**
  String get areYouSureYouWantToRemoveThisTeamMember;

  /// No description provided for @aroundYou.
  ///
  /// In en, this message translates to:
  /// **'Around you'**
  String get aroundYou;

  /// No description provided for @asManyStoresAsYourSubscriptionAllows.
  ///
  /// In en, this message translates to:
  /// **'As many stores as your subscription allows'**
  String get asManyStoresAsYourSubscriptionAllows;

  /// No description provided for @aVideoForEveryProduct.
  ///
  /// In en, this message translates to:
  /// **'A video for every product'**
  String get aVideoForEveryProduct;

  /// No description provided for @backToGoods.
  ///
  /// In en, this message translates to:
  /// **'Back To Goods'**
  String get backToGoods;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back To Home'**
  String get backToHome;

  /// No description provided for @backToShopping.
  ///
  /// In en, this message translates to:
  /// **'Back To Shopping'**
  String get backToShopping;

  /// No description provided for @balanceAmountToman.
  ///
  /// In en, this message translates to:
  /// **'Balance {amount} Toman'**
  String balanceAmountToman(Object amount);

  /// No description provided for @balanceInquiry.
  ///
  /// In en, this message translates to:
  /// **'Balance Inquiry'**
  String get balanceInquiry;

  /// No description provided for @bankGatewayOrWallet.
  ///
  /// In en, this message translates to:
  /// **'Bank gateway or wallet'**
  String get bankGatewayOrWallet;

  /// No description provided for @becomeASeller.
  ///
  /// In en, this message translates to:
  /// **'Become a seller'**
  String get becomeASeller;

  /// No description provided for @becomeASellerAfterSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Become a seller after signing in'**
  String get becomeASellerAfterSigningIn;

  /// No description provided for @becomeASellerAndBuildYourStore.
  ///
  /// In en, this message translates to:
  /// **'Become a seller and build your store'**
  String get becomeASellerAndBuildYourStore;

  /// No description provided for @becomeASellerOneProfileManyStores.
  ///
  /// In en, this message translates to:
  /// **'Become a seller; one profile, many stores'**
  String get becomeASellerOneProfileManyStores;

  /// No description provided for @becomeASellerToBuyASubscription.
  ///
  /// In en, this message translates to:
  /// **'Become a seller to buy a subscription'**
  String get becomeASellerToBuyASubscription;

  /// No description provided for @behindYou.
  ///
  /// In en, this message translates to:
  /// **'Behind you'**
  String get behindYou;

  /// No description provided for @blockedByAdmin.
  ///
  /// In en, this message translates to:
  /// **'Blocked by admin'**
  String get blockedByAdmin;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @bookmarkAndGetNotified.
  ///
  /// In en, this message translates to:
  /// **'Bookmark and get notified'**
  String get bookmarkAndGetNotified;

  /// No description provided for @bookmarked.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get bookmarked;

  /// No description provided for @bookmarkedItems.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked items'**
  String get bookmarkedItems;

  /// No description provided for @bookmarkStoresToHearAboutTheirNewItems.
  ///
  /// In en, this message translates to:
  /// **'Bookmark stores to hear about their new items'**
  String get bookmarkStoresToHearAboutTheirNewItems;

  /// No description provided for @bookmarkYourFavouriteStoresAndItems.
  ///
  /// In en, this message translates to:
  /// **'Bookmark your favourite stores and items'**
  String get bookmarkYourFavouriteStoresAndItems;

  /// No description provided for @browse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// No description provided for @buildYourOwnShowcase.
  ///
  /// In en, this message translates to:
  /// **'Build your own showcase'**
  String get buildYourOwnShowcase;

  /// No description provided for @buyAndPay.
  ///
  /// In en, this message translates to:
  /// **'Buy And Pay'**
  String get buyAndPay;

  /// No description provided for @buyerMode.
  ///
  /// In en, this message translates to:
  /// **'Buyer mode'**
  String get buyerMode;

  /// No description provided for @buyersRotateAndZoomItOnTheProductPage.
  ///
  /// In en, this message translates to:
  /// **'Buyers rotate and zoom it on the product page'**
  String get buyersRotateAndZoomItOnTheProductPage;

  /// No description provided for @cafeMenuIsInGrowthPlan.
  ///
  /// In en, this message translates to:
  /// **'Menu mode is not in your subscription'**
  String get cafeMenuIsInGrowthPlan;

  /// No description provided for @callStore.
  ///
  /// In en, this message translates to:
  /// **'Call Store'**
  String get callStore;

  /// No description provided for @cardReader.
  ///
  /// In en, this message translates to:
  /// **'Card Reader'**
  String get cardReader;

  /// No description provided for @cardReaderPaired.
  ///
  /// In en, this message translates to:
  /// **'Card reader paired'**
  String get cardReaderPaired;

  /// No description provided for @cashRegister.
  ///
  /// In en, this message translates to:
  /// **'Cash Register'**
  String get cashRegister;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @categoryName.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get categoryName;

  /// No description provided for @changeCover.
  ///
  /// In en, this message translates to:
  /// **'Change Cover'**
  String get changeCover;

  /// No description provided for @chargeAmountToman.
  ///
  /// In en, this message translates to:
  /// **'Charge {amount} Toman'**
  String chargeAmountToman(Object amount);

  /// No description provided for @chooseASubscription.
  ///
  /// In en, this message translates to:
  /// **'Choose a subscription'**
  String get chooseASubscription;

  /// No description provided for @chooseWhatEachMemberCanDo.
  ///
  /// In en, this message translates to:
  /// **'Choose what each member can do'**
  String get chooseWhatEachMemberCanDo;

  /// No description provided for @closedNowOpensDayAtTime.
  ///
  /// In en, this message translates to:
  /// **'Closed now · opens {day} at {time}'**
  String closedNowOpensDayAtTime(Object day, Object time);

  /// No description provided for @closedNowOpensTodayAtTime.
  ///
  /// In en, this message translates to:
  /// **'Closed now · opens today at {time}'**
  String closedNowOpensTodayAtTime(Object time);

  /// No description provided for @closedNowOpensTomorrowAtTime.
  ///
  /// In en, this message translates to:
  /// **'Closed now · opens tomorrow at {time}'**
  String closedNowOpensTomorrowAtTime(Object time);

  /// No description provided for @componentGallery.
  ///
  /// In en, this message translates to:
  /// **'Component gallery'**
  String get componentGallery;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @contactAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Contact And Payment'**
  String get contactAndPayment;

  /// No description provided for @continueOnTheCardReader.
  ///
  /// In en, this message translates to:
  /// **'Continue on the card reader'**
  String get continueOnTheCardReader;

  /// No description provided for @continueToPayment.
  ///
  /// In en, this message translates to:
  /// **'Continue to payment'**
  String get continueToPayment;

  /// No description provided for @copyCard.
  ///
  /// In en, this message translates to:
  /// **'Copy Card'**
  String get copyCard;

  /// No description provided for @copyTheCardOrIban.
  ///
  /// In en, this message translates to:
  /// **'Copy the card or IBAN'**
  String get copyTheCardOrIban;

  /// No description provided for @couldNotCopyPleaseCopyItManually.
  ///
  /// In en, this message translates to:
  /// **'Could not copy; please copy it manually.'**
  String get couldNotCopyPleaseCopyItManually;

  /// No description provided for @couldNotCreateTheFile.
  ///
  /// In en, this message translates to:
  /// **'Could not create the file'**
  String get couldNotCreateTheFile;

  /// No description provided for @countDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} days left'**
  String countDaysLeft(Object count);

  /// No description provided for @countDaysPeriod.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String countDaysPeriod(Object count);

  /// No description provided for @counterStand.
  ///
  /// In en, this message translates to:
  /// **'Counter stand'**
  String get counterStand;

  /// No description provided for @countInStock.
  ///
  /// In en, this message translates to:
  /// **'{count} in stock'**
  String countInStock(Object count);

  /// No description provided for @countItemsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} items selected'**
  String countItemsSelected(Object count);

  /// No description provided for @countLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String countLeft(Object count);

  /// No description provided for @countMinutesWalk.
  ///
  /// In en, this message translates to:
  /// **'{count} min walk'**
  String countMinutesWalk(Object count);

  /// No description provided for @countMonthsPeriod.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String countMonthsPeriod(Object count);

  /// No description provided for @countPhotos.
  ///
  /// In en, this message translates to:
  /// **'{count} photos'**
  String countPhotos(Object count);

  /// No description provided for @countPieces.
  ///
  /// In en, this message translates to:
  /// **'{count} Pieces'**
  String countPieces(Object count);

  /// No description provided for @countProducts.
  ///
  /// In en, this message translates to:
  /// **'{count} products'**
  String countProducts(Object count);

  /// No description provided for @countStores.
  ///
  /// In en, this message translates to:
  /// **'{count} stores'**
  String countStores(Object count);

  /// No description provided for @countStoresFound.
  ///
  /// In en, this message translates to:
  /// **'{count} stores found'**
  String countStoresFound(Object count);

  /// No description provided for @countStoresWithinDistance.
  ///
  /// In en, this message translates to:
  /// **'{count} stores within {distance}'**
  String countStoresWithinDistance(Object count, Object distance);

  /// No description provided for @countTeamMembers.
  ///
  /// In en, this message translates to:
  /// **'{count} team members'**
  String countTeamMembers(Object count);

  /// No description provided for @countTimes.
  ///
  /// In en, this message translates to:
  /// **'{count} times'**
  String countTimes(Object count);

  /// No description provided for @countUnits.
  ///
  /// In en, this message translates to:
  /// **'{count} units'**
  String countUnits(Object count);

  /// No description provided for @coverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Cover Photo'**
  String get coverPhoto;

  /// No description provided for @createAStoreProfileAndAsManyStoresAsYourSubscriptionAllows.
  ///
  /// In en, this message translates to:
  /// **'Create a store profile and as many stores as your subscription allows'**
  String get createAStoreProfileAndAsManyStoresAsYourSubscriptionAllows;

  /// No description provided for @createStore.
  ///
  /// In en, this message translates to:
  /// **'Create Store'**
  String get createStore;

  /// No description provided for @createStoreProfile.
  ///
  /// In en, this message translates to:
  /// **'Create store profile'**
  String get createStoreProfile;

  /// No description provided for @createYourFirstStore.
  ///
  /// In en, this message translates to:
  /// **'Create Your First Store'**
  String get createYourFirstStore;

  /// No description provided for @currentStore.
  ///
  /// In en, this message translates to:
  /// **'Current Store'**
  String get currentStore;

  /// No description provided for @customerPaymentsGoStraightToYourAccountAppOnlyChargesTheSubscription.
  ///
  /// In en, this message translates to:
  /// **'Customer payments go straight to your account; {app} only charges the subscription'**
  String customerPaymentsGoStraightToYourAccountAppOnlyChargesTheSubscription(Object app);

  /// No description provided for @customerPaymentsNeverPassThroughApp.
  ///
  /// In en, this message translates to:
  /// **'Customer payments never pass through {app}; this is only the fee for the tools'**
  String customerPaymentsNeverPassThroughApp(Object app);

  /// No description provided for @customPostersLetYouPickTheTemplateColorAndText.
  ///
  /// In en, this message translates to:
  /// **'Custom posters let you pick the template, color and text.'**
  String get customPostersLetYouPickTheTemplateColorAndText;

  /// No description provided for @dayIsToday.
  ///
  /// In en, this message translates to:
  /// **'{day} (today)'**
  String dayIsToday(Object day);

  /// No description provided for @deleteCategory.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get deleteCategory;

  /// No description provided for @dimensions.
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get dimensions;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @discountForMonths.
  ///
  /// In en, this message translates to:
  /// **'Discount for {months} months'**
  String discountForMonths(Object months);

  /// No description provided for @displayMode.
  ///
  /// In en, this message translates to:
  /// **'Display Mode'**
  String get displayMode;

  /// No description provided for @distanceFromYou.
  ///
  /// In en, this message translates to:
  /// **'Distance from you'**
  String get distanceFromYou;

  /// No description provided for @doorPoster.
  ///
  /// In en, this message translates to:
  /// **'Door poster'**
  String get doorPoster;

  /// No description provided for @downloadAllTablesPdf.
  ///
  /// In en, this message translates to:
  /// **'Download all tables (PDF)'**
  String get downloadAllTablesPdf;

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get downloadPdf;

  /// No description provided for @downloadPdfForPrinting.
  ///
  /// In en, this message translates to:
  /// **'Download PDF for printing'**
  String get downloadPdfForPrinting;

  /// No description provided for @downloadPngImage.
  ///
  /// In en, this message translates to:
  /// **'Download PNG image'**
  String get downloadPngImage;

  /// No description provided for @dragToRotate.
  ///
  /// In en, this message translates to:
  /// **'Drag to rotate'**
  String get dragToRotate;

  /// No description provided for @dragWithTheMouseToRotateScrollToZoom.
  ///
  /// In en, this message translates to:
  /// **'Drag with the mouse to rotate · Scroll to zoom'**
  String get dragWithTheMouseToRotateScrollToZoom;

  /// No description provided for @eachPriceToman.
  ///
  /// In en, this message translates to:
  /// **'Each {price} Toman'**
  String eachPriceToman(Object price);

  /// No description provided for @earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier;

  /// No description provided for @eightByEightCm.
  ///
  /// In en, this message translates to:
  /// **'8 × 8 cm'**
  String get eightByEightCm;

  /// No description provided for @enterANumberFrom1ToMax.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 1 to {max}'**
  String enterANumberFrom1ToMax(Object max);

  /// No description provided for @enterAValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount'**
  String get enterAValidAmount;

  /// No description provided for @enterAValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get enterAValidNumber;

  /// No description provided for @enterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter code'**
  String get enterCode;

  /// No description provided for @enterPanel.
  ///
  /// In en, this message translates to:
  /// **'Enter Panel'**
  String get enterPanel;

  /// No description provided for @fakeOrMisleading.
  ///
  /// In en, this message translates to:
  /// **'Fake or misleading'**
  String get fakeOrMisleading;

  /// No description provided for @feature.
  ///
  /// In en, this message translates to:
  /// **'Feature'**
  String get feature;

  /// No description provided for @fileSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get fileSaved;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @findCafesRestaurantsShopsAndStreetVendorsAroundYou.
  ///
  /// In en, this message translates to:
  /// **'Find cafes, restaurants, shops and street vendors around you'**
  String get findCafesRestaurantsShopsAndStreetVendorsAroundYou;

  /// No description provided for @firstProductsStep.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} first products'**
  String firstProductsStep(Object count, Object total);

  /// No description provided for @followed.
  ///
  /// In en, this message translates to:
  /// **'Followed'**
  String get followed;

  /// No description provided for @forAllYourStores.
  ///
  /// In en, this message translates to:
  /// **'For all your stores'**
  String get forAllYourStores;

  /// No description provided for @forExampleBagsAndBackpacks.
  ///
  /// In en, this message translates to:
  /// **'For example, bags and backpacks'**
  String get forExampleBagsAndBackpacks;

  /// No description provided for @forExampleTheDistributorOrCustomerName.
  ///
  /// In en, this message translates to:
  /// **'For example, the distributor or customer name'**
  String get forExampleTheDistributorOrCustomerName;

  /// No description provided for @forgetCardReader.
  ///
  /// In en, this message translates to:
  /// **'Forget Card Reader'**
  String get forgetCardReader;

  /// No description provided for @forOwnerName.
  ///
  /// In en, this message translates to:
  /// **'In the name of {name}'**
  String forOwnerName(Object name);

  /// No description provided for @found.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get found;

  /// No description provided for @freePlanIsAlwaysActive.
  ///
  /// In en, this message translates to:
  /// **'The free plan is always active'**
  String get freePlanIsAlwaysActive;

  /// No description provided for @fromDateToDate.
  ///
  /// In en, this message translates to:
  /// **'From {start} to {end}'**
  String fromDateToDate(Object start, Object end);

  /// No description provided for @fromGallery.
  ///
  /// In en, this message translates to:
  /// **'From gallery'**
  String get fromGallery;

  /// No description provided for @fromStoresYouFollow.
  ///
  /// In en, this message translates to:
  /// **'From stores you follow'**
  String get fromStoresYouFollow;

  /// No description provided for @fromTheStoresYouTube.
  ///
  /// In en, this message translates to:
  /// **'From the store\'s YouTube'**
  String get fromTheStoresYouTube;

  /// No description provided for @fullComparison.
  ///
  /// In en, this message translates to:
  /// **'Full comparison'**
  String get fullComparison;

  /// No description provided for @grandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotal;

  /// No description provided for @haveAShop.
  ///
  /// In en, this message translates to:
  /// **'Have a shop?'**
  String get haveAShop;

  /// No description provided for @hearAboutNewItemsFirst.
  ///
  /// In en, this message translates to:
  /// **'Hear about new items first'**
  String get hearAboutNewItemsFirst;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @heightCountCm.
  ///
  /// In en, this message translates to:
  /// **'Height {count} cm'**
  String heightCountCm(Object count);

  /// No description provided for @helloName.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String helloName(Object name);

  /// No description provided for @hiddenFromBuyers.
  ///
  /// In en, this message translates to:
  /// **'Hidden from buyers'**
  String get hiddenFromBuyers;

  /// No description provided for @iHaveReadAndAcceptTheAppSellerRules.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the {app} seller rules'**
  String iHaveReadAndAcceptTheAppSellerRules(Object app);

  /// No description provided for @inappropriateContent.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate content'**
  String get inappropriateContent;

  /// No description provided for @inPlan.
  ///
  /// In en, this message translates to:
  /// **'In {plan}'**
  String inPlan(Object plan);

  /// No description provided for @instagramAndYouTubeLinks.
  ///
  /// In en, this message translates to:
  /// **'Instagram and YouTube links'**
  String get instagramAndYouTubeLinks;

  /// No description provided for @instagramPost.
  ///
  /// In en, this message translates to:
  /// **'Instagram post'**
  String get instagramPost;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get inStock;

  /// No description provided for @internetIsOff.
  ///
  /// In en, this message translates to:
  /// **'Internet is off'**
  String get internetIsOff;

  /// No description provided for @introduceYourStore.
  ///
  /// In en, this message translates to:
  /// **'Introduce Your Store'**
  String get introduceYourStore;

  /// No description provided for @introVideo.
  ///
  /// In en, this message translates to:
  /// **'Intro video'**
  String get introVideo;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @inventoryAndReports.
  ///
  /// In en, this message translates to:
  /// **'Inventory and reports'**
  String get inventoryAndReports;

  /// No description provided for @inventoryAndSales.
  ///
  /// In en, this message translates to:
  /// **'Inventory and sales'**
  String get inventoryAndSales;

  /// No description provided for @inYourSubscription.
  ///
  /// In en, this message translates to:
  /// **'In your subscription'**
  String get inYourSubscription;

  /// No description provided for @itemsAndPrices.
  ///
  /// In en, this message translates to:
  /// **'Items and prices'**
  String get itemsAndPrices;

  /// No description provided for @itemsSold.
  ///
  /// In en, this message translates to:
  /// **'Items sold'**
  String get itemsSold;

  /// No description provided for @lastSaleTimeAmount.
  ///
  /// In en, this message translates to:
  /// **'Last sale: {time} · {amount} Toman'**
  String lastSaleTimeAmount(Object time, Object amount);

  /// No description provided for @latestStockMoves.
  ///
  /// In en, this message translates to:
  /// **'Latest stock moves'**
  String get latestStockMoves;

  /// No description provided for @lengthByWidthByHeightCm.
  ///
  /// In en, this message translates to:
  /// **'{length} × {width} × {height} cm'**
  String lengthByWidthByHeightCm(Object length, Object width, Object height);

  /// No description provided for @lengthCm.
  ///
  /// In en, this message translates to:
  /// **'Length (cm)'**
  String get lengthCm;

  /// No description provided for @linkAddress.
  ///
  /// In en, this message translates to:
  /// **'Link address'**
  String get linkAddress;

  /// No description provided for @linkTitle.
  ///
  /// In en, this message translates to:
  /// **'Link title'**
  String get linkTitle;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @mainInformation.
  ///
  /// In en, this message translates to:
  /// **'Main information'**
  String get mainInformation;

  /// No description provided for @makeCover.
  ///
  /// In en, this message translates to:
  /// **'Make cover'**
  String get makeCover;

  /// No description provided for @makePosterAndDownload.
  ///
  /// In en, this message translates to:
  /// **'Make poster and download'**
  String get makePosterAndDownload;

  /// No description provided for @manageCategories.
  ///
  /// In en, this message translates to:
  /// **'Manage categories'**
  String get manageCategories;

  /// No description provided for @manageStores.
  ///
  /// In en, this message translates to:
  /// **'Manage Stores'**
  String get manageStores;

  /// No description provided for @manualPrice.
  ///
  /// In en, this message translates to:
  /// **'Manual price'**
  String get manualPrice;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @menuModeLetsCustomersOrderByTable.
  ///
  /// In en, this message translates to:
  /// **'With menu mode, customers see your menu with their table number.'**
  String get menuModeLetsCustomersOrderByTable;

  /// No description provided for @menuWithTableNumbers.
  ///
  /// In en, this message translates to:
  /// **'Menu with table numbers'**
  String get menuWithTableNumbers;

  /// No description provided for @moreDetailsOptional.
  ///
  /// In en, this message translates to:
  /// **'More details (optional)'**
  String get moreDetailsOptional;

  /// No description provided for @morePlansHaveHigherLimits.
  ///
  /// In en, this message translates to:
  /// **'Higher plans allow more stores'**
  String get morePlansHaveHigherLimits;

  /// No description provided for @moveTheMapToPutThePinOnYourDoor.
  ///
  /// In en, this message translates to:
  /// **'Move the map to put the pin on your door'**
  String get moveTheMapToPutThePinOnYourDoor;

  /// No description provided for @myCurrentSubscription.
  ///
  /// In en, this message translates to:
  /// **'My current subscription'**
  String get myCurrentSubscription;

  /// No description provided for @mySelections.
  ///
  /// In en, this message translates to:
  /// **'My selections'**
  String get mySelections;

  /// No description provided for @myStore.
  ///
  /// In en, this message translates to:
  /// **'My store'**
  String get myStore;

  /// No description provided for @myStorePage.
  ///
  /// In en, this message translates to:
  /// **'My store page'**
  String get myStorePage;

  /// No description provided for @myStores.
  ///
  /// In en, this message translates to:
  /// **'My stores'**
  String get myStores;

  /// No description provided for @mySubscription.
  ///
  /// In en, this message translates to:
  /// **'My subscription'**
  String get mySubscription;

  /// No description provided for @nearbyPlacesOnTheMapAndAr.
  ///
  /// In en, this message translates to:
  /// **'Nearby places on the map and AR'**
  String get nearbyPlacesOnTheMapAndAr;

  /// No description provided for @newCategory.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategory;

  /// No description provided for @newNotifications.
  ///
  /// In en, this message translates to:
  /// **'New notifications'**
  String get newNotifications;

  /// No description provided for @newProduct.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get newProduct;

  /// No description provided for @newProductAlerts.
  ///
  /// In en, this message translates to:
  /// **'New product alerts'**
  String get newProductAlerts;

  /// No description provided for @noAlertsDuringTheseHoursTheyStillShowInTheList.
  ///
  /// In en, this message translates to:
  /// **'No alerts during these hours; they still show in the list'**
  String get noAlertsDuringTheseHoursTheyStillShowInTheList;

  /// No description provided for @noAppNeeded.
  ///
  /// In en, this message translates to:
  /// **'No app needed'**
  String get noAppNeeded;

  /// No description provided for @noBookmarkedGoods.
  ///
  /// In en, this message translates to:
  /// **'No bookmarked goods'**
  String get noBookmarkedGoods;

  /// No description provided for @noBookmarkedStores.
  ///
  /// In en, this message translates to:
  /// **'No bookmarked stores'**
  String get noBookmarkedStores;

  /// No description provided for @noBusinessTypeIsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No business type is available.'**
  String get noBusinessTypeIsAvailable;

  /// No description provided for @noCategory.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get noCategory;

  /// No description provided for @noDiscount.
  ///
  /// In en, this message translates to:
  /// **'No discount'**
  String get noDiscount;

  /// No description provided for @noFreePlanIsAvailableRightNow.
  ///
  /// In en, this message translates to:
  /// **'No free plan is available right now'**
  String get noFreePlanIsAvailableRightNow;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noSalesYet.
  ///
  /// In en, this message translates to:
  /// **'No sales yet'**
  String get noSalesYet;

  /// No description provided for @noStockMovesYet.
  ///
  /// In en, this message translates to:
  /// **'No stock moves yet'**
  String get noStockMovesYet;

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not Connected'**
  String get notConnected;

  /// No description provided for @noTeamMembersYet.
  ///
  /// In en, this message translates to:
  /// **'No team members yet'**
  String get noTeamMembersYet;

  /// No description provided for @notEnoughStock.
  ///
  /// In en, this message translates to:
  /// **'Not enough stock'**
  String get notEnoughStock;

  /// No description provided for @nothingBookmarkedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing bookmarked yet'**
  String get nothingBookmarkedYet;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get nothingFound;

  /// No description provided for @nothingWithinDistanceOfYouWidenTheRangeOrTryAnotherName.
  ///
  /// In en, this message translates to:
  /// **'Nothing within {distance} of you. Widen the range or try another name.'**
  String nothingWithinDistanceOfYouWidenTheRangeOrTryAnotherName(Object distance);

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notificationSettings;

  /// No description provided for @notifyMeWhenItOpens.
  ///
  /// In en, this message translates to:
  /// **'Notify me when it opens'**
  String get notifyMeWhenItOpens;

  /// No description provided for @noTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get noTransactionsYet;

  /// No description provided for @numberOfProducts.
  ///
  /// In en, this message translates to:
  /// **'Number of products'**
  String get numberOfProducts;

  /// No description provided for @numberOfStores.
  ///
  /// In en, this message translates to:
  /// **'Number of stores'**
  String get numberOfStores;

  /// No description provided for @numberOfStoresProductsAndFeatures.
  ///
  /// In en, this message translates to:
  /// **'Number of stores, products and features'**
  String get numberOfStoresProductsAndFeatures;

  /// No description provided for @numberOfTables.
  ///
  /// In en, this message translates to:
  /// **'Number of tables'**
  String get numberOfTables;

  /// No description provided for @oneSubscriptionForSellerAndAllStores.
  ///
  /// In en, this message translates to:
  /// **'One subscription for «{seller}» and all its stores'**
  String oneSubscriptionForSellerAndAllStores(Object seller);

  /// No description provided for @onlyProductsInStock.
  ///
  /// In en, this message translates to:
  /// **'Only products in stock'**
  String get onlyProductsInStock;

  /// No description provided for @onlyProductsWithAr.
  ///
  /// In en, this message translates to:
  /// **'Only products with AR'**
  String get onlyProductsWithAr;

  /// No description provided for @onlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you'**
  String get onlyYou;

  /// No description provided for @onYourLeft.
  ///
  /// In en, this message translates to:
  /// **'On your left'**
  String get onYourLeft;

  /// No description provided for @onYourRight.
  ///
  /// In en, this message translates to:
  /// **'On your right'**
  String get onYourRight;

  /// No description provided for @openBluetoothSettingsOnTheCardReaderAndScanItsCode.
  ///
  /// In en, this message translates to:
  /// **'Open Bluetooth Settings on the card reader and scan its code'**
  String get openBluetoothSettingsOnTheCardReaderAndScanItsCode;

  /// No description provided for @openNow.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get openNow;

  /// No description provided for @ourPick.
  ///
  /// In en, this message translates to:
  /// **'Our pick'**
  String get ourPick;

  /// No description provided for @outOfStockForNow.
  ///
  /// In en, this message translates to:
  /// **'Out of stock for now'**
  String get outOfStockForNow;

  /// No description provided for @pageViewsToday.
  ///
  /// In en, this message translates to:
  /// **'Page views today'**
  String get pageViewsToday;

  /// No description provided for @pairCardReader.
  ///
  /// In en, this message translates to:
  /// **'Pair Card Reader'**
  String get pairCardReader;

  /// No description provided for @pairOnceAfterThatThePhoneConnectsByItself.
  ///
  /// In en, this message translates to:
  /// **'Pair once; after that the phone connects by itself'**
  String get pairOnceAfterThatThePhoneConnectsByItself;

  /// No description provided for @payAmountToman.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} Toman'**
  String payAmountToman(Object amount);

  /// No description provided for @payInPerson.
  ///
  /// In en, this message translates to:
  /// **'Pay In Person'**
  String get payInPerson;

  /// No description provided for @payInYourBankingApp.
  ///
  /// In en, this message translates to:
  /// **'Pay in your banking app'**
  String get payInYourBankingApp;

  /// No description provided for @paymentApproved.
  ///
  /// In en, this message translates to:
  /// **'Payment approved'**
  String get paymentApproved;

  /// No description provided for @paymentGateway.
  ///
  /// In en, this message translates to:
  /// **'Payment gateway'**
  String get paymentGateway;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment history'**
  String get paymentHistory;

  /// No description provided for @paymentStep.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get paymentStep;

  /// No description provided for @payMonthByMonth.
  ///
  /// In en, this message translates to:
  /// **'Pay month by month'**
  String get payMonthByMonth;

  /// No description provided for @percentLess.
  ///
  /// In en, this message translates to:
  /// **'{percent}% less'**
  String percentLess(Object percent);

  /// No description provided for @photoSaved.
  ///
  /// In en, this message translates to:
  /// **'Photo saved'**
  String get photoSaved;

  /// No description provided for @placedDragToMove.
  ///
  /// In en, this message translates to:
  /// **'Placed · drag to move'**
  String get placedDragToMove;

  /// No description provided for @planHasCountProductsAndAllAreCreated.
  ///
  /// In en, this message translates to:
  /// **'The {plan} plan allows {count} products and you have created them all. Upgrade for more.'**
  String planHasCountProductsAndAllAreCreated(Object plan, Object count);

  /// No description provided for @planHasCountStoresAndAllAreCreated.
  ///
  /// In en, this message translates to:
  /// **'The {plan} plan allows {count} stores and you have created them all. Upgrade for more.'**
  String planHasCountStoresAndAllAreCreated(Object plan, Object count);

  /// No description provided for @planProductLimitIsFull.
  ///
  /// In en, this message translates to:
  /// **'The product limit of the {plan} plan is full'**
  String planProductLimitIsFull(Object plan);

  /// No description provided for @planStoreLimitIsFull.
  ///
  /// In en, this message translates to:
  /// **'The store limit of the {plan} plan is full'**
  String planStoreLimitIsFull(Object plan);

  /// No description provided for @planSubscriptionActivated.
  ///
  /// In en, this message translates to:
  /// **'{plan} subscription activated'**
  String planSubscriptionActivated(Object plan);

  /// No description provided for @planSubscriptionDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{plan} subscription · {days} days left'**
  String planSubscriptionDaysLeft(Object plan, Object days);

  /// No description provided for @planSubscriptionDuration.
  ///
  /// In en, this message translates to:
  /// **'{plan} subscription · {duration}'**
  String planSubscriptionDuration(Object plan, Object duration);

  /// No description provided for @planSubscriptionFree.
  ///
  /// In en, this message translates to:
  /// **'{plan} subscription · free'**
  String planSubscriptionFree(Object plan);

  /// No description provided for @pleaseChooseABusinessType.
  ///
  /// In en, this message translates to:
  /// **'Please choose a business type.'**
  String get pleaseChooseABusinessType;

  /// No description provided for @pleaseChooseAtLeastOnePermission.
  ///
  /// In en, this message translates to:
  /// **'Please choose at least one permission.'**
  String get pleaseChooseAtLeastOnePermission;

  /// No description provided for @pointYourPhoneCameraAtTheCode.
  ///
  /// In en, this message translates to:
  /// **'Point your phone camera at the code'**
  String get pointYourPhoneCameraAtTheCode;

  /// No description provided for @previewForCustomer.
  ///
  /// In en, this message translates to:
  /// **'Preview For Customer'**
  String get previewForCustomer;

  /// No description provided for @priceAndStock.
  ///
  /// In en, this message translates to:
  /// **'Price and stock'**
  String get priceAndStock;

  /// No description provided for @priceForMonths.
  ///
  /// In en, this message translates to:
  /// **'Price for {months} months'**
  String priceForMonths(Object months);

  /// No description provided for @priceOfEverythingWithOneScan.
  ///
  /// In en, this message translates to:
  /// **'Price of everything with one scan'**
  String get priceOfEverythingWithOneScan;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get priceRange;

  /// No description provided for @priceRangeToman.
  ///
  /// In en, this message translates to:
  /// **'Price range (toman)'**
  String get priceRangeToman;

  /// No description provided for @pricesAreInToman.
  ///
  /// In en, this message translates to:
  /// **'Prices Are In Toman'**
  String get pricesAreInToman;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @productCardsWithStock.
  ///
  /// In en, this message translates to:
  /// **'Product cards with stock'**
  String get productCardsWithStock;

  /// No description provided for @productNameForExampleMilkOrLatte.
  ///
  /// In en, this message translates to:
  /// **'Product name, for example milk or latte'**
  String get productNameForExampleMilkOrLatte;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get productNotFound;

  /// No description provided for @productRunningLow.
  ///
  /// In en, this message translates to:
  /// **'Product running low'**
  String get productRunningLow;

  /// No description provided for @productsAndCategories.
  ///
  /// In en, this message translates to:
  /// **'Products and categories'**
  String get productsAndCategories;

  /// No description provided for @productsInAllStores.
  ///
  /// In en, this message translates to:
  /// **'Products in all stores'**
  String get productsInAllStores;

  /// No description provided for @productsInCategories.
  ///
  /// In en, this message translates to:
  /// **'{products} products in {categories} categories'**
  String productsInCategories(Object products, Object categories);

  /// No description provided for @profitByPeriod.
  ///
  /// In en, this message translates to:
  /// **'Profit by period'**
  String get profitByPeriod;

  /// No description provided for @profitReportsShowWhatYouEarnFromEverySale.
  ///
  /// In en, this message translates to:
  /// **'Profit reports show what you earn from every sale.'**
  String get profitReportsShowWhatYouEarnFromEverySale;

  /// No description provided for @profitThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Profit this week'**
  String get profitThisWeek;

  /// No description provided for @purchaseValueAmount.
  ///
  /// In en, this message translates to:
  /// **'Purchase value {amount}'**
  String purchaseValueAmount(Object amount);

  /// No description provided for @putTheQrAtTheDoorOrOnTheTableInTheFrame.
  ///
  /// In en, this message translates to:
  /// **'Put the QR at the door or on the table in the frame'**
  String get putTheQrAtTheDoorOrOnTheTableInTheFrame;

  /// No description provided for @qrAlwaysGoesToThisStorePageNoNeedToReprintWhenProductsChange.
  ///
  /// In en, this message translates to:
  /// **'Your QR always goes to this store page; no need to reprint when products change.'**
  String get qrAlwaysGoesToThisStorePageNoNeedToReprintWhenProductsChange;

  /// No description provided for @qrAndPoster.
  ///
  /// In en, this message translates to:
  /// **'QR and poster'**
  String get qrAndPoster;

  /// No description provided for @qrCodeOnly.
  ///
  /// In en, this message translates to:
  /// **'QR code only'**
  String get qrCodeOnly;

  /// No description provided for @qrForEachTable.
  ///
  /// In en, this message translates to:
  /// **'QR for each table'**
  String get qrForEachTable;

  /// No description provided for @qrPerTable.
  ///
  /// In en, this message translates to:
  /// **'A QR code for each table'**
  String get qrPerTable;

  /// No description provided for @quantitySold.
  ///
  /// In en, this message translates to:
  /// **'{count} sold'**
  String quantitySold(Object count);

  /// No description provided for @quickSale.
  ///
  /// In en, this message translates to:
  /// **'Quick sale'**
  String get quickSale;

  /// No description provided for @quickSaleRecordsYourSalesAndUpdatesTheStock.
  ///
  /// In en, this message translates to:
  /// **'Quick sale records your sales and updates the stock.'**
  String get quickSaleRecordsYourSalesAndUpdatesTheStock;

  /// No description provided for @quietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get quietHours;

  /// No description provided for @recentScans.
  ///
  /// In en, this message translates to:
  /// **'Recent scans'**
  String get recentScans;

  /// No description provided for @recentVisits.
  ///
  /// In en, this message translates to:
  /// **'Recent visits'**
  String get recentVisits;

  /// No description provided for @recordEveryMoveSoTheStoreStockStaysRight.
  ///
  /// In en, this message translates to:
  /// **'Record every move so the store stock stays right.'**
  String get recordEveryMoveSoTheStoreStockStaysRight;

  /// No description provided for @recordInOrOut.
  ///
  /// In en, this message translates to:
  /// **'Record in or out'**
  String get recordInOrOut;

  /// No description provided for @recordKind.
  ///
  /// In en, this message translates to:
  /// **'Record {kind}'**
  String recordKind(Object kind);

  /// No description provided for @recordSale.
  ///
  /// In en, this message translates to:
  /// **'Record sale'**
  String get recordSale;

  /// No description provided for @recordSaleShort.
  ///
  /// In en, this message translates to:
  /// **'New sale'**
  String get recordSaleShort;

  /// No description provided for @recordStockMove.
  ///
  /// In en, this message translates to:
  /// **'Record stock move'**
  String get recordStockMove;

  /// No description provided for @remainingDaysAreDeductedFromThePrice.
  ///
  /// In en, this message translates to:
  /// **'The remaining days are deducted from the price'**
  String get remainingDaysAreDeductedFromThePrice;

  /// No description provided for @remainingDaysCredit.
  ///
  /// In en, this message translates to:
  /// **'Remaining days credit'**
  String get remainingDaysCredit;

  /// No description provided for @replaceGlbOrUsdzFile.
  ///
  /// In en, this message translates to:
  /// **'Replace glb or usdz file'**
  String get replaceGlbOrUsdzFile;

  /// No description provided for @reportAProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportAProblem;

  /// No description provided for @runningLow.
  ///
  /// In en, this message translates to:
  /// **'Running low'**
  String get runningLow;

  /// No description provided for @runningLowOrOut.
  ///
  /// In en, this message translates to:
  /// **'Running low or out'**
  String get runningLowOrOut;

  /// No description provided for @saleRecorded.
  ///
  /// In en, this message translates to:
  /// **'Sale recorded'**
  String get saleRecorded;

  /// No description provided for @salesAndProfitReport.
  ///
  /// In en, this message translates to:
  /// **'Sales and profit report'**
  String get salesAndProfitReport;

  /// No description provided for @salesInvoice.
  ///
  /// In en, this message translates to:
  /// **'Sales invoice'**
  String get salesInvoice;

  /// No description provided for @salesMinusPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Sales minus purchase price'**
  String get salesMinusPurchasePrice;

  /// No description provided for @salesOfPeriod.
  ///
  /// In en, this message translates to:
  /// **'Sales of the period'**
  String get salesOfPeriod;

  /// No description provided for @salesReport.
  ///
  /// In en, this message translates to:
  /// **'Sales report'**
  String get salesReport;

  /// No description provided for @salesThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Sales this month'**
  String get salesThisMonth;

  /// No description provided for @salesThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Sales this week'**
  String get salesThisWeek;

  /// No description provided for @salesThisYear.
  ///
  /// In en, this message translates to:
  /// **'Sales this year'**
  String get salesThisYear;

  /// No description provided for @salesToday.
  ///
  /// In en, this message translates to:
  /// **'Sales today'**
  String get salesToday;

  /// No description provided for @sameNameTheBankShows.
  ///
  /// In en, this message translates to:
  /// **'Same name the bank shows'**
  String get sameNameTheBankShows;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @scanAndChoosePayInPerson.
  ///
  /// In en, this message translates to:
  /// **'Scan and choose, pay in person'**
  String get scanAndChoosePayInPerson;

  /// No description provided for @scanIt.
  ///
  /// In en, this message translates to:
  /// **'Scan it'**
  String get scanIt;

  /// No description provided for @scansInTheLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Scans in the last 7 days'**
  String get scansInTheLast7Days;

  /// No description provided for @scanStoreQr.
  ///
  /// In en, this message translates to:
  /// **'Scan store QR'**
  String get scanStoreQr;

  /// No description provided for @scanTheQrToSeeEveryItemAndPrice.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR to see every item and price'**
  String get scanTheQrToSeeEveryItemAndPrice;

  /// No description provided for @searchByProductName.
  ///
  /// In en, this message translates to:
  /// **'Search by product name'**
  String get searchByProductName;

  /// No description provided for @searchStoresCafesOrProducts.
  ///
  /// In en, this message translates to:
  /// **'Search stores, cafés or products'**
  String get searchStoresCafesOrProducts;

  /// No description provided for @searchStoresOrGoodsOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Search stores or goods on the map'**
  String get searchStoresOrGoodsOnTheMap;

  /// No description provided for @seeGoods.
  ///
  /// In en, this message translates to:
  /// **'See goods'**
  String get seeGoods;

  /// No description provided for @seeInYourRoom.
  ///
  /// In en, this message translates to:
  /// **'See in your room'**
  String get seeInYourRoom;

  /// No description provided for @seeItemsAddUpTheTotalBuyInPerson.
  ///
  /// In en, this message translates to:
  /// **'See items, add up the total, buy in person'**
  String get seeItemsAddUpTheTotalBuyInPerson;

  /// No description provided for @seeMyStorePage.
  ///
  /// In en, this message translates to:
  /// **'See my store page'**
  String get seeMyStorePage;

  /// No description provided for @seePlans.
  ///
  /// In en, this message translates to:
  /// **'See Plans'**
  String get seePlans;

  /// No description provided for @seePricesBeforeYouBuy.
  ///
  /// In en, this message translates to:
  /// **'See prices before you buy'**
  String get seePricesBeforeYouBuy;

  /// No description provided for @seeRecentVisits.
  ///
  /// In en, this message translates to:
  /// **'See recent visits'**
  String get seeRecentVisits;

  /// No description provided for @selectAProduct.
  ///
  /// In en, this message translates to:
  /// **'Select a product'**
  String get selectAProduct;

  /// No description provided for @selectedSubscription.
  ///
  /// In en, this message translates to:
  /// **'Selected subscription'**
  String get selectedSubscription;

  /// No description provided for @selectGlbOrUsdzFile.
  ///
  /// In en, this message translates to:
  /// **'Select glb or usdz file'**
  String get selectGlbOrUsdzFile;

  /// No description provided for @sellerPanel.
  ///
  /// In en, this message translates to:
  /// **'Seller panel'**
  String get sellerPanel;

  /// No description provided for @sellSeveralItemsInOneTap.
  ///
  /// In en, this message translates to:
  /// **'Sell several items in a few taps'**
  String get sellSeveralItemsInOneTap;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSaved;

  /// No description provided for @showCountResults.
  ///
  /// In en, this message translates to:
  /// **'Show {count} results'**
  String showCountResults(Object count);

  /// No description provided for @shownOnlyAfterBuyAndPay.
  ///
  /// In en, this message translates to:
  /// **'Shown only after the customer taps buy and pay.'**
  String get shownOnlyAfterBuyAndPay;

  /// No description provided for @showOnStorePage.
  ///
  /// In en, this message translates to:
  /// **'Show on store page'**
  String get showOnStorePage;

  /// No description provided for @showResults.
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get showResults;

  /// No description provided for @showTheReceiptToTheSeller.
  ///
  /// In en, this message translates to:
  /// **'Show the receipt to the seller'**
  String get showTheReceiptToTheSeller;

  /// No description provided for @signInToBookmarkStoresAndGoods.
  ///
  /// In en, this message translates to:
  /// **'Sign in to bookmark stores and goods'**
  String get signInToBookmarkStoresAndGoods;

  /// No description provided for @sinceDate.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String sinceDate(Object date);

  /// No description provided for @smallSticker.
  ///
  /// In en, this message translates to:
  /// **'Small sticker'**
  String get smallSticker;

  /// No description provided for @soldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get soldOut;

  /// No description provided for @sortedBy.
  ///
  /// In en, this message translates to:
  /// **'Sorted by {sort}'**
  String sortedBy(Object sort);

  /// No description provided for @specTitle.
  ///
  /// In en, this message translates to:
  /// **'Spec title'**
  String get specTitle;

  /// No description provided for @startBrowsing.
  ///
  /// In en, this message translates to:
  /// **'Start browsing'**
  String get startBrowsing;

  /// No description provided for @stepOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOfTotal(Object step, Object total);

  /// No description provided for @stickerAndCounterStandTemplates.
  ///
  /// In en, this message translates to:
  /// **'Sticker and counter stand templates'**
  String get stickerAndCounterStandTemplates;

  /// No description provided for @stickItAtTheDoorSoPassersBySeeThePrices.
  ///
  /// In en, this message translates to:
  /// **'Stick it at the door so passers-by see the prices.'**
  String get stickItAtTheDoorSoPassersBySeeThePrices;

  /// No description provided for @stockAfterSaving.
  ///
  /// In en, this message translates to:
  /// **'Stock after saving'**
  String get stockAfterSaving;

  /// No description provided for @stockCount.
  ///
  /// In en, this message translates to:
  /// **'Stock {count}'**
  String stockCount(Object count);

  /// No description provided for @stockGoesDownWithEverySale.
  ///
  /// In en, this message translates to:
  /// **'Stock goes down with every sale'**
  String get stockGoesDownWithEverySale;

  /// No description provided for @stockIn.
  ///
  /// In en, this message translates to:
  /// **'Stock in'**
  String get stockIn;

  /// No description provided for @stockMoveRecorded.
  ///
  /// In en, this message translates to:
  /// **'Stock move recorded'**
  String get stockMoveRecorded;

  /// No description provided for @stockMoves.
  ///
  /// In en, this message translates to:
  /// **'Stock moves'**
  String get stockMoves;

  /// No description provided for @stockValueAtPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Stock value at purchase price'**
  String get stockValueAtPurchasePrice;

  /// No description provided for @storeCafeOrRestaurantName.
  ///
  /// In en, this message translates to:
  /// **'Store, cafe or restaurant name'**
  String get storeCafeOrRestaurantName;

  /// No description provided for @storeIsHiddenUntilApproved.
  ///
  /// In en, this message translates to:
  /// **'Customers will not see this store until an admin approves it.'**
  String get storeIsHiddenUntilApproved;

  /// No description provided for @storeIsNotApprovedYet.
  ///
  /// In en, this message translates to:
  /// **'Store is not approved yet.'**
  String get storeIsNotApprovedYet;

  /// No description provided for @storeIsPercentReady.
  ///
  /// In en, this message translates to:
  /// **'Your store is {percent}% ready'**
  String storeIsPercentReady(Object percent);

  /// No description provided for @storeNameAndCity.
  ///
  /// In en, this message translates to:
  /// **'Store name and city'**
  String get storeNameAndCity;

  /// No description provided for @storeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Store Not Found'**
  String get storeNotFound;

  /// No description provided for @storeOrProductName.
  ///
  /// In en, this message translates to:
  /// **'Store or product name'**
  String get storeOrProductName;

  /// No description provided for @storePageAndQr.
  ///
  /// In en, this message translates to:
  /// **'Store page and QR'**
  String get storePageAndQr;

  /// No description provided for @storeProfile.
  ///
  /// In en, this message translates to:
  /// **'Store profile'**
  String get storeProfile;

  /// No description provided for @storesAroundYou.
  ///
  /// In en, this message translates to:
  /// **'Stores around you'**
  String get storesAroundYou;

  /// No description provided for @straightAhead.
  ///
  /// In en, this message translates to:
  /// **'Straight ahead'**
  String get straightAhead;

  /// No description provided for @subscriptionPayment.
  ///
  /// In en, this message translates to:
  /// **'Subscription payment'**
  String get subscriptionPayment;

  /// No description provided for @supportAndFaq.
  ///
  /// In en, this message translates to:
  /// **'Support and FAQ'**
  String get supportAndFaq;

  /// No description provided for @switchStore.
  ///
  /// In en, this message translates to:
  /// **'Switch Store'**
  String get switchStore;

  /// No description provided for @tableNumber.
  ///
  /// In en, this message translates to:
  /// **'Table {number}'**
  String tableNumber(Object number);

  /// No description provided for @tableNumberBill.
  ///
  /// In en, this message translates to:
  /// **'Table {number} bill'**
  String tableNumberBill(Object number);

  /// No description provided for @tapAnItemToAddOneStockGoesDownAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Tap an item to add one; stock goes down automatically.'**
  String get tapAnItemToAddOneStockGoesDownAutomatically;

  /// No description provided for @tapItemsAfterSavingStockUpdatesAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Tap items; after saving, stock updates automatically.'**
  String get tapItemsAfterSavingStockUpdatesAutomatically;

  /// No description provided for @tapTheBookmarkOnAStoreOrProduct.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on a store or product'**
  String get tapTheBookmarkOnAStoreOrProduct;

  /// No description provided for @teamLimitOfThePlanIsFull.
  ///
  /// In en, this message translates to:
  /// **'The team member limit of your plan is full'**
  String get teamLimitOfThePlanIsFull;

  /// No description provided for @teamMembers.
  ///
  /// In en, this message translates to:
  /// **'Team members'**
  String get teamMembers;

  /// No description provided for @teamMembersHelpYouRunTheStore.
  ///
  /// In en, this message translates to:
  /// **'Team members help you run the store.'**
  String get teamMembersHelpYouRunTheStore;

  /// No description provided for @teamMembersInPanel.
  ///
  /// In en, this message translates to:
  /// **'Team members in panel'**
  String get teamMembersInPanel;

  /// No description provided for @teamMembersWorkWithTheirOwnAccountsAndSeeOnlyWhatYouAllow.
  ///
  /// In en, this message translates to:
  /// **'Team members work with their own accounts and see only what you allow.'**
  String get teamMembersWorkWithTheirOwnAccountsAndSeeOnlyWhatYouAllow;

  /// No description provided for @template.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get template;

  /// No description provided for @temporarilyClosedToday.
  ///
  /// In en, this message translates to:
  /// **'Temporarily Closed Today'**
  String get temporarilyClosedToday;

  /// No description provided for @textAtTheTopOfThePoster.
  ///
  /// In en, this message translates to:
  /// **'Text at the top of the poster'**
  String get textAtTheTopOfThePoster;

  /// No description provided for @theCardReaderIsBusy.
  ///
  /// In en, this message translates to:
  /// **'The card reader is busy'**
  String get theCardReaderIsBusy;

  /// No description provided for @theIconOnTheMapComesFromThisChoice.
  ///
  /// In en, this message translates to:
  /// **'The icon on the map comes from this choice.'**
  String get theIconOnTheMapComesFromThisChoice;

  /// No description provided for @theLinkIsWrongOrTheStoreIsNotActive.
  ///
  /// In en, this message translates to:
  /// **'The link is wrong or the store is not active.'**
  String get theLinkIsWrongOrTheStoreIsNotActive;

  /// No description provided for @theOrderOfThisListIsTheOrderOfCategoriesOnTheStorePageDragTheHandleToMove.
  ///
  /// In en, this message translates to:
  /// **'The order of this list is the order of categories on the store page. Drag the handle to move.'**
  String get theOrderOfThisListIsTheOrderOfCategoriesOnTheStorePageDragTheHandleToMove;

  /// No description provided for @thePaymentWasApprovedButTheSaleWasNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'The payment was approved, but the sale was not recorded'**
  String get thePaymentWasApprovedButTheSaleWasNotRecorded;

  /// No description provided for @theRightSubscriptionForYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'The right subscription for your business'**
  String get theRightSubscriptionForYourBusiness;

  /// No description provided for @theServerDidNotAnswerTryAgainInAMoment.
  ///
  /// In en, this message translates to:
  /// **'The server did not answer. Try again in a moment.'**
  String get theServerDidNotAnswerTryAgainInAMoment;

  /// No description provided for @theTableNumberIsWrittenOnTheCustomersBill.
  ///
  /// In en, this message translates to:
  /// **'The table number is written on the customer\'s bill.'**
  String get theTableNumberIsWrittenOnTheCustomersBill;

  /// No description provided for @thisAmountIsTheFeeForUsingApp.
  ///
  /// In en, this message translates to:
  /// **'This amount is the fee for using {app}. Your customers\' payments still go straight to your own card.'**
  String thisAmountIsTheFeeForUsingApp(Object app);

  /// No description provided for @thisCodeIsNotAStoreQr.
  ///
  /// In en, this message translates to:
  /// **'This code is not a store QR'**
  String get thisCodeIsNotAStoreQr;

  /// No description provided for @thisFeatureIsNotInYourSubscription.
  ///
  /// In en, this message translates to:
  /// **'This feature is not in your subscription'**
  String get thisFeatureIsNotInYourSubscription;

  /// No description provided for @thisIsNotAnOnlinePurchasePayByCardTransferAndCollectYourItemsInPerson.
  ///
  /// In en, this message translates to:
  /// **'This is not an online purchase; pay by card transfer and collect your items in person.'**
  String get thisIsNotAnOnlinePurchasePayByCardTransferAndCollectYourItemsInPerson;

  /// No description provided for @thisListIsOnlyOnYourPhoneYouCanShowItToTheSellerToCollectItFaster.
  ///
  /// In en, this message translates to:
  /// **'This list is only on your phone. You can show it to the seller to collect it faster.'**
  String get thisListIsOnlyOnYourPhoneYouCanShowItToTheSellerToCollectItFaster;

  /// No description provided for @thisModelIsLargerThanSizeMb.
  ///
  /// In en, this message translates to:
  /// **'This model is larger than {size} MB'**
  String thisModelIsLargerThanSizeMb(Object size);

  /// No description provided for @thisStoreHasNotAddedPaymentDetailsYet.
  ///
  /// In en, this message translates to:
  /// **'This store has not added payment details yet.'**
  String get thisStoreHasNotAddedPaymentDetailsYet;

  /// No description provided for @thisStoreWasBlockedBySupport.
  ///
  /// In en, this message translates to:
  /// **'This store was blocked by support.'**
  String get thisStoreWasBlockedBySupport;

  /// No description provided for @thisVideoIsLargerThanSizeMb.
  ///
  /// In en, this message translates to:
  /// **'This video is larger than {size} MB'**
  String thisVideoIsLargerThanSizeMb(Object size);

  /// No description provided for @threeD.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get threeD;

  /// No description provided for @threeMonths.
  ///
  /// In en, this message translates to:
  /// **'3 months'**
  String get threeMonths;

  /// No description provided for @timesUnit.
  ///
  /// In en, this message translates to:
  /// **'times'**
  String get timesUnit;

  /// No description provided for @tomanPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Toman per month'**
  String get tomanPerMonth;

  /// No description provided for @topSellers.
  ///
  /// In en, this message translates to:
  /// **'Top sellers'**
  String get topSellers;

  /// No description provided for @toStoreWithYourOwnBankingApp.
  ///
  /// In en, this message translates to:
  /// **'To {store}, with your own banking app'**
  String toStoreWithYourOwnBankingApp(Object store);

  /// No description provided for @transactionFailed.
  ///
  /// In en, this message translates to:
  /// **'Transaction failed'**
  String get transactionFailed;

  /// No description provided for @tryAnotherFilter.
  ///
  /// In en, this message translates to:
  /// **'Try another filter'**
  String get tryAnotherFilter;

  /// No description provided for @turnOnAlertsToHearAboutNewProducts.
  ///
  /// In en, this message translates to:
  /// **'Turn on alerts to hear about new products'**
  String get turnOnAlertsToHearAboutNewProducts;

  /// No description provided for @turnOnLocationToSeeWhatIsNearby.
  ///
  /// In en, this message translates to:
  /// **'Turn on location to see what is nearby'**
  String get turnOnLocationToSeeWhatIsNearby;

  /// No description provided for @typeAPriceToChargeTheCardReader.
  ///
  /// In en, this message translates to:
  /// **'Type a price to charge the card reader'**
  String get typeAPriceToChargeTheCardReader;

  /// No description provided for @typeAStoreOrProductName.
  ///
  /// In en, this message translates to:
  /// **'Type a store or product name'**
  String get typeAStoreOrProductName;

  /// No description provided for @unitPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Unit purchase price'**
  String get unitPurchasePrice;

  /// No description provided for @unlimitedProducts.
  ///
  /// In en, this message translates to:
  /// **'Unlimited products'**
  String get unlimitedProducts;

  /// No description provided for @unlimitedStores.
  ///
  /// In en, this message translates to:
  /// **'Unlimited stores'**
  String get unlimitedStores;

  /// No description provided for @unlimitedTeamMembers.
  ///
  /// In en, this message translates to:
  /// **'Unlimited team members'**
  String get unlimitedTeamMembers;

  /// No description provided for @untilDate.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String untilDate(Object date);

  /// No description provided for @upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @upgradeAnyTimeRemainingDaysAreDeducted.
  ///
  /// In en, this message translates to:
  /// **'Upgrade any time; remaining days are deducted'**
  String get upgradeAnyTimeRemainingDaysAreDeducted;

  /// No description provided for @upgradeDeductsRemainingDaysOfThisSubscription.
  ///
  /// In en, this message translates to:
  /// **'Upgrading deducts the remaining days of this subscription from the new price. When it ends, your store pages stay open but editing and quick sale are closed until you renew.'**
  String get upgradeDeductsRemainingDaysOfThisSubscription;

  /// No description provided for @upgradeToPlan.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to {plan}'**
  String upgradeToPlan(Object plan);

  /// No description provided for @uploadAVideoOrAddAYouTubeLink.
  ///
  /// In en, this message translates to:
  /// **'Upload a video or add a YouTube link.'**
  String get uploadAVideoOrAddAYouTubeLink;

  /// No description provided for @uploadTheGlbFileFirstUsdzIsOnlyForIphoneAndIpad.
  ///
  /// In en, this message translates to:
  /// **'Upload the glb file first; usdz is only for iPhone and iPad.'**
  String get uploadTheGlbFileFirstUsdzIsOnlyForIphoneAndIpad;

  /// No description provided for @upToCountProductsInPlan.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} products in the {plan} plan'**
  String upToCountProductsInPlan(Object count, Object plan);

  /// No description provided for @upToCountStoresInPlan.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} stores in the {plan} plan'**
  String upToCountStoresInPlan(Object count, Object plan);

  /// No description provided for @upToDistance.
  ///
  /// In en, this message translates to:
  /// **'Up to {distance}'**
  String upToDistance(Object distance);

  /// No description provided for @usedOfLimitStores.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} stores'**
  String usedOfLimitStores(Object used, Object limit);

  /// No description provided for @videoAndLinksShowBuyersYourProductsBetter.
  ///
  /// In en, this message translates to:
  /// **'Video and links show buyers your products and store better.'**
  String get videoAndLinksShowBuyersYourProductsBetter;

  /// No description provided for @videoOnYouTube.
  ///
  /// In en, this message translates to:
  /// **'Video on YouTube'**
  String get videoOnYouTube;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @weTextAVerificationCodeToYourMobile.
  ///
  /// In en, this message translates to:
  /// **'We text a verification code to your mobile'**
  String get weTextAVerificationCodeToYourMobile;

  /// No description provided for @weWillLetYouKnowWhenItOpens.
  ///
  /// In en, this message translates to:
  /// **'We will let you know when it opens'**
  String get weWillLetYouKnowWhenItOpens;

  /// No description provided for @whatIsWrong.
  ///
  /// In en, this message translates to:
  /// **'What is wrong?'**
  String get whatIsWrong;

  /// No description provided for @whatIsYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'What Is Your Business?'**
  String get whatIsYourBusiness;

  /// No description provided for @whenAProductRunsLowOrSellsOut.
  ///
  /// In en, this message translates to:
  /// **'When a product runs low or sells out'**
  String get whenAProductRunsLowOrSellsOut;

  /// No description provided for @widenTheRange.
  ///
  /// In en, this message translates to:
  /// **'Widen the range'**
  String get widenTheRange;

  /// No description provided for @widthCm.
  ///
  /// In en, this message translates to:
  /// **'Width (cm)'**
  String get widthCm;

  /// No description provided for @withAr.
  ///
  /// In en, this message translates to:
  /// **'With AR'**
  String get withAr;

  /// No description provided for @withoutA3dModelThe3dTabAndArButtonAreNotShownToBuyers.
  ///
  /// In en, this message translates to:
  /// **'Without a 3D model, the 3D tab and AR button are not shown to buyers.'**
  String get withoutA3dModelThe3dTabAndArButtonAreNotShownToBuyers;

  /// No description provided for @wrongAddress.
  ///
  /// In en, this message translates to:
  /// **'Wrong address'**
  String get wrongAddress;

  /// No description provided for @wrongPrice.
  ///
  /// In en, this message translates to:
  /// **'Wrong price'**
  String get wrongPrice;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @youAreOfflinePricesMayBeOutOfDate.
  ///
  /// In en, this message translates to:
  /// **'You are offline; prices may be out of date.'**
  String get youAreOfflinePricesMayBeOutOfDate;

  /// No description provided for @youCanSeeTheMenuButPricesMayChangeBeforeItOpens.
  ///
  /// In en, this message translates to:
  /// **'You can see the menu, but prices may change before it opens.'**
  String get youCanSeeTheMenuButPricesMayChangeBeforeItOpens;

  /// No description provided for @youCanStillSeeTheLastStoresYouVisitedPricesMayBeOutOfDate.
  ///
  /// In en, this message translates to:
  /// **'You can still see the last stores you visited; prices may be out of date.'**
  String get youCanStillSeeTheLastStoresYouVisitedPricesMayBeOutOfDate;

  /// No description provided for @youHaveNotCreatedAStoreYet.
  ///
  /// In en, this message translates to:
  /// **'You have not created a store yet'**
  String get youHaveNotCreatedAStoreYet;

  /// No description provided for @youHaveNotSelectedAnythingYet.
  ///
  /// In en, this message translates to:
  /// **'You Have Not Selected Anything Yet'**
  String get youHaveNotSelectedAnythingYet;

  /// No description provided for @youHaveNotVisitedAnyStoreYet.
  ///
  /// In en, this message translates to:
  /// **'You have not visited any store yet'**
  String get youHaveNotVisitedAnyStoreYet;

  /// No description provided for @youMustAcceptTheRules.
  ///
  /// In en, this message translates to:
  /// **'You must accept the rules'**
  String get youMustAcceptTheRules;

  /// No description provided for @yourBill.
  ///
  /// In en, this message translates to:
  /// **'Your bill'**
  String get yourBill;

  /// No description provided for @yourOwnColorAndTextOnThePoster.
  ///
  /// In en, this message translates to:
  /// **'Your own color and text on the poster'**
  String get yourOwnColorAndTextOnThePoster;

  /// No description provided for @yourSelections.
  ///
  /// In en, this message translates to:
  /// **'Your Selections'**
  String get yourSelections;

  /// No description provided for @yourStoreProfileWasCreated.
  ///
  /// In en, this message translates to:
  /// **'Your store profile was created'**
  String get yourStoreProfileWasCreated;

  /// No description provided for @yourStoreQr.
  ///
  /// In en, this message translates to:
  /// **'Your store QR'**
  String get yourStoreQr;

  /// No description provided for @yourUsage.
  ///
  /// In en, this message translates to:
  /// **'Your usage'**
  String get yourUsage;

  /// No description provided for @youShopWithTheSameAccountTheStoreTabOpensAfterThisStep.
  ///
  /// In en, this message translates to:
  /// **'You shop with the same account; the store tab opens after this step'**
  String get youShopWithTheSameAccountTheStoreTabOpensAfterThisStep;

  /// No description provided for @youTube.
  ///
  /// In en, this message translates to:
  /// **'YouTube'**
  String get youTube;

  /// No description provided for @youWorkInThisStoreAsATeamMember.
  ///
  /// In en, this message translates to:
  /// **'You work in this store as a team member'**
  String get youWorkInThisStoreAsATeamMember;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en', 'fa', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
