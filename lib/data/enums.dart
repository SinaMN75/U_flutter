import "package:u/utilities.dart";

mixin UNumericIdentifiable {
  int get number;

  String get titleFa;

  String get titleEn;

  String get localizedTitle => UApp.locale() == "fa" ? titleFa : titleEn;
}

extension NumericEnumExtension<T extends Enum> on Iterable<T> {
  static int _number(Object e) => e is UNumericIdentifiable ? e.number : (e as dynamic).number as int;

  static String _titleFa(Object e) => e is UNumericIdentifiable ? e.titleFa : (e as dynamic).titleFa as String;

  static String _titleEn(Object e) => e is UNumericIdentifiable ? e.titleEn : (e as dynamic).titleEn as String;

  static String _localizedTitle(Object e) => e is UNumericIdentifiable ? e.localizedTitle : (e as dynamic).localizedTitle as String;

  List<int> get numbers => <int>[for (final T e in this) _number(e)];

  List<String> get titlesFa => <String>[for (final T e in this) _titleFa(e)];

  List<String> get titlesEn => <String>[for (final T e in this) _titleEn(e)];

  List<Map<String, dynamic>> toMapList() => <Map<String, dynamic>>[
    for (final T e in this) <String, dynamic>{"number": _number(e), "titleFa": _titleFa(e), "titleEn": _titleEn(e)},
  ];

  T? fromNumber(int id) {
    for (final T e in this) {
      if (_number(e) == id) return e;
    }
    return null;
  }

  T fromNumericIdOrThrow(int id) {
    final T? result = fromNumber(id);
    if (result == null) {
      throw ArgumentError.value(
        id,
        "id",
        'No ${T.toString().split('.').first} found with numericId $id',
      );
    }
    return result;
  }

  List<T> fromNumbers(Iterable<int> numbers) => <T>[
    for (final int n in numbers) ?fromNumber(n),
  ];

  /// The values of one hundred-group, e.g. `TagHotel.values.group(500)` = the hotel amenities (501, 502...).
  List<T> group(int hundred) => <T>[
    for (final T e in this)
      if (_number(e) ~/ 100 == hundred ~/ 100) e,
  ];

  List<String> titlesFromNumbers(
    Iterable<int> numbers, {
    bool localized = true,
  }) => <String>[
    for (final T e in fromNumbers(numbers))
      if (localized) _localizedTitle(e) else _titleEn(e),
  ];
}

enum Usc with UNumericIdentifiable {
  success("موفقیت", "Success", 200),
  created("ایجاد شده", "Created", 201),
  deleted("حذف شده", "Deleted", 211),
  processCompleted("پردازش کامل شد", "Process Completed", 212),
  badRequest("درخواست نامعتبر", "Bad Request", 400),
  unAuthorized("احراز هویت نشده", "Unauthorized", 401),
  forbidden("دسترسی ممنوع", "Forbidden", 403),
  notFound("یافت نشد", "Not Found", 404),
  conflict("تداخل", "Conflict", 409),
  payloadTooLarge("حجم بار بیش از حد", "Payload Too Large", 413),
  tooManyRequests("تعداد درخواست‌ها بیش از حد مجاز", "Too Many Requests", 429),
  mediaTypeNotSupported("نوع رسانه پشتیبانی نمی‌شود", "Media Type Not Supported", 451),
  securityError("خطای امنیتی", "Security Error", 452),
  internalServerError("خطای داخلی سرور", "Internal Server Error", 500),
  thirdPartyError("خطای شخص ثالث", "Third Party Error", 600),
  wrongVerificationCode("کد تایید اشتباه", "Wrong Verification Code", 601),
  maximumLimitReached("حداکثر تعداد رسیده", "Maximum Limit Reached", 602),
  userNotFound("کاربر یافت نشد", "User Not Found", 603),
  expiredToken("توکن منقضی شده", "Expired Token", 604),
  shahkarException("استثنای شهکار", "Shahkar Exception", 605),
  shahkarError("خطای شهکار", "Shahkar Error", 606),
  expiredRefreshToken("نشست منقضی شده", "Expired Refresh Token", 607),
  balanceIsLow("موجودی کم است", "Balance Is Low", 701),
  inquiryNotCached("استعلام قبلی موجود نیست", "Inquiry Not Cached", 702);

  const Usc(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagOrderBy with UNumericIdentifiable {
  createdAt("تاریخ ایجاد", "Created At", 101),
  cardNumber("شماره کارت", "Card Number", 102),
  zipCode("کد پستی", "Zip Code", 103),
  order("ترتیب", "Order", 104),
  title("عنوان", "Title", 105),
  capacity("ظرفیت", "Capacity", 106),
  city("شهر", "City", 107),
  isAvailable("در دسترس", "Is Available", 108),
  startDate("تاریخ شروع", "Start Date", 109),
  endDate("تاریخ پایان", "End Date", 110),
  dueDate("تاریخ سررسید", "Due Date", 111),
  mcc("کد بازرگانی", "Mcc", 112),
  code("کد", "Code", 113),
  amount("مبلغ", "Amount", 114),
  userName("نام کاربری", "User Name", 115),
  brand("برند", "Brand", 116),
  balance("موجودی", "Balance", 117),
  durationMs("مدت", "Duration", 118),
  createdAtDescending("تاریخ ایجاد (نزولی)", "Created At Descending", 201),
  cardNumberDescending("شماره کارت (نزولی)", "Card Number Descending", 202),
  zipCodeDescending("کد پستی (نزولی)", "Zip Code Descending", 203),
  orderDescending("ترتیب (نزولی)", "Order Descending", 204),
  titleDescending("عنوان (نزولی)", "Title Descending", 205),
  capacityDescending("ظرفیت (نزولی)", "Capacity Descending", 206),
  cityDescending("شهر (نزولی)", "City Descending", 207),
  isAvailableDescending("در دسترس (نزولی)", "Is Available Descending", 208),
  startDateDescending("تاریخ شروع (نزولی)", "Start Date Descending", 209),
  endDateDescending("تاریخ پایان (نزولی)", "End Date Descending", 210),
  dueDateDescending("تاریخ سررسید (نزولی)", "Due Date Descending", 211),
  mccDescending("کد بازرگانی (نزولی)", "Mcc Descending", 212),
  codeDescending("کد (نزولی)", "Code Descending", 213),
  amountDescending("مبلغ (نزولی)", "Amount Descending", 214),
  userNameDescending("نام کاربری (نزولی)", "User Name Descending", 215),
  brandDescending("برند (نزولی)", "Brand Descending", 216),
  balanceDescending("موجودی (نزولی)", "Balance Descending", 217),
  durationMsDescending("مدت (نزولی)", "Duration Descending", 218),
  area("متراژ", "Area", 119),
  amountPerArea("قیمت هر متر", "Amount per area", 120),
  distance("فاصله", "Distance", 121),
  yield("بازده", "Yield", 122),
  areaDescending("متراژ نزولی", "Area descending", 219),
  amountPerAreaDescending("قیمت هر متر نزولی", "Amount per area descending", 220),
  year("سال", "Year", 123),
  mileage("کارکرد", "Mileage", 124),
  yearDescending("سال نزولی", "Year descending", 223),
  mileageDescending("کارکرد نزولی", "Mileage descending", 224);

  const TagOrderBy(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagSmsPanel with UNumericIdentifiable {
  nikSms("نیک اس ام اس", "Nik Sms", 101),
  ghasedak("قاصدک", "Ghasedak", 102),
  kavenegar("کاوه نگار", "Kavenegar", 103);

  const TagSmsPanel(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagUser with UNumericIdentifiable {
  male("مرد", "Male", 101),
  female("زن", "Female", 102),
  unspecified("نامشخص", "Unspecified", 103),
  superAdmin("سوپر ادمین", "Super Admin", 201),
  guest("مهمان", "Guest", 202),
  systemAdmin("سیستم ادمین", "System Admin", 203),
  systemUser("کاربر سیستمی", "System User", 204),
  sunUser("کاربر سان", "Sun User", 205),
  subAdmin("زیرمجموعه ادمین", "Sub Admin", 206),
  organization("حساب مجموعه", "Organization Account", 207),
  deleted("حذف شده", "Deleted", 208),
  charity("نیکوکاری", "Charity", 209),
  awaitingVerification("در انتظار تایید", "Awaiting Verification", 301),
  verified("تایید شده", "Verified", 302),
  nationalCardFrontVerified("کارت ملی جلو تایید شده", "National Card Front Verified", 401),
  nationalCardBackVerified("کارت ملی پشت تایید شده", "National Card Back Verified", 402),
  birthCertificateFirstVerified("شناسنامه صفحه اول تایید شده", "Birth Certificate First Verified", 403),
  birthCertificateSecondVerified("شناسنامه صفحه دوم تایید شده", "Birth Certificate Second Verified", 404),
  birthCertificateThirdVerified("شناسنامه صفحه سوم تایید شده", "Birth Certificate Third Verified", 405),
  birthCertificateForthVerified("شناسنامه صفحه چهارم تایید شده", "Birth Certificate Forth Verified", 406),
  birthCertificateFifthVerified("شناسنامه صفحه پنجم تایید شده", "Birth Certificate Fifth Verified", 407),
  visualAuthenticationVerified("احراز هویت تصویری تایید شده", "Visual Authentication Verified", 408),
  eSignatureVerified("امضای الکترونیکی تایید شده", "E-Signature Verified", 409),
  nationalCardFrontAwaitingVerification("کارت ملی جلو در انتظار تایید", "National Card Front Awaiting Verification", 501),
  nationalCardBackAwaitingVerification("کارت ملی پشت در انتظار تایید", "National Card Back Awaiting Verification", 502),
  birthCertificateFirstAwaitingVerification("شناسنامه صفحه اول در انتظار تایید", "Birth Certificate First Awaiting Verification", 503),
  birthCertificateSecondAwaitingVerification("شناسنامه صفحه دوم در انتظار تایید", "Birth Certificate Second Awaiting Verification", 504),
  birthCertificateThirdAwaitingVerification("شناسنامه صفحه سوم در انتظار تایید", "Birth Certificate Third Awaiting Verification", 505),
  birthCertificateForthAwaitingVerification("شناسنامه صفحه چهارم در انتظار تایید", "Birth Certificate Forth Awaiting Verification", 506),
  birthCertificateFifthAwaitingVerification("شناسنامه صفحه پنجم در انتظار تایید", "Birth Certificate Fifth Awaiting Verification", 507),
  visualAuthenticationAwaitingVerification("احراز هویت تصویری در انتظار تایید", "Visual Authentication Awaiting Verification", 508),
  eSignatureAwaitingVerification("امضای الکترونیکی در انتظار تایید", "E-Signature Awaiting Verification", 509),

  // ---- subAdmin permissions (6xx). super/system admins have all of them; only a superAdmin or systemAdmin can give them ----
  permissionManageHotels("مدیریت هتل‌ها", "Manage Hotels", 601),
  permissionDeleteHotels("حذف هتل‌ها", "Delete Hotels", 602),
  permissionManageDorms("مدیریت خوابگاه‌ها", "Manage Dorms", 603),
  permissionDeleteDorms("حذف خوابگاه‌ها", "Delete Dorms", 604),
  permissionManageContracts("مدیریت قراردادها", "Manage Contracts", 605),
  permissionDeleteContracts("حذف قراردادها", "Delete Contracts", 606),
  permissionManageInvoices("مدیریت فاکتورها", "Manage Invoices", 607),
  permissionDeleteInvoices("حذف فاکتورها", "Delete Invoices", 608),
  permissionPayInvoices("ثبت پرداخت فاکتور", "Pay Invoices", 609),
  permissionManageUsers("مدیریت کاربران", "Manage Users", 610),
  permissionDeleteUsers("حذف کاربران", "Delete Users", 611),
  permissionManageReservations("مدیریت رزروها", "Manage Reservations", 612),
  permissionDeleteReservations("حذف رزروها", "Delete Reservations", 613),
  permissionManageMerchants("مدیریت پذیرنده‌ها", "Manage Merchants", 614),
  permissionDeleteMerchants("حذف پذیرنده‌ها", "Delete Merchants", 615),
  permissionManageTerminals("مدیریت پایانه‌ها", "Manage Terminals", 616),
  permissionDeleteTerminals("حذف پایانه‌ها", "Delete Terminals", 617),
  permissionManageMoadis("مدیریت مودیان", "Manage Taxpayers", 618),
  permissionDeleteMoadis("حذف مودیان", "Delete Taxpayers", 619),
  permissionManageWallets("مدیریت کیف پول‌ها", "Manage Wallets", 620),
  permissionManageContents("مدیریت محتوا", "Manage Contents", 621),
  permissionViewDashboard("مشاهده داشبورد", "View Dashboard", 622),
  permissionManageStaff("مدیریت کارکنان، شیفت و کارها", "Manage Staff", 626),
  permissionManageOrganizations("مدیریت مجموعه‌ها و اشتراک‌ها", "Manage Organizations", 627),
  permissionApprovePlaces("تأیید مکان‌ها", "Approve Places", 628),
  permissionManageSettlements("تسویه با مجموعه‌ها", "Manage Settlements", 629),
  permissionManageStores("مدیریت فروشگاه‌ها", "Manage Stores", 630),
  permissionDeleteStores("حذف فروشگاه‌ها", "Delete Stores", 631),
  permissionManageCategories("مدیریت دسته‌بندی‌ها", "Manage Categories", 632),
  permissionManageProducts("مدیریت کالاها", "Manage Products", 633),
  permissionQuickSale("فروش سریع", "Quick Sale", 634),
  permissionManageInventory("مدیریت انبار", "Manage Inventory", 635),
  pendingDeletion("در انتظار حذف", "Pending deletion", 210),
  emailVerified("ایمیل تأییدشده", "Email verified", 303),
  verificationRejected("احراز هویت ردشده", "Verification rejected", 304),
  permissionManageRegions("مدیریت مناطق", "Permission manage regions", 636),
  permissionReviewListings("بازبینی آگهی‌ها", "Permission review listings", 637),
  permissionManageListings("مدیریت آگهی‌ها", "Permission manage listings", 638),
  permissionAnswerSupport("پاسخ به پشتیبانی", "Permission answer support", 639),
  permissionReviewIdentities("بازبینی هویت‌ها", "Permission review identities", 640),
  permissionAnswerQuotes("پاسخ به استعلام‌ها", "Permission answer quotes", 641),
  permissionManageHiring("مدیریت استخدام", "Permission manage hiring", 642),
  intentBuy("خرید", "Intent buy", 701),
  intentRent("اجاره", "Intent rent", 702),
  intentSell("فروش", "Intent sell", 703),
  intentInvest("سرمایه‌گذاری", "Intent invest", 704),
  intentAgent("مشاور املاک", "Intent agent", 705),
  intentBuilder("سازنده", "Intent builder", 706),
  intentSupplier("تأمین‌کننده", "Intent supplier", 707),
  intentServices("خدمات", "Intent services", 708),
  phoneToEveryone("نمایش شماره به همه", "Phone to everyone", 801),
  phoneAfterMessage("نمایش شماره پس از پیام", "Phone after message", 802),
  phoneHidden("شماره پنهان", "Phone hidden", 803),
  hideReadReceipts("پنهان کردن خوانده‌شدن", "Hide read receipts", 901),
  hideLastSeen("پنهان کردن آخرین بازدید", "Hide last seen", 902),
  backgroundLocation("موقعیت در پس‌زمینه", "Background location", 903),
  noAutoTranslate("بدون ترجمهٔ خودکار", "No auto translate", 904),
  messagesPushOff("اعلان پیام‌ها خاموش", "Messages push off", 1001),
  messagesEmailOn("ایمیل پیام‌ها روشن", "Messages email on", 1002),
  visitsPushOff("اعلان بازدیدها خاموش", "Visits push off", 1003),
  visitsEmailOff("ایمیل بازدیدها خاموش", "Visits email off", 1004),
  searchAlertsPushOff("اعلان هشدار جست‌وجو خاموش", "Search alerts push off", 1005),
  searchAlertsEmailOff("ایمیل هشدار جست‌وجو خاموش", "Search alerts email off", 1006),
  priceChangesPushOff("اعلان تغییر قیمت خاموش", "Price changes push off", 1007),
  priceChangesEmailOn("ایمیل تغییر قیمت روشن", "Price changes email on", 1008),
  myListingsPushOff("اعلان آگهی‌های من خاموش", "My listings push off", 1009),
  myListingsEmailOff("ایمیل آگهی‌های من خاموش", "My listings email off", 1010),
  newsPushOn("اعلان اخبار روشن", "News push on", 1011),
  newsEmailOn("ایمیل اخبار روشن", "News email on", 1012),
  permissionDecideDisputes("تصمیم دربارهٔ اعتراض‌ها", "Permission decide disputes", 643),
  licenceAwaitingVerification("گواهی‌نامه در انتظار تأیید", "Licence awaiting verification", 1101),
  licenceVerified("گواهی‌نامه تأییدشده", "Licence verified", 1102),
  licenceRejected("گواهی‌نامه ردشده", "Licence rejected", 1103);

  const TagUser(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;

  bool isMale() => this == TagUser.male;

  /// All permission tags a superAdmin can give to a subAdmin (each admin brand shows its own part of it).
  static const List<TagUser> permissions = <TagUser>[
    permissionManageHotels,
    permissionDeleteHotels,
    permissionManageDorms,
    permissionDeleteDorms,
    permissionManageContracts,
    permissionDeleteContracts,
    permissionManageInvoices,
    permissionDeleteInvoices,
    permissionPayInvoices,
    permissionManageUsers,
    permissionDeleteUsers,
    permissionManageReservations,
    permissionDeleteReservations,
    permissionManageMerchants,
    permissionDeleteMerchants,
    permissionManageTerminals,
    permissionDeleteTerminals,
    permissionManageMoadis,
    permissionDeleteMoadis,
    permissionManageWallets,
    permissionManageContents,
    permissionViewDashboard,
    permissionManageStaff,
    permissionManageOrganizations,
    permissionApprovePlaces,
    permissionManageSettlements,
    permissionManageStores,
    permissionDeleteStores,
    permissionManageCategories,
    permissionManageProducts,
    permissionQuickSale,
    permissionManageInventory,
  ];

  static const List<TagUser> organizationPermissions = <TagUser>[
    permissionManageStaff,
    permissionManageUsers,
    permissionViewDashboard,
  ];

  static const List<TagUser> hotelPermissions = <TagUser>[
    permissionManageHotels,
    permissionManageReservations,
    permissionDeleteReservations,
    permissionManageInvoices,
    permissionPayInvoices,
  ];

  static const List<TagUser> dormPermissions = <TagUser>[
    permissionManageDorms,
    permissionManageContracts,
    permissionDeleteContracts,
    permissionManageInvoices,
    permissionDeleteInvoices,
    permissionPayInvoices,
  ];
}

enum TagListing with UNumericIdentifiable {
  property("ملک", "Property", 101),
  draft("پیش‌نویس", "Draft", 201),
  inReview("در حال بررسی", "In review", 202),
  changesRequired("نیازمند اصلاح", "Changes required", 203),
  published("منتشرشده", "Published", 204),
  suspended("تعلیق‌شده", "Suspended", 205),
  job("استخدام", "Job", 102),
  service("خدمات", "Service", 103),
  venue("مکان", "Venue", 104),
  vehicle("خودرو", "Vehicle", 105),
  paused("متوقف", "Paused", 206),
  closed("بسته", "Closed", 207),
  expired("منقضی", "Expired", 208),
  negotiable("قابل مذاکره", "Negotiable", 301),
  exactLocation("موقعیت دقیق", "Exact location", 302),
  ownershipVerified("مالکیت تأییدشده", "Ownership verified", 303),
  installments("اقساطی", "Installments", 304),
  petsAllowed("حیوان خانگی مجاز", "Pets allowed", 305),
  translationOff("بدون ترجمه", "Translation off", 306),
  bankGuarantee("ضمانت بانکی", "Bank guarantee", 307),
  residencyEligible("واجد شرایط اقامت", "Residency eligible", 308),
  instantBook("رزرو فوری", "Instant book", 309),
  freeCancellation("لغو رایگان", "Free cancellation", 310),
  smokingAllowed("سیگار مجاز", "Smoking allowed", 311),
  childrenAllowed("کودک مجاز", "Children allowed", 312),
  priceIncludesTax("قیمت با مالیات", "Price includes tax", 313),
  byOwner("مالک", "By owner", 401),
  byAgent("مشاور", "By agent", 402),
  byDeveloper("سازنده", "By developer", 403),
  coveredFree("رایگان", "Covered free", 501),
  coveredBySubscription("با اشتراک", "Covered by subscription", 502),
  coveredByFee("با هزینهٔ ثبت", "Covered by fee", 503),
  reserved("رزروشده", "Reserved", 315),
  planPartner("همکار پلن", "Plan partner", 316),
  automotive("بازار خودرو", "Automotive", 601);

  const TagListing(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagProperty with UNumericIdentifiable {
  apartment("آپارتمان", "Apartment", 101),
  villa("ویلا", "Villa", 102),
  office("دفتر", "Office", 103),
  land("زمین", "Land", 104),
  house("خانه", "House", 105),
  penthouse("پنت‌هاوس", "Penthouse", 106),
  shop("مغازه", "Shop", 107),
  warehouse("انبار", "Warehouse", 108),
  hotel("هتل", "Hotel", 109),
  boutiqueHotel("هتل بوتیک", "Boutique hotel", 110),
  resort("ریزورت", "Resort", 111),
  guesthouse("مهمان‌خانه", "Guesthouse", 112),
  traditional("اقامتگاه سنتی", "Traditional", 113),
  hostel("هاستل", "Hostel", 114),
  dorm("خوابگاه", "Dorm", 115),
  deedIssued("سند صادرشده", "Deed issued", 201),
  deedPending("سند در انتظار", "Deed pending", 202),
  projectDeed("سند پروژه", "Project deed", 203),
  womenOnly("فقط بانوان", "Women only", 301),
  menOnly("فقط آقایان", "Men only", 302),
  students("دانشجویی", "Students", 303),
  staff("کارکنان", "Staff", 304);

  const TagProperty(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum ListingTransaction with UNumericIdentifiable {
  sale("فروش", "Sale", 101),
  rent("اجاره", "Rent", 102),
  shortStay("اقامت کوتاه", "Short stay", 103),
  presale("پیش‌فروش", "Presale", 104),
  job("استخدام", "Job", 105),
  services("خدمات", "Services", 106),
  booking("رزرو", "Booking", 107),
  rental("کرایه", "Rental", 108);

  const ListingTransaction(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum CurrencyCode {
  iranianRial(364, "IRR"),
  usDollar(840, "USD"),
  euro(978, "EUR"),
  britishPound(826, "GBP"),
  uaeDirham(784, "AED"),
  turkishLira(949, "TRY"),
  armenianDram(51, "AMD"),
  azerbaijaniManat(944, "AZN");

  const CurrencyCode(this.number, this.isoCode);

  final int number;
  final String isoCode;

  static CurrencyCode fromNumber(Object? number) {
    if (number is int) {
      for (final CurrencyCode currency in values) {
        if (currency.number == number) return currency;
      }
    }
    throw FormatException("Unknown currency code.", number);
  }
}

enum TagMedia with UNumericIdentifiable {
  image("تصویر", "Image", 101),
  profile("پروفایل", "Profile", 102),
  video("ویدیو", "Video", 103),
  model3D("مدل سه‌بعدی", "3D model", 104),

  /// The main photo of a hotel / dorm / room (shown first).
  cover("عکس اصلی", "Cover", 201),

  /// The logo of a store.
  logo("لوگو", "Logo", 202),

  /// Gallery categories of hotel and dorm photos.
  exterior("نما و محوطه", "Exterior", 301),
  interior("فضای داخلی", "Interior", 302),
  room("اتاق‌ها", "Rooms", 303),
  bathroom("سرویس بهداشتی", "Bathroom", 304),
  dining("غذاخوری", "Dining", 305),
  facility("امکانات", "Facilities", 306),
  surroundings("اطراف", "Surroundings", 307),

  public("عمومی", "Public", 401),
  panorama("تصویر ۳۶۰", "Panorama", 105),
  floorPlan("نقشهٔ طبقه", "Floor plan", 106),
  document("مدرک", "Document", 107),
  private("خصوصی", "Private", 402),
  ownershipDeed("سند مالکیت", "Ownership deed", 501),
  saleContract("قرارداد فروش", "Sale contract", 502),
  powerOfAttorney("وکالت‌نامه", "Power of attorney", 503),
  identityDocument("مدرک هویت", "Identity document", 504),
  selfie("سلفی", "Selfie", 505),
  audio("صدا", "Audio", 108),
  defect("ایراد", "Defect", 308),
  vehicleRegistration("کارت خودرو", "Vehicle registration", 506),
  insurancePolicy("بیمه‌نامه", "Insurance policy", 507),
  roadworthyCertificate("برگ معاینهٔ فنی", "Roadworthy certificate", 508),
  purchaseContract("قرارداد خرید", "Purchase contract", 509),
  drivingLicenceFront("روی گواهی‌نامه", "Driving licence front", 510),
  drivingLicenceBack("پشت گواهی‌نامه", "Driving licence back", 511);

  const TagMedia(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

/// What a [UWebLink] points to; the server checks known kinds against their website.
enum TagGender with UNumericIdentifiable {
  male("مرد", "Male", 101),
  female("زن", "Female", 102);

  const TagGender(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagLink with UNumericIdentifiable {
  youTube("یوتیوب", "YouTube", 101),
  instagram("اینستاگرام", "Instagram", 102),
  telegram("تلگرام", "Telegram", 103),
  other("دیگر", "Other", 199);

  const TagLink(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagProduct with UNumericIdentifiable {
  product("محصول", "Product", 101),
  content("محتوا", "Content", 102),
  blog("وبلاگ", "Blog", 103),
  case_("کیس", "Case", 104),
  dorm("خوابگاه", "Dorm", 105),
  room("اتاق", "Room", 106),
  bed("تخت", "Bed", 107),
  new_("جدید", "New", 201),
  kindOfNew("نو", "Kind of New", 202),
  used("دست دوم", "Used", 203),
  released("منتشر شده", "Released", 301),
  expired("منقضی شده", "Expired", 302),
  inQueue("در حال بررسی", "In Queue", 303),
  deleted("حذف شده", "Deleted", 304),
  notAccepted("تایید نشده", "Not Accepted", 305),
  awaitingPayment("در انتظار پرداخت", "Awaiting Payment", 306),
  room1("اتاق ۱ تخته", "1 Bed Room", 401),
  room2("اتاق ۲ تخته", "2 Bed Room", 402),
  room3("اتاق ۳ تخته", "3 Bed Room", 403),
  room4("اتاق ۴ تخته", "4 Bed Room", 404),
  room5("اتاق ۵ تخته", "5 Bed Room", 405),
  room6("اتاق ۶ تخته", "6 Bed Room", 406),
  room7("اتاق ۷ تخته", "7 Bed Room", 407),
  room8("اتاق ۸ تخته", "8 Bed Room", 408),
  room9("اتاق ۹ تخته", "9 Bed Room", 409),
  room10("اتاق ۱۰ تخته", "10 Bed Room", 410),
  hidden("پنهان", "Hidden", 501),
  blocked("مسدود", "Blocked", 502),
  piece("عدد", "Piece", 601),
  kilogram("کیلوگرم", "Kilogram", 602),
  gram("گرم", "Gram", 603),
  liter("لیتر", "Liter", 604),
  milliliter("میلی‌لیتر", "Milliliter", 605),
  meter("متر", "Meter", 606),
  centimeter("سانتی‌متر", "Centimeter", 607),
  squareMeter("متر مربع", "Square meter", 608),
  pack("بسته", "Pack", 609),
  box("جعبه", "Box", 610),
  carton("کارتن", "Carton", 611),
  dozen("دوجین", "Dozen", 612),
  pair("جفت", "Pair", 613),
  set("دست", "Set", 614),
  bottle("بطری", "Bottle", 615),
  cup("فنجان", "Cup", 616),
  serving("پرس", "Serving", 617),
  ton("تن", "Ton", 618),
  cubicMeter("متر مکعب", "Cubic meter", 619),
  bag("کیسه", "Bag", 620),
  bar("شاخه", "Bar", 621),
  roll("رول", "Roll", 622);

  const TagProduct(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagComment with UNumericIdentifiable {
  released("منتشر شده", "Released", 101),
  inQueue("در حال بررسی", "In Queue", 102),
  rejected("رد شده", "Rejected", 103),
  private("خصوصی", "Private", 201),
  couple("زوج", "Couple", 301),
  family("خانواده", "Family", 302),
  friends("دوستان", "Friends", 303),
  solo("تنها", "Solo", 304),
  business("کاری", "Business", 305);

  const TagComment(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagReaction with UNumericIdentifiable {
  like("پسندیدن", "Like", 101),
  dislike("نپسندیدن", "Dislike", 102);

  const TagReaction(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagFollow with UNumericIdentifiable {
  product("محصول", "Product", 102),
  store("فروشگاه", "Store", 105),

  /// The follower wants notifications from what they follow.
  notify("اعلان", "Notify", 201),
  search("جست‌وجو", "Search", 106),
  listing("آگهی", "Listing", 107),
  materialPrices("قیمت مصالح", "Material prices", 108),
  alertInstant("هشدار فوری", "Alert instant", 301),
  alertDaily("هشدار روزانه", "Alert daily", 302),
  alertWeekly("هشدار هفتگی", "Alert weekly", 303);

  const TagFollow(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagContent with UNumericIdentifiable {
  aboutUs("درباره ما", "About Us", 101),
  terms("قوانین و مقررات", "Terms", 102),
  contactUs("تماس با ما", "Contact Us", 103),
  qa("سوالات متداول", "Q&A", 104),
  blog("بلاگ", "Blog", 105),
  dorms("خوابگاه‌ها", "Dorms", 106),
  hotels("هتل‌ها", "Hotels", 107),
  aboutStats("آمار درباره ما", "About Stats", 108),

  homeSlider1("اسلایدر اصلی ۱", "Home Slider 1", 201),
  homeSlider2("اسلایدر اصلی ۲", "Home Slider 2", 202),
  homeBanner1("بنر اصلی ۱", "Home Banner 1", 203),
  homeBanner2("بنر اصلی ۲", "Home Banner 2", 204),
  homeBanner3("بنر اصلی ۳", "Home Banner 3", 205),
  homeHero("هیرو صفحه اصلی", "Home Hero", 206),
  homeStats("آمار صفحه اصلی", "Home Stats", 207),
  homeMarquee("نوار متحرک صفحه اصلی", "Home Marquee", 208),
  homeReasons("چرا ما (صفحه اصلی)", "Home Reasons", 209),
  homeApp("بنر اپلیکیشن (صفحه اصلی)", "Home App", 210),

  menu1("منو ۱", "Menu 1", 401),
  menu2("منو ۲", "Menu 2", 402),
  footer1("فوتر ۱", "Footer 1", 403),
  footer2("فوتر ۲", "Footer 2", 404),

  services1("خدمات ۱", "Services 1", 501),
  services2("خدمات ۲", "Services 2", 502),
  privacyPolicy("حریم خصوصی", "Privacy policy", 109),
  listingRules("قوانین آگهی", "Listing rules", 110),
  residency("اقامت", "Residency", 111),
  drivingGuide("راهنمای رانندگی", "Driving guide", 112),
  drivingPhrases("جمله‌های کاربردی رانندگی", "Driving phrases", 113),
  drivingChecklist("فهرست کارهای رانندگی", "Driving checklist", 114),
  drivingQuiz("آزمون رانندگی", "Driving quiz", 115),
  drivingRules("قوانین رانندگی", "Driving rules", 116);

  const TagContent(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagTxn with UNumericIdentifiable {
  creditCard("کارت اعتباری", "Credit Card", 101),
  cash("نقدی", "Cash", 102),
  pending("در انتظار", "Pending", 201),
  paid("پرداخت شده", "Paid", 202),
  failed("ناموفق", "Failed", 203),
  refunded("بازگشت داده شده", "Refunded", 204),
  chargeWallet("شارژ کیف پول", "Charge Wallet", 301),
  merchantCreationFee("هزینه ایجاد پذیرنده", "Merchant Creation Fee", 302),
  dormInvoice("پرداخت قبض خوابگاه", "Dorm Invoice", 303),
  hotelInvoice("پرداخت فاکتور هتل", "Hotel Invoice", 304),
  billPayment("پرداخت قبض", "Bill Payment", 305),
  topUp("شارژ مستقیم", "Top Up", 306),
  multiplexedSale("پرداخت تسهیمی", "Multiplexed Sale", 307),
  subscription("خرید اشتراک", "Subscription", 308),
  listingFee("هزینهٔ ثبت آگهی", "Listing fee", 309);

  const TagTxn(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParking with UNumericIdentifiable {
  disabled("غیرفعال", "Disabled", 101),
  active("فعال", "Active", 102),
  test("تست", "Test", 999);

  const TagParking(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagVehicle with UNumericIdentifiable {
  motorcycle("موتورسیکلت", "Motorcycle", 101),
  car("سواری", "Car", 102),
  van("ون", "Van", 103),
  truck("کامیونت", "Truck", 104),
  bus("اتوبوس", "Bus", 105),
  pickup("وانت", "Pickup", 106),
  electric("برقی", "Electric", 107),
  bicycle("دوچرخه", "Bicycle", 108),
  electricBicycle("دوچرخهٔ برقی", "Electric bicycle", 109),
  scooter("اسکوتر", "Scooter", 110),
  kickScooter("اسکوتر پایی", "Kick scooter", 111),
  camper("کمپر", "Camper", 112),
  trailer("تریلر", "Trailer", 113),
  hatchback("هاچبک", "Hatchback", 201),
  sedan("سدان", "Sedan", 202),
  suv("شاسی‌بلند", "SUV", 203),
  coupe("کوپه", "Coupe", 204),
  convertible("کروک", "Convertible", 205),
  estate("استیشن", "Estate", 206),
  minivan("مینی‌ون", "Minivan", 207),
  petrol("بنزین", "Petrol", 301),
  diesel("دیزل", "Diesel", 302),
  hybrid("هیبرید", "Hybrid", 303),
  plugInHybrid("هیبرید شارژی", "Plug in hybrid", 304),
  fullyElectric("تمام‌برقی", "Fully electric", 305),
  lpg("گاز مایع", "LPG", 306),
  cng("گاز طبیعی", "CNG", 307),
  automatic("اتوماتیک", "Automatic", 401),
  manual("دستی", "Manual", 402),
  frontWheelDrive("دیفرانسیل جلو", "Front wheel drive", 501),
  rearWheelDrive("دیفرانسیل عقب", "Rear wheel drive", 502),
  allWheelDrive("چهارچرخ محرک", "All wheel drive", 503),
  acceptsSwap("معاوضه می‌پذیرد", "Accepts swap", 601),
  accidentFree("بدون تصادف", "Accident free", 602),
  oneOwner("یک مالک", "One owner", 603),
  warranty("ضمانت", "Warranty", 604),
  deliversToBuyer("تحویل در محل خریدار", "Delivers to buyer", 605),
  unlimitedMileage("کیلومتر نامحدود", "Unlimited mileage", 606),
  newDrivers("رانندهٔ تازه‌کار", "New drivers", 607),
  dealerServiced("سرویس نمایندگی", "Dealer serviced", 608);

  const TagVehicle(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingReport with UNumericIdentifiable {
  open("باز", "Open", 101),
  closed("بسته", "Closed", 102),
  offline("آفلاین", "Offline", 103),

  /// How it was paid; at most one, the [TagParkingPayment] number plus 100.
  paidByCard("کارت بانکی", "Bank card", 201),
  paidByIpg("درگاه پرداخت", "Payment gateway", 202),
  paidInCash("نقدی", "Cash", 203),
  paidBySubscription("اشتراک", "Subscription", 204),
  free("رایگان", "Free", 205),

  test("تست", "Test", 999);

  const TagParkingReport(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingTariff with UNumericIdentifiable {
  hourly("ساعتی", "Hourly", 101),
  subscription("اشتراک", "Subscription", 102);

  const TagParkingTariff(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingSubscription with UNumericIdentifiable {
  weekly("هفتگی", "Weekly", 101),
  monthly("ماهانه", "Monthly", 102),
  quarterly("فصلی", "Quarterly", 103),
  cancelled("لغو شده", "Cancelled", 104);

  const TagParkingSubscription(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingPlateFlag with UNumericIdentifiable {
  debt("بدهی", "Debt", 101),
  banned("ممنوع", "Banned", 102),
  warning("هشدار", "Warning", 103),
  reservation("رزرو", "Reservation", 104);

  const TagParkingPlateFlag(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingStaff with UNumericIdentifiable {
  registerEntryExit("ثبت ورود و خروج", "Register entry and exit", 101),
  applyManualDiscount("اعمال تخفیف دستی", "Apply manual discount", 102),
  manageSubscriptions("ثبت و تمدید اشتراک", "Manage subscriptions", 103),
  changeTariff("تغییر تعرفه", "Change tariff", 104),
  viewFinancialReports("مشاهده گزارش‌های مالی", "View financial reports", 105),
  disabled("غیرفعال", "Disabled", 106);

  const TagParkingStaff(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingShift with UNumericIdentifiable {
  open("باز", "Open", 101),
  closed("بسته", "Closed", 102);

  const TagParkingShift(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagParkingPayment with UNumericIdentifiable {
  card("کارت بانکی", "Bank card", 101),
  ipg("درگاه پرداخت", "Payment gateway", 102),
  cash("نقدی", "Cash", 103),
  subscription("اشتراک", "Subscription", 104),
  free("رایگان", "Free", 105);

  const TagParkingPayment(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagWallet with UNumericIdentifiable {
  primary("اصلی", "Primary", 101),

  /// The balance may go below zero.
  allowMinusBalance("مجاز به موجودی منفی", "Allows negative balance", 201);

  const TagWallet(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

// Polished fa/en titles so each tag reads as a clean transaction title in the wallet list/receipt (shown via localizedTitle).
enum TagWalletTxn with UNumericIdentifiable {
  charge("شارژ کیف پول", "Wallet Top-up", 101),
  transfer("انتقال وجه", "Money Transfer", 102),
  ledgerCorrection("اصلاح دفتر کل", "Ledger Correction", 103),
  mobileAndNationalCodeVerification("اعتبارسنجی موبایل و کد ملی", "Mobile & National ID Match", 201),
  zipCodeToAddressDetail("استعلام کد پستی", "Postal Code to Address", 202),
  vehicleViolationsDetail("استعلام خلافی خودرو", "Vehicle Violations", 203),
  drivingLicenceStatus("استعلام وضعیت گواهینامه", "Driving Licence Status", 204),
  licencePlateDetail("استعلام سوابق پلاک", "Licence Plate History", 205),
  drivingLicenceNegativePoint("استعلام نمره منفی گواهینامه", "Licence Negative Points", 206),
  iBanToBankAccountDetail("استعلام شبا به حساب بانکی", "IBAN to Bank Account", 207),
  freewayTolls("استعلام عوارض آزادراه", "Freeway Tolls", 208),
  merchantCreationFee("هزینه ایجاد پذیرنده", "Merchant Creation Fee", 209),
  dormBedInvoice("پرداخت فاکتور خوابگاه", "Dorm Invoice", 210),
  hotelReservation("پرداخت رزرو هتل", "Hotel Reservation", 211),
  hotelReservationRefund("استرداد رزرو هتل", "Hotel Reservation Refund", 212),
  goldPurchase("خرید طلا", "Gold Purchase", 213),
  goldSale("فروش طلا", "Gold Sale", 214),
  goldPurchaseRefund("استرداد خرید طلا", "Gold Purchase Refund", 215),
  platformCommission("کمیسیون پلتفرم", "Platform commission", 222),
  dormDepositRefund("برگشت ودیعه‌ی خوابگاه", "Dorm deposit refund", 223),
  organizationSettlement("تسویه‌ی مجموعه", "Organization settlement", 224),
  organizationSettlementRefund("برگشت تسویه‌ی مجموعه", "Organization settlement refund", 225),
  subscription("خرید اشتراک", "Subscription", 226),
  charity("نیکوکاری", "Charity", 227),
  charitySettlement("تسویه نیکوکاری", "Charity settlement", 228),
  chargeSimPin("خرید شارژ پین سیم‌کارت", "SIM Charge (PIN)", 301),
  chargeSimTopup("شارژ مستقیم سیم‌کارت", "SIM Top-up", 302),
  internetSim("خرید بسته اینترنت", "Internet Package", 303),
  chargeInternetRefund("استرداد خرید شارژ / بسته اینترنت", "Charge / Internet Refund", 304),
  listingFee("هزینهٔ ثبت آگهی", "Listing fee", 229),
  listingFeeRefund("برگشت هزینهٔ ثبت آگهی", "Listing fee refund", 230),
  promotion("تبلیغ", "Promotion", 231),
  promotionRefund("برگشت هزینهٔ تبلیغ", "Promotion refund", 232),
  dealPayment("پرداخت معامله", "Deal payment", 233),
  dealRelease("آزادسازی وجه معامله", "Deal release", 234),
  dealRefund("برگشت وجه معامله", "Deal refund", 235),
  dealCredit("اعتبار معامله", "Deal credit", 236),
  chargeInternetPending("شارژ اینترنت در انتظار", "Charge internet pending", 305),
  chargeInternetDone("شارژ اینترنت انجام‌شده", "Charge internet done", 306),
  chargeInternetRefunded("شارژ اینترنت برگشت‌خورده", "Charge internet refunded", 307),
  chargeInternetUnknown("شارژ اینترنت نامشخص", "Charge internet unknown", 308),
  referralReward("پاداش دعوت", "Referral reward", 237);

  const TagWalletTxn(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagTerminal with UNumericIdentifiable {
  notAssigned("تخصیص داده نشده", "Not Assigned", 101),
  pendingApproval("در انتظار تایید", "Pending Approval", 102),
  approved("تایید شده", "Approved", 103),
  rejected("رد شده", "Rejected", 104);

  const TagTerminal(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagTerminalBrand with UNumericIdentifiable {
  atm("خودپرداز", "ATM", 101),
  wallCashless("خودپرداز غیر نقد", "Wall Cashless", 102),
  deskCashless("خودپرداز رومیزی", "Desk Cashless", 103),
  simCard("سیمکارت", "SIM CARD", 201),
  wifi("وای‌فای", "WIFI", 202);

  const TagTerminalBrand(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagTerminalBroker with UNumericIdentifiable {
  test("تست", "Test", 999);

  const TagTerminalBroker(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagBankAccount with UNumericIdentifiable {
  verified("تایید شده", "Verified", 101);

  const TagBankAccount(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagIpg with UNumericIdentifiable {
  pn("پی ان", "Pn", 101);

  const TagIpg(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagInquiryHistory with UNumericIdentifiable {
  validateNationalCodeAndPhoneNumber("اعتبارسنجی کد ملی و شماره تلفن", "Validate National Code And Phone Number", 101),
  zipCodeToAddressDetail("کد پستی به آدرس", "Zip Code To Address Detail", 201),
  vehicleViolationsDetail("جزئیات تخلفات وسیله نقلیه", "Vehicle Violations Detail", 301),
  drivingLicenceDetail("جزئیات گواهینامه", "Driving Licence Detail", 302),
  licencePlateDetail("جزئیات پلاک", "Licence Plate Detail", 303),
  drivingLicenceNegativePoint("امتیاز منفی گواهینامه", "Driving Licence Negative Point", 304),
  freewayTolls("عوارض آزادراه", "Freeway Tolls", 305),
  iBanToBankAccountDetail("IBan به جزئیات حساب بانکی", "IBan To Bank Account Detail", 501),
  verified("تایید شده", "Verified", 601),
  notVerified("تایید نشده", "Not Verified", 602),
  error("خطا", "Error", 603),
  itHub("آی تی هاب", "It Hub", 701);

  const TagInquiryHistory(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagNotification with UNumericIdentifiable {
  general("عمومی", "General", 101),
  reservationCreated("ثبت رزرو", "Reservation Created", 102),
  reservationConfirmed("تایید رزرو", "Reservation Confirmed", 103),
  reservationCancelled("لغو رزرو", "Reservation Cancelled", 104),
  invoiceIssued("صدور فاکتور", "Invoice Issued", 105),
  invoiceDue("سررسید فاکتور", "Invoice Due", 106),
  invoiceOverdue("فاکتور معوق", "Invoice Overdue", 107),
  invoicePaid("پرداخت فاکتور", "Invoice Paid", 108),
  reminder("یادآوری", "Reminder", 114),
  order("سفارش", "Order", 115),
  newProduct("کالای تازه", "New product", 116),
  unread("خوانده نشده", "Unread", 201),
  read("خوانده شده", "Read", 202),
  linkStore("فروشگاه", "Store", 301),
  linkProduct("کالا", "Product", 302),
  linkInventory("انبار", "Inventory", 303),
  linkStoreOpen("صفحه فروشگاه", "Store page", 304),
  linkSubscription("اشتراک", "Subscription", 305),
  linkUser("کاربر", "User", 312),
  test("تست", "Test", 999),
  newListings("آگهی‌های تازه", "New listings", 117),
  priceDropped("کاهش قیمت", "Price dropped", 118),
  reportReviewed("گزارش بررسی شد", "Report reviewed", 119),
  promotionApproved("تبلیغ تأیید شد", "Promotion approved", 120),
  promotionRejected("تبلیغ رد شد", "Promotion rejected", 121),
  newMessage("پیام تازه", "New message", 122),
  visitRequested("درخواست بازدید", "Visit requested", 123),
  visitConfirmed("بازدید تأیید شد", "Visit confirmed", 124),
  visitDeclined("بازدید رد شد", "Visit declined", 125),
  visitCancelled("بازدید لغو شد", "Visit cancelled", 126),
  visitRescheduled("زمان بازدید تغییر کرد", "Visit rescheduled", 127),
  offerReceived("پیشنهاد رسید", "Offer received", 128),
  offerCountered("پیشنهاد متقابل", "Offer countered", 129),
  offerAccepted("پیشنهاد پذیرفته شد", "Offer accepted", 130),
  offerRejected("پیشنهاد رد شد", "Offer rejected", 131),
  offerWithdrawn("پیشنهاد پس گرفته شد", "Offer withdrawn", 132),
  offerExpired("پیشنهاد منقضی شد", "Offer expired", 133),
  identityVerified("هویت تأیید شد", "Identity verified", 134),
  identityRejected("هویت رد شد", "Identity rejected", 135),
  profileApproved("پروفایل تأیید شد", "Profile approved", 136),
  profileRejected("پروفایل رد شد", "Profile rejected", 137),
  listingPublished("آگهی منتشر شد", "Listing published", 138),
  listingChangesRequired("آگهی نیاز به اصلاح دارد", "Listing changes required", 139),
  listingSuspended("آگهی تعلیق شد", "Listing suspended", 140),
  teamInvite("دعوت به تیم", "Team invite", 141),
  quoteRequested("درخواست استعلام", "Quote requested", 142),
  quoteAnswered("استعلام پاسخ گرفت", "Quote answered", 143),
  quoteAccepted("استعلام پذیرفته شد", "Quote accepted", 144),
  quoteDeclined("استعلام رد شد", "Quote declined", 145),
  quoteNotChosen("استعلام انتخاب نشد", "Quote not chosen", 146),
  dealRequested("درخواست معامله", "Deal requested", 147),
  dealConfirmed("معامله تأیید شد", "Deal confirmed", 148),
  dealDeclined("معامله رد شد", "Deal declined", 149),
  dealCancelled("معامله لغو شد", "Deal cancelled", 150),
  dealStepDone("مرحلهٔ معامله انجام شد", "Deal step done", 151),
  dealStepSubmitted("مرحلهٔ معامله فرستاده شد", "Deal step submitted", 152),
  dealPaymentDue("سررسید پرداخت", "Deal payment due", 153),
  dealPaymentLate("تأخیر پرداخت", "Deal payment late", 154),
  dealStepLate("تأخیر مرحله", "Deal step late", 155),
  dealSignatureNeeded("امضا لازم است", "Deal signature needed", 156),
  dealCompleted("معامله کامل شد", "Deal completed", 157),
  dealExpired("معامله منقضی شد", "Deal expired", 158),
  checkInDetails("جزئیات ورود", "Check in details", 159),
  applicationReceived("درخواست رسید", "Application received", 160),
  applicationStage("مرحلهٔ درخواست", "Application stage", 161),
  buildingCharge("شارژ ساختمان", "Building charge", 162),
  buildingAnnouncement("اطلاعیهٔ ساختمان", "Building announcement", 163),
  progressReport("گزارش پیشرفت", "Progress report", 164),
  progressReportToApprove("گزارش پیشرفت برای تأیید", "Progress report to approve", 165),
  materialPriceChanged("تغییر قیمت مصالح", "Material price changed", 166),
  insuranceExpiring("انقضای بیمه", "Insurance expiring", 167),
  repairRequested("درخواست تعمیر", "Repair requested", 168),
  repairUpdated("به‌روزرسانی تعمیر", "Repair updated", 169),
  linkFollow("پیوند دنبال‌شده", "Link follow", 313),
  linkListing("پیوند آگهی", "Link listing", 314),
  linkReport("پیوند گزارش", "Link report", 315),
  linkPromotion("پیوند تبلیغ", "Link promotion", 316),
  linkConversation("پیوند گفت‌وگو", "Link conversation", 317),
  linkVisit("پیوند بازدید", "Link visit", 318),
  linkOffer("پیوند پیشنهاد", "Link offer", 319),
  linkOrganization("پیوند کسب‌وکار", "Link organization", 320),
  linkQuote("پیوند استعلام", "Link quote", 321),
  linkDeal("پیوند معامله", "Link deal", 322),
  linkApplication("پیوند درخواست", "Link application", 323),
  linkBuilding("پیوند ساختمان", "Link building", 324),
  emailed("ایمیل شد", "Emailed", 401),
  urgentRequest("درخواست فوری", "Urgent request", 170),
  auctionOutbid("پیشنهاد بالاتر در مزایده", "Auction outbid", 171),
  auctionWon("برنده شدن در مزایده", "Auction won", 172),
  inspectionReady("گزارش کارشناسی آماده است", "Inspection ready", 173),
  dealDisputed("اعتراض", "Deal disputed", 174),
  accidentReported("گزارش تصادف", "Accident reported", 175),
  vehicleReminder("یادآور خودرو", "Vehicle reminder", 176),
  vehicleShared("اشتراک خودرو", "Vehicle shared", 177),
  walletShared("اشتراک کیف پول", "Wallet shared", 178),
  referralReward("پاداش دعوت", "Referral reward", 179),
  incomingCall("تماس ورودی", "Incoming call", 180),
  linkVehicle("خودرو", "Link vehicle", 325),
  linkAccident("تصادف", "Link accident", 326),
  pushed("به گوشی فرستاده شد", "Pushed", 402),
  automotive("بازار خودرو", "Automotive", 501);

  const TagNotification(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagTxnErrorCodes with UNumericIdentifiable {
  lowBalance("موجودی کم", "Low Balance", 101),
  unauthorized("غیرمجاز", "Unauthorized", 102),
  senderWalletNotFound("کیف پول فرستنده یافت نشد", "Sender Wallet Not Found", 103),
  receiverWalletNotFound("کیف پول گیرنده یافت نشد", "Receiver Wallet Not Found", 104),
  securityError("خطای امنیتی", "Security Error", 105),
  ok("تایید", "Ok", 201);

  const TagTxnErrorCodes(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagSimOperator with UNumericIdentifiable {
  hamrahAvval("همراه اول", "Hamrah Avval", 1),
  iranCell("ایرانسل", "Iran Cell", 2),
  rigthel("رایتل", "Rigthel", 3),
  shatel("شاتل", "Shatel", 5);

  const TagSimOperator(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagMerchant with UNumericIdentifiable {
  normal("معمولی", "Normal", 101);

  const TagMerchant(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagMoadi with UNumericIdentifiable {
  pending("در انتظار تایید", "Pending", 101),
  approved("تایید شده", "Approved", 102),
  rejected("رد شده", "Rejected", 103),

  /// The tax system reports an active contract for this taxpayer.
  activeContract("قرارداد فعال", "Active contract", 201);

  const TagMoadi(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagFieldType with UNumericIdentifiable {
  text("متن", "Text", 101),
  dropDown("لیست کشویی", "Drop Down", 102),
  file("فایل", "File", 103),
  eSignature("امضای الکترونیکی", "E-Signature", 105);

  const TagFieldType(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagTextFieldType with UNumericIdentifiable {
  text("متن", "Text", 101),
  multilineText("متن چند خطی", "Multiline Text", 102),
  numberDecimal("عدد اعشاری", "Number Decimal", 201),
  phoneNumber("شماره تلفن", "Phone Number", 301),
  phoneNumberWithCountryCode("شماره تلفن با کد کشور", "Phone Number With Country Code", 302),
  date("تاریخ", "Date", 401),
  dateTime("تاریخ و زمان", "DateTime", 402),
  persianDate("تاریخ شمسی", "Persian Date", 403),
  persianDateTime("تاریخ و زمان شمسی", "Persian DateTime", 404);

  const TagTextFieldType(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagFileFieldType with UNumericIdentifiable {
  image("تصویر", "Image", 101),
  video("ویدئو", "Video", 102),
  pdf("پی دی اف", "Pdf", 103),
  text("متن", "Text", 104);

  const TagFileFieldType(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagProcessStepStatus with UNumericIdentifiable {
  notStarted("شروع نشده", "Not Started", 101),
  current("در حال انجام", "Current", 102),
  awaitingVerification("در انتظار تایید", "Awaiting Verification", 103),
  verified("تایید شده", "Verified", 104);

  const TagProcessStepStatus(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormBedContract with UNumericIdentifiable {
  daily("روزانه", "Daily", 101),
  weekly("هفتگی", "Weekly", 102),
  monthly("ماهانه", "Monthly", 103),
  yearly("سالانه", "Yearly", 104),
  singleInvoice("فاکتور تکی", "Single Invoice", 201),
  settled("تسویه شده", "Settled", 301),
  father("پدر", "Father", 401),
  mother("مادر", "Mother", 402),
  brother("برادر", "Brother", 403),
  sister("خواهر", "Sister", 404),
  spouse("همسر", "Spouse", 405),
  child("فرزند", "Child", 406),
  relative("خویشاوند", "Relative", 407),
  friend("دوست", "Friend", 408),
  otherRelation("سایر", "Other", 499);

  const TagDormBedContract(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormBedInvoice with UNumericIdentifiable {
  deposit("ودیعه", "Deposit", 101),
  rent("اجاره", "Rent", 102),
  service("خدمات", "Service", 103),
  damage("خسارت و جریمه", "Damage", 104),
  paid("پرداخت شده", "Paid", 201),
  paidOnline("پرداخت آنلاین", "Paid Online", 202),
  paidManual("پرداخت دستی", "Paid Manual", 203),
  notPaid("پرداخت نشده", "Not Paid", 204);

  const TagDormBedInvoice(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagHotel with UNumericIdentifiable {
  // Type
  hotel("هتل", "Hotel", 101),
  boutique("بوتیک‌هتل", "Boutique hotel", 102),
  resort("ریزورت", "Resort", 103),
  guesthouse("مهمان‌پذیر", "Guest house", 104),
  apartment("هتل‌آپارتمان", "Apartment hotel", 105),
  traditional("اقامتگاه سنتی", "Traditional stay", 106),
  hostel("هاستل", "Hostel", 107),
  villa("ویلا", "Villa", 108),

  // Status (the public only sees active hotels)
  featured("ویژه", "Featured", 201),
  active("فعال", "Active", 202),
  inactive("غیرفعال", "Inactive", 203),

  // Policies
  petsAllowed("پذیرش حیوان خانگی", "Pets allowed", 301),
  smokingAllowed("مجاز به استعمال دخانیات", "Smoking allowed", 302),
  childrenAllowed("پذیرش کودک", "Children welcome", 303),
  extraBedAvailable("امکان تخت اضافه", "Extra bed available", 304),
  priceIncludesTax("قیمت شامل مالیات", "Price includes tax", 305),

  // Approval
  pendingApproval("در انتظار تأیید", "Pending approval", 401),
  approved("تأیید شده", "Approved", 402),
  rejected("رد شده", "Rejected", 403),

  // Amenities
  wifi("وای‌فای رایگان", "Free Wi-Fi", 501),
  parking("پارکینگ", "Parking", 502),
  elevator("آسانسور", "Elevator", 503),
  reception24("پذیرش ۲۴ ساعته", "24-hour reception", 504),
  restaurant("رستوران", "Restaurant", 505),
  cafe("کافه", "Café", 506),
  roomService("روم‌سرویس", "Room service", 507),
  laundry("خشکشویی", "Laundry", 508),
  luggageStorage("انبار چمدان", "Luggage storage", 509),
  airportShuttle("ترانسفر فرودگاهی", "Airport transfer", 510),
  pool("استخر", "Swimming pool", 511),
  gym("باشگاه ورزشی", "Gym", 512),
  sauna("سونا و جکوزی", "Sauna & jacuzzi", 513),
  spa("اسپا و ماساژ", "Spa & massage", 514),
  garden("باغ و حیاط", "Garden & courtyard", 515),
  meetingRoom("سالن جلسات", "Meeting room", 516),
  prayerRoom("نمازخانه", "Prayer room", 517),
  playground("فضای بازی کودکان", "Kids' play area", 518),
  wheelchair("مناسب افراد دارای معلولیت", "Wheelchair accessible", 519),
  cctv("دوربین مداربسته", "CCTV", 520),

  // Meal plans
  roomOnly("فقط اتاق", "Room only", 601),
  breakfast("با صبحانه", "Breakfast included", 602),
  halfBoard("نیم‌پانسیون", "Half board", 603),
  fullBoard("پانسیون کامل", "Full board", 604),
  allInclusive("همه‌چیز شامل", "All inclusive", 605);

  const TagHotel(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagOrganization with UNumericIdentifiable {
  active("فعال", "Active", 101),
  inactive("غیرفعال", "Inactive", 102),
  agent("مشاور", "Agent", 201),
  agency("آژانس", "Agency", 202),
  developer("سازنده", "Developer", 203),
  contractor("پیمانکار", "Contractor", 204),
  services("خدمات", "Services", 205),
  supplier("تأمین‌کننده", "Supplier", 206),
  architect("معمار", "Architect", 207),
  engineer("مهندس", "Engineer", 208),
  bank("بانک", "Bank", 209),
  mortgageBroker("کارگزار وام", "Mortgage broker", 210),
  lawyer("وکیل", "Lawyer", 211),
  valuer("کارشناس قیمت", "Valuer", 212),
  profileDraft("پروفایل پیش‌نویس", "Profile draft", 301),
  profileInReview("پروفایل در حال بررسی", "Profile in review", 302),
  profileApproved("پروفایل تأییدشده", "Profile approved", 303),
  profileRejected("پروفایل ردشده", "Profile rejected", 304),
  licenceVerified("مجوز تأییدشده", "Licence verified", 401),
  insuranceVerified("بیمه تأییدشده", "Insurance verified", 402),
  insuranceReminderSent("یادآوری بیمه فرستاده شد", "Insurance reminder sent", 501),
  carRental("کرایهٔ خودرو", "Car rental", 213),
  garage("تعمیرگاه", "Garage", 214),
  roadside("امداد جاده‌ای", "Roadside", 215),
  dealer("نمایشگاه", "Dealer", 216),
  inspector("کارشناس", "Inspector", 217),
  drivingSchool("آموزشگاه رانندگی", "Driving school", 218),
  partsSeller("فروشندهٔ قطعه", "Parts seller", 219);

  const TagOrganization(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagHotelReservation with UNumericIdentifiable {
  pending("در انتظار", "Pending", 101),
  confirmed("تایید شده", "Confirmed", 102),
  checkedIn("پذیرش شده", "Checked In", 103),
  checkedOut("تسویه شده", "Checked Out", 104),
  cancelled("لغو شده", "Cancelled", 201),
  noShow("عدم حضور", "No Show", 202);

  const TagHotelReservation(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagHotelInvoice with UNumericIdentifiable {
  full("کامل", "Full", 101),
  extra("هزینه‌ی اضافه", "Extra", 102),
  paid("پرداخت شده", "Paid", 201),
  paidOnline("پرداخت آنلاین", "Paid Online", 202),
  paidManual("پرداخت دستی", "Paid Manual", 203),
  notPaid("پرداخت نشده", "Not Paid", 204),
  refunded("مسترد شده", "Refunded", 205);

  const TagHotelInvoice(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagBlog with UNumericIdentifiable {
  draft("پیش‌نویس", "Draft", 101),
  published("منتشر شده", "Published", 102),
  archived("بایگانی شده", "Archived", 103),
  featured("ویژه", "Featured", 201),
  pinned("سنجاق شده", "Pinned", 202);

  const TagBlog(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDorm with UNumericIdentifiable {
  // Residents
  girls("دختران", "Girls", 101),
  boys("پسران", "Boys", 102),

  // Status (the public only sees active dorms)
  featured("ویژه", "Featured", 201),
  active("فعال", "Active", 202),
  inactive("غیرفعال", "Inactive", 203),

  // Accepted residents
  bachelor("دانشجوی کارشناسی", "Bachelor's students", 301),
  master("دانشجوی ارشد", "Master's students", 302),
  phd("دانشجوی دکتری", "PhD students", 303),
  staff("کارمند و هیئت علمی", "Staff & faculty", 304),

  // Approval
  pendingApproval("در انتظار تأیید", "Pending approval", 401),
  approved("تأیید شده", "Approved", 402),
  rejected("رد شده", "Rejected", 403),

  // Amenities
  wifi("وای‌فای", "Wi-Fi", 501),
  parking("پارکینگ", "Parking", 502),
  elevator("آسانسور", "Elevator", 503),
  sharedKitchen("آشپزخانه مشترک", "Shared kitchen", 504),
  selfService("سلف‌سرویس", "Self-service dining", 505),
  laundry("لباسشویی", "Laundry", 506),
  studyRoom("اتاق مطالعه", "Study room", 507),
  library("کتابخانه", "Library", 508),
  prayerRoom("نمازخانه", "Prayer room", 509),
  gym("باشگاه ورزشی", "Gym", 510),
  lounge("سالن نشیمن مشترک", "Common room", 511),
  garden("حیاط و فضای سبز", "Garden & courtyard", 512),
  lockers("کمد شخصی", "Personal lockers", 513),
  cctv("دوربین مداربسته", "CCTV", 514),
  securityGuard("نگهبان ۲۴ ساعته", "24h security", 515),
  supervisor("سرپرست مقیم", "Resident supervisor", 516),
  shuttle("سرویس رفت‌وآمد", "Shuttle service", 517),
  bikeParking("پارکینگ دوچرخه و موتور", "Bike parking", 518),

  // Meals
  breakfast("صبحانه", "Breakfast", 601),
  lunch("ناهار", "Lunch", 602),
  dinner("شام", "Dinner", 603),

  // Included in the rent
  internetIncluded("اینترنت", "Internet", 701),
  utilitiesIncluded("آب، برق و گاز", "Water, power & gas", 702),
  cleaningIncluded("نظافت", "Cleaning", 703);

  const TagDorm(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagRoom with UNumericIdentifiable {
  // Type
  single("یک تخته", "Single", 101),
  double_("دو تخته", "Double", 102),
  triple("سه تخته", "Triple", 103),
  twin("دو تخته توئین", "Twin", 104),
  suite("سوئیت", "Suite", 105),
  family("خانوادگی", "Family", 106),
  deluxe("دلوکس", "Deluxe", 107),

  // Status
  available("در دسترس", "Available", 201),
  outOfService("خارج از سرویس", "Out Of Service", 202),

  // Policies
  nonRefundable("غیرقابل استرداد", "Non-refundable", 301),
  breakfastIncluded("با صبحانه", "Breakfast included", 302),

  // View
  cityView("منظره شهر", "City view", 401),
  gardenView("منظره باغ", "Garden view", 402),
  courtyardView("رو به حیاط", "Courtyard view", 403),
  seaView("منظره دریا", "Sea view", 404),
  mountainView("منظره کوه", "Mountain view", 405),
  poolView("رو به استخر", "Pool view", 406),

  // Amenities
  privateBathroom("سرویس بهداشتی اختصاصی", "Private bathroom", 501),
  bathtub("وان", "Bathtub", 502),
  airConditioning("تهویه مطبوع", "Air conditioning", 503),
  heating("گرمایش", "Heating", 504),
  tv("تلویزیون", "TV", 505),
  minibar("مینی‌بار", "Minibar", 506),
  fridge("یخچال", "Refrigerator", 507),
  kettle("کتری برقی و چای‌ساز", "Kettle & tea set", 508),
  safeBox("صندوق امانات", "In-room safe", 509),
  desk("میز کار", "Work desk", 510),
  balcony("بالکن", "Balcony", 511),
  hairDryer("سشوار", "Hair dryer", 512),
  kitchenette("آشپزخانه اختصاصی", "Kitchenette", 513),
  wardrobe("کمد لباس", "Wardrobe", 514),
  singleBed("تخت یک‌نفره", "Single bed", 601),
  doubleBed("تخت دونفره", "Double bed", 602),
  queenBed("تخت کوئین", "Queen bed", 603),
  kingBed("تخت کینگ", "King bed", 604),
  sofaBed("کاناپه‌تخت", "Sofa bed", 605),
  bunkBed("تخت دوطبقه", "Bunk bed", 606),
  floorBedding("رختخواب سنتی", "Floor bedding", 607);

  const TagRoom(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormRoom with UNumericIdentifiable {
  // Type
  single("تک نفره", "Single", 101),
  double_("دو نفره", "Double", 102),
  dorm("خوابگاهی", "Dorm", 103),

  // Features
  furnished("مبله", "Furnished", 301),

  // Amenities
  privateBathroom("سرویس بهداشتی اختصاصی", "Private bathroom", 501),
  airConditioning("تهویه مطبوع", "Air conditioning", 502),
  heating("گرمایش", "Heating", 503),
  fridge("یخچال", "Refrigerator", 504),
  tv("تلویزیون", "TV", 505),
  balcony("بالکن", "Balcony", 506),
  wardrobe("کمد لباس", "Wardrobe", 507),
  desk("میز مطالعه", "Desk", 508);

  const TagDormRoom(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormBed with UNumericIdentifiable {
  // Type
  single("تک نفره", "Single", 101),
  double_("دو نفره", "Double", 102),

  // Bunk level
  bunkBottom("تخت پایین", "Bottom bunk", 201),
  bunkTop("تخت بالا", "Top bunk", 202),

  // Amenities
  desk("میز مطالعه", "Desk", 501),
  locker("قفسه شخصی", "Locker", 502),
  readingLamp("چراغ مطالعه", "Reading lamp", 503),
  privacyCurtain("پرده حریم", "Privacy curtain", 504),
  powerOutlet("پریز برق", "Power outlet", 505),
  shelf("طبقه", "Shelf", 506);

  const TagDormBed(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagApiLog with UNumericIdentifiable {
  get_("GET", "GET", 101),
  post("POST", "POST", 102),
  put("PUT", "PUT", 103),
  patch("PATCH", "PATCH", 104),
  delete("DELETE", "DELETE", 105),
  other("سایر", "Other", 106),
  success("موفق", "Success", 201),
  clientError("خطای کلاینت", "Client Error", 202),
  serverError("خطای سرور", "Server Error", 203),
  hasException("دارای استثنا", "Has Exception", 301);

  const TagApiLog(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagGoldAsset with UNumericIdentifiable {
  gold18("طلای ۱۸ عیار", "Gold 18K", 101),
  irr("ریال", "Rial", 102),

  /// The gold wallet may not sell; set by an admin.
  locked("قفل", "Locked", 201);

  const TagGoldAsset(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagGoldOrderSide with UNumericIdentifiable {
  buy("خرید", "Buy", 101),
  sell("فروش", "Sell", 102);

  const TagGoldOrderSide(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagGoldOrderStatus with UNumericIdentifiable {
  filled("انجام‌شده", "Filled", 101),
  pending("در انتظار", "Pending", 102),
  failed("ناموفق", "Failed", 103),
  cancelled("لغوشده", "Cancelled", 104);

  const TagGoldOrderStatus(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagGoldTxn with UNumericIdentifiable {
  buy("خرید طلا", "Buy Gold", 101),
  sell("فروش طلا", "Sell Gold", 102),
  pending("در انتظار", "Pending", 201),
  filled("انجام‌شده", "Filled", 202),
  failed("ناموفق", "Failed", 203),
  cancelled("لغوشده", "Cancelled", 204);

  const TagGoldTxn(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagExchangeRateGroup with UNumericIdentifiable {
  currency("ارز", "Currency", 101),
  goldCoin("طلا و سکه", "Gold & Coin", 102),
  metal("فلزات گران‌بها", "Precious Metals", 103),
  crypto("ارز دیجیتال", "Crypto", 104),
  commodity("کالا", "Commodities", 105),
  marketIndex("شاخص", "Index", 106);

  const TagExchangeRateGroup(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagIpgPayment with UNumericIdentifiable {
  normalSale("خرید عادی", "Normal Sale", 101),
  bill("پرداخت قبض", "Bill", 102),
  topUp("شارژ مستقیم", "Top Up", 103),
  multiplexedSale("پرداخت تسهیمی", "Multiplexed Sale", 104);

  const TagIpgPayment(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

/// Platform of an app version (UAppSettingsResponse.appVersions). `TagAppVersion.current`
enum TagAppVersion with UNumericIdentifiable {
  android("اندروید", "Android", 101),
  ios("آی‌او‌اس", "iOS", 102),
  windows("ویندوز", "Windows", 103),
  macOs("مک", "macOS", 104),
  linux("لینوکس", "Linux", 105),
  web("وب", "Web", 106);

  const TagAppVersion(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;

  /// The platform this app is running on.
  static TagAppVersion get current {
    if (UApp.isWeb) return TagAppVersion.web;
    if (UApp.isAndroid) return TagAppVersion.android;
    if (UApp.isIos) return TagAppVersion.ios;
    if (UApp.isWindows) return TagAppVersion.windows;
    if (UApp.isMacOs) return TagAppVersion.macOs;
    return TagAppVersion.linux;
  }
}

enum TagReport with UNumericIdentifiable {
  user("کاربر", "User", 102),
  comment("نظر", "Comment", 105),
  store("فروشگاه", "Store", 106),
  product("کالا", "Product", 107),
  pending("در انتظار بررسی", "Pending", 201),
  resolved("رسیدگی شد", "Resolved", 202),
  dismissed("رد شد", "Dismissed", 203),
  wrongPrice("قیمت اشتباه", "Wrong price", 301),
  wrongAddress("نشانی اشتباه", "Wrong address", 302),
  inappropriate("محتوای نامناسب", "Inappropriate content", 303),
  fake("جعلی", "Fake", 304),
  other("سایر", "Other", 305),
  listing("آگهی", "Listing", 108),
  soldOrRented("فروخته یا اجاره رفته", "Sold or rented", 306),
  unrelatedPhotos("عکس‌های نامرتبط", "Unrelated photos", 307),
  duplicate("تکراری", "Duplicate", 308),
  scam("کلاهبرداری", "Scam", 309),
  noResponse("بی‌پاسخ", "No response", 310);

  const TagReport(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormApplication with UNumericIdentifiable {
  pending("در انتظار بررسی", "Pending", 101),
  approved("تأیید شده", "Approved", 102),
  rejected("رد شده", "Rejected", 103),
  waitlisted("لیست انتظار", "Waitlisted", 104),
  converted("قرارداد شده", "Converted", 105);

  const TagDormApplication(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormRecord with UNumericIdentifiable {
  checkIn("ورود", "Check-in", 101),
  checkOut("خروج", "Check-out", 102),
  nightLeave("مرخصی شبانه", "Night Leave", 103),
  visitor("ملاقات‌کننده", "Visitor", 104),
  announcement("اطلاعیه", "Announcement", 201),
  violation("تخلف", "Violation", 202),
  warning("اخطار", "Warning", 203),
  inspection("بازرسی", "Inspection", 204),
  pending("در انتظار", "Pending", 301),
  approved("تأیید شده", "Approved", 302),
  rejected("رد شده", "Rejected", 303),
  father("پدر", "Father", 401),
  mother("مادر", "Mother", 402),
  brother("برادر", "Brother", 403),
  sister("خواهر", "Sister", 404),
  spouse("همسر", "Spouse", 405),
  child("فرزند", "Child", 406),
  relative("خویشاوند", "Relative", 407),
  friend("دوست", "Friend", 408),
  otherRelation("سایر", "Other", 499);

  const TagDormRecord(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;

  static const List<TagDormRecord> kinds = <TagDormRecord>[checkIn, checkOut, nightLeave, visitor, announcement, violation, warning, inspection];

  static const List<TagDormRecord> statuses = <TagDormRecord>[pending, approved, rejected];
}

enum TagDormMeal with UNumericIdentifiable {
  breakfast("صبحانه", "Breakfast", 101),
  lunch("ناهار", "Lunch", 102),
  dinner("شام", "Dinner", 103);

  const TagDormMeal(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDormBooking with UNumericIdentifiable {
  meal("غذا", "Meal", 101),
  laundry("لباسشویی", "Laundry", 102),
  reserved("رزرو شده", "Reserved", 201),
  cancelled("لغو شده", "Cancelled", 202),
  used("استفاده شده", "Used", 203);

  const TagDormBooking(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagHotelRate with UNumericIdentifiable {
  seasonal("فصلی", "Seasonal", 101),
  holiday("تعطیلات", "Holiday", 102),
  plan("پلن قیمتی", "Rate Plan", 103),
  closed("بسته", "Closed", 104);

  const TagHotelRate(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagHousekeeping with UNumericIdentifiable {
  clean("تمیز", "Clean", 101),
  dirty("کثیف", "Dirty", 102),
  inspected("بازرسی شده", "Inspected", 103),
  outOfOrder("خارج از سرویس", "Out of Order", 104);

  const TagHousekeeping(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagStaffShift with UNumericIdentifiable {
  morning("صبح", "Morning", 101),
  evening("عصر", "Evening", 102),
  night("شب", "Night", 103),
  planned("برنامه‌ریزی شده", "Planned", 201),
  present("حاضر", "Present", 202),
  absent("غایب", "Absent", 203);

  const TagStaffShift(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;

  static const List<TagStaffShift> kinds = <TagStaffShift>[morning, evening, night];

  static const List<TagStaffShift> statuses = <TagStaffShift>[planned, present, absent];
}

enum TagStaffTask with UNumericIdentifiable {
  task("کار", "Task", 101),
  maintenance("تعمیرات", "Maintenance", 102),
  cleaning("نظافت", "Cleaning", 103),
  open("باز", "Open", 201),
  inProgress("در حال انجام", "In Progress", 202),
  done("انجام شده", "Done", 203),
  cancelled("لغو شده", "Cancelled", 204),
  low("کم", "Low", 301),
  normal("عادی", "Normal", 302),
  urgent("فوری", "Urgent", 303);

  const TagStaffTask(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;

  static const List<TagStaffTask> kinds = <TagStaffTask>[task, maintenance, cleaning];

  static const List<TagStaffTask> statuses = <TagStaffTask>[open, inProgress, done, cancelled];

  static const List<TagStaffTask> priorities = <TagStaffTask>[low, normal, urgent];
}

enum TagOrganizationCustomer with UNumericIdentifiable {
  regular("عادی", "Regular", 101),
  vip("ویژه", "VIP", 102),
  blacklisted("لیست سیاه", "Blacklisted", 103),
  leadNew("سرنخ تازه", "Lead new", 201),
  leadContacted("تماس گرفته‌شده", "Lead contacted", 202),
  leadVisit("بازدید", "Lead visit", 203),
  leadOffer("پیشنهاد", "Lead offer", 204),
  leadDeal("معامله", "Lead deal", 205),
  leadLost("ازدست‌رفته", "Lead lost", 206),
  fromMessage("از پیام", "From message", 301),
  fromPhone("از تماس", "From phone", 302),
  fromVisit("از بازدید", "From visit", 303),
  fromOffer("از پیشنهاد", "From offer", 304),
  fromApplication("از درخواست", "From application", 305);

  const TagOrganizationCustomer(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagActivityLog with UNumericIdentifiable {
  create("ایجاد", "Create", 101),
  update("ویرایش", "Update", 102),
  delete("حذف", "Delete", 103),
  action("عملیات", "Action", 104);

  const TagActivityLog(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagStockMove with UNumericIdentifiable {
  stockIn("ورود", "Stock in", 101),
  sale("فروش", "Sale", 102),
  customerReturn("مرجوعی مشتری", "Customer return", 103),
  waste("ضایعات", "Waste", 104),
  adjust("اصلاح موجودی", "Stock correction", 105),
  supplierReturn("مرجوعی به تأمین‌کننده", "Return to supplier", 106),
  stockOut("خروج", "Stock out", 107);

  const TagStockMove(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagSearchSort with UNumericIdentifiable {
  nearest("نزدیک‌ترین", "Nearest", 101),
  newest("تازه‌ترین", "Newest", 102),
  cheapest("ارزان‌ترین", "Cheapest", 103);

  const TagSearchSort(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagStoreSale with UNumericIdentifiable {
  cardToCard("کارت‌به‌کارت", "Card to card", 101),
  cash("نقدی", "Cash", 102),
  cardReader("کارتخوان", "Card reader", 103),
  online("آنلاین", "Online", 104);

  const TagStoreSale(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagStore with UNumericIdentifiable {
  shop("صفحه فروشگاه", "Store page", 101),
  menu("منوی کافه و رستوران", "Cafe and restaurant menu", 102),
  active("فعال", "Active", 202),
  inactive("غیرفعال", "Inactive", 203),
  pendingApproval("در انتظار تأیید", "Pending approval", 401),
  approved("تأیید شده", "Approved", 402),
  rejected("نیاز به اصلاح", "Needs changes", 403),
  blocked("مسدود", "Blocked", 404);

  const TagStore(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagStoreType with UNumericIdentifiable {
  active("فعال", "Active", 101),
  inactive("غیرفعال", "Inactive", 102);

  const TagStoreType(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagCategory with UNumericIdentifiable {
  active("فعال", "Active", 101),
  inactive("غیرفعال", "Inactive", 102);

  const TagCategory(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagModule with UNumericIdentifiable {
  hotel("هتل", "Hotel", 101),
  dorm("خوابگاه و پانسیون", "Dorm", 102),
  staff("کارکنان و وظایف", "Staff", 105),
  store("فروشگاه", "Store", 106),
  videosAndLinks("ویدیو و لینک شبکه‌ها", "Videos and links", 107),
  quickSale("فروش سریع و انبار", "Quick sale and stock", 108),
  tableMenu("منوی کافه و QR میز", "Menu and table QR", 109),
  followerAlerts("اعلان کالای تازه به دنبال‌کننده‌ها", "New item alerts to followers", 110),
  arModels("مدل سه‌بعدی و AR", "3D models and AR", 111),
  profitReports("گزارش سود و زیان", "Profit reports", 112),
  customPosters("پوستر و برچسب اختصاصی", "Custom posters and labels", 113),
  listings("آگهی‌ها", "Listings", 114),
  bookings("رزروها", "Bookings", 115);

  const TagModule(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagSubscriptionPlan with UNumericIdentifiable {
  active("فعال", "Active", 101),
  inactive("غیرفعال", "Inactive", 102),
  featured("پیشنهاد ویژه", "Featured", 201),
  free("رایگان", "Free", 202),
  personal("شخصی", "Personal", 203),
  automotive("بازار خودرو", "Automotive", 301);

  const TagSubscriptionPlan(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagSubscription with UNumericIdentifiable {
  pending("در انتظار پرداخت", "Pending", 101),
  active("فعال", "Active", 102),
  replaced("جایگزین‌شده", "Replaced", 103),
  cancelled("لغو‌شده", "Cancelled", 104),
  pastDue("سررسید گذشته", "Past due", 105);

  const TagSubscription(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagSubscriptionPayment with UNumericIdentifiable {
  wallet("کیف پول", "Wallet", 101),
  ipg("درگاه بانکی", "Payment gateway", 102);

  const TagSubscriptionPayment(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagPlanLimit with UNumericIdentifiable {
  places("تعداد شعبه", "Branches", 101),
  rooms("تعداد اتاق هتل", "Hotel rooms", 102),
  beds("تعداد تخت", "Beds", 103),
  members("تعداد کارکنان", "Staff members", 104),
  products("تعداد کالا", "Products", 105),
  listings("آگهی‌ها", "Listings", 106),
  projectListings("آگهی‌های پروژه", "Project listings", 107),
  units("واحدها", "Units", 108),
  vehicleListings("آگهی خودرو", "Vehicle listings", 109),
  rescuesPerYear("امداد در سال", "Rescues per year", 110),
  rentalsWithoutDeposit("کرایهٔ بدون ودیعه", "Rentals without deposit", 111);

  const TagPlanLimit(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum AreaUnit with UNumericIdentifiable {
  squareMeter("متر مربع", "Square meter", 101),
  squareFoot("فوت مربع", "Square foot", 102);

  const AreaUnit(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum AuthProvider with UNumericIdentifiable {
  google("گوگل", "Google", 101),
  apple("اپل", "Apple", 102);

  const AuthProvider(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum BookingPeriod with UNumericIdentifiable {
  night("شب", "Night", 101),
  day("روز", "Day", 102),
  month("ماه", "Month", 103),
  slot("نوبت", "Slot", 104),
  minute("دقیقه", "Minute", 105);

  const BookingPeriod(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum BuildStage with UNumericIdentifiable {
  excavation("گودبرداری", "Excavation", 101),
  foundation("فونداسیون", "Foundation", 102),
  structure("اسکلت", "Structure", 103),
  walls("دیوارچینی", "Walls", 104),
  installations("تأسیسات", "Installations", 105),
  finishing("نازک‌کاری", "Finishing", 106),
  landscaping("محوطه‌سازی", "Landscaping", 107),
  handover("تحویل", "Handover", 108);

  const BuildStage(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum CountryCode with UNumericIdentifiable {
  azerbaijan("آذربایجان", "Azerbaijan", 31),
  armenia("ارمنستان", "Armenia", 51),
  cyprus("قبرس", "Cyprus", 196),
  iran("ایران", "Iran", 364),
  unitedArabEmirates("امارات متحدهٔ عربی", "United arab emirates", 784),
  turkey("ترکیه", "Turkey", 792);

  const CountryCode(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DealContactKind with UNumericIdentifiable {
  guardian("سرپرست", "Guardian", 101),
  emergency("تماس اضطراری", "Emergency", 102);

  const DealContactKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DealLineKind with UNumericIdentifiable {
  nights("شب‌ها", "Nights", 101),
  cleaning("نظافت", "Cleaning", 102),
  serviceFee("کارمزد خدمات", "Service fee", 103),
  tax("مالیات", "Tax", 104),
  damageDeposit("ودیعهٔ خسارت", "Damage deposit", 105),
  discount("تخفیف", "Discount", 106),
  delivery("ارسال", "Delivery", 107),
  service("خدمت", "Service", 108),
  items("اقلام", "Items", 109),
  rent("اجاره", "Rent", 110),
  extraGuest("مهمان اضافه", "Extra guest", 111),
  extra("افزودنی", "Extra", 112),
  unlock("باز کردن قفل", "Unlock", 113),
  minutes("دقیقه‌ها", "Minutes", 114),
  pausedMinutes("دقیقه‌های توقف", "Paused minutes", 115),
  distance("مسافت", "Distance", 116),
  swap("معاوضه", "Swap", 117);

  const DealLineKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DealRole with UNumericIdentifiable {
  agent("مشاور", "Agent", 101),
  clientLawyer("وکیل مشتری", "Client lawyer", 102),
  providerLawyer("وکیل ارائه‌دهنده", "Provider lawyer", 103),
  supervisor("ناظر", "Supervisor", 104);

  const DealRole(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum IdentityDocumentKind with UNumericIdentifiable {
  passport("پاسپورت", "Passport", 101),
  identityCard("کارت شناسایی", "Identity card", 102),
  drivingLicence("گواهینامه", "Driving licence", 103);

  const IdentityDocumentKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum InstallmentEvent with UNumericIdentifiable {
  reservation("رزرو", "Reservation", 101),
  signing("امضای قرارداد", "Signing", 102),
  stageDone("پایان مرحله", "Stage done", 103),
  handover("تحویل", "Handover", 104),
  date("تاریخ", "Date", 105);

  const InstallmentEvent(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum JobField with UNumericIdentifiable {
  engineering("مهندسی", "Engineering", 101),
  architecture("معماری", "Architecture", 102),
  construction("ساخت‌وساز", "Construction", 103),
  siteManagement("مدیریت کارگاه", "Site management", 104),
  sales("فروش", "Sales", 105),
  propertyManagement("مدیریت املاک", "Property management", 106),
  design("طراحی", "Design", 107),
  surveying("نقشه‌برداری", "Surveying", 108),
  finance("مالی", "Finance", 109),
  legal("حقوقی", "Legal", 110),
  marketing("بازاریابی", "Marketing", 111),
  administration("اداری", "Administration", 112),
  other("سایر", "Other", 199),
  driving("رانندگی", "Driving", 201),
  vehicleRepair("تعمیر خودرو", "Vehicle repair", 202),
  courier("پیک", "Courier", 203),
  drivingInstruction("آموزش رانندگی", "Driving instruction", 204);

  const JobField(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum LandUse with UNumericIdentifiable {
  residential("مسکونی", "Residential", 101),
  commercial("تجاری", "Commercial", 102),
  agricultural("کشاورزی", "Agricultural", 103),
  industrial("صنعتی", "Industrial", 104),
  tourism("گردشگری", "Tourism", 105),
  mixed("مختلط", "Mixed", 106);

  const LandUse(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum LanguageCode with UNumericIdentifiable {
  persian("فارسی", "Persian", 101),
  english("انگلیسی", "English", 102),
  turkish("ترکی", "Turkish", 103),
  arabic("عربی", "Arabic", 104),
  greek("یونانی", "Greek", 105),
  russian("روسی", "Russian", 106),
  armenian("ارمنی", "Armenian", 107),
  azerbaijani("آذربایجانی", "Azerbaijani", 108);

  const LanguageCode(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum ListingAvailability with UNumericIdentifiable {
  immediate("فوری", "Immediate", 101),
  fromDate("از تاریخ", "From date", 102),
  negotiable("توافقی", "Negotiable", 103);

  const ListingAvailability(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum ListingInclusion with UNumericIdentifiable {
  water("آب", "Water", 101),
  electricity("برق", "Electricity", 102),
  internet("اینترنت", "Internet", 103),
  serviceCharge("شارژ ساختمان", "Service charge", 104),
  cleaning("نظافت", "Cleaning", 105);

  const ListingInclusion(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum MaterialKind with UNumericIdentifiable {
  cement("سیمان", "Cement", 101),
  rebar("میلگرد", "Rebar", 102),
  concreteBlock("بلوک بتنی", "Concrete block", 103),
  brick("آجر", "Brick", 104),
  sand("ماسه", "Sand", 105),
  gravel("شن", "Gravel", 106),
  readyMixConcrete("بتن آماده", "Ready mix concrete", 107),
  tile("کاشی", "Tile", 108),
  timber("چوب", "Timber", 109),
  paint("رنگ", "Paint", 110),
  insulation("عایق", "Insulation", 111),
  plaster("گچ", "Plaster", 112),
  steel("فولاد", "Steel", 113),
  glass("شیشه", "Glass", 114),
  pipe("لوله", "Pipe", 115),
  cable("کابل", "Cable", 116),
  other("سایر", "Other", 199);

  const MaterialKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum CompassDirection with UNumericIdentifiable {
  north("شمال", "North", 101),
  south("جنوب", "South", 102),
  east("شرق", "East", 103),
  west("غرب", "West", 104);

  const CompassDirection(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum PaymentPlanKind with UNumericIdentifiable {
  staged("مرحله‌ای", "Staged", 101),
  halfOnHandover("نیمی هنگام تحویل", "Half on handover", 102),
  cash("نقدی", "Cash", 103),
  custom("سفارشی", "Custom", 104);

  const PaymentPlanKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum PropertyFeature with UNumericIdentifiable {
  elevator("آسانسور", "Elevator", 101),
  parking("پارکینگ", "Parking", 102),
  storage("انباری", "Storage", 103),
  terrace("تراس", "Terrace", 104),
  sharedPool("استخر مشاع", "Shared pool", 105),
  airConditioning("تهویهٔ مطبوع", "Air conditioning", 106),
  underfloorHeating("گرمایش از کف", "Underfloor heating", 107),
  solarPanels("پنل خورشیدی", "Solar panels", 108),
  furnished("مبله", "Furnished", 109),
  wheelchairAccess("دسترسی ویلچر", "Wheelchair access", 110),
  seaView("منظرهٔ دریا", "Sea view", 111),
  garden("باغچه", "Garden", 112),
  beachfront("کنار ساحل", "Beachfront", 113),
  privatePool("استخر اختصاصی", "Private pool", 114),
  wifi("وای‌فای", "Wifi", 115),
  reception24("پذیرش شبانه‌روزی", "Reception24", 116),
  restaurant("رستوران", "Restaurant", 117),
  cafe("کافه", "Cafe", 118),
  roomService("سرویس اتاق", "Room service", 119),
  laundry("خشک‌شویی", "Laundry", 120),
  luggageStorage("نگهداری بار", "Luggage storage", 121),
  airportShuttle("ترانسفر فرودگاه", "Airport shuttle", 122),
  gym("باشگاه ورزشی", "Gym", 123),
  sauna("سونا", "Sauna", 124),
  spa("اسپا", "Spa", 125),
  meetingRoom("اتاق جلسه", "Meeting room", 126),
  prayerRoom("نمازخانه", "Prayer room", 127),
  playground("زمین بازی", "Playground", 128),
  cctv("دوربین مداربسته", "Cctv", 129),
  sharedKitchen("آشپزخانهٔ مشترک", "Shared kitchen", 130),
  studyRoom("اتاق مطالعه", "Study room", 131),
  library("کتابخانه", "Library", 132),
  lounge("لابی", "Lounge", 133),
  lockers("کمدهای قفل‌دار", "Lockers", 134),
  securityGuard("نگهبان", "Security guard", 135),
  supervisor("سرپرست", "Supervisor", 136),
  shuttle("سرویس رفت‌وآمد", "Shuttle", 137),
  bikeParking("پارکینگ دوچرخه", "Bike parking", 138);

  const PropertyFeature(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum PurchaseCostKind with UNumericIdentifiable {
  valueAddedTax("مالیات بر ارزش افزوده", "Value added tax", 101),
  stampDuty("حق تمبر", "Stamp duty", 102),
  legalFee("هزینهٔ وکیل", "Legal fee", 103),
  transferFee("هزینهٔ انتقال", "Transfer fee", 104),
  landRegistry("ثبت زمین", "Land registry", 105),
  insurance("بیمه", "Insurance", 106),
  propertyTax("مالیات ملک", "Property tax", 107),
  other("سایر", "Other", 108);

  const PurchaseCostKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum PurchasePurpose with UNumericIdentifiable {
  firstHome("خانهٔ اول", "First home", 101),
  investment("سرمایه‌گذاری", "Investment", 102);

  const PurchasePurpose(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum RepairLocation with UNumericIdentifiable {
  kitchen("آشپزخانه", "Kitchen", 101),
  bathroom("حمام", "Bathroom", 102),
  bedroom("اتاق خواب", "Bedroom", 103),
  livingRoom("پذیرایی", "Living room", 104),
  balcony("بالکن", "Balcony", 105),
  heating("گرمایش", "Heating", 106),
  electricity("برق", "Electricity", 107),
  plumbing("لوله‌کشی", "Plumbing", 108),
  door("در", "Door", 109),
  commonArea("مشاعات", "Common area", 110),
  other("سایر", "Other", 199);

  const RepairLocation(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum RepairUrgency with UNumericIdentifiable {
  low("کم", "Low", 101),
  normal("عادی", "Normal", 102),
  urgent("فوری", "Urgent", 103);

  const RepairUrgency(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum ReviewCategory with UNumericIdentifiable {
  cleanliness("تمیزی", "Cleanliness", 101),
  accuracy("درستی اطلاعات", "Accuracy", 102),
  checkIn("ورود", "Check in", 103),
  communication("ارتباط", "Communication", 104),
  location("موقعیت", "Location", 105),
  value("ارزش در برابر قیمت", "Value", 106),
  quality("کیفیت", "Quality", 201),
  punctuality("وقت‌شناسی", "Punctuality", 202),
  professionalism("حرفه‌ای بودن", "Professionalism", 203),
  price("قیمت", "Price", 204),
  tidiness("نظم و پاکیزگی", "Tidiness", 205);

  const ReviewCategory(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum RsvpAnswer with UNumericIdentifiable {
  yes("بله", "Yes", 101),
  no("خیر", "No", 102),
  maybe("شاید", "Maybe", 103);

  const RsvpAnswer(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum ServiceCategory with UNumericIdentifiable {
  renovation("بازسازی", "Renovation", 101),
  construction("ساخت‌وساز", "Construction", 102),
  architecture("معماری", "Architecture", 103),
  supervision("نظارت", "Supervision", 104),
  jointVenture("مشارکت در ساخت", "Joint venture", 105),
  plumbing("لوله‌کشی", "Plumbing", 201),
  electrical("برق‌کاری", "Electrical", 202),
  cleaning("نظافت", "Cleaning", 203),
  painting("نقاشی ساختمان", "Painting", 204),
  airConditioning("تهویهٔ مطبوع", "Air conditioning", 205),
  carpentry("نجاری", "Carpentry", 206),
  locksmith("کلیدسازی", "Locksmith", 207),
  gardening("باغبانی", "Gardening", 208),
  pestControl("سم‌پاشی", "Pest control", 209),
  moving("اسباب‌کشی", "Moving", 210),
  handyman("تعمیرات عمومی", "Handyman", 211),
  materials("مصالح", "Materials", 301),
  mortgage("وام مسکن", "Mortgage", 401),
  legal("حقوقی", "Legal", 402),
  valuation("کارشناسی قیمت", "Valuation", 403),
  immigration("مهاجرت", "Immigration", 404),
  buildingManagement("مدیریت ساختمان", "Building management", 501),
  roadside("امداد جاده‌ای", "Roadside", 601),
  carRepair("تعمیر خودرو", "Car repair", 602),
  parts("قطعه", "Parts", 603),
  tyres("لاستیک", "Tyres", 604),
  oilAndService("روغن و سرویس", "Oil and service", 605),
  bodyAndPaint("بدنه و رنگ", "Body and paint", 606),
  vehicleInspection("کارشناسی خودرو", "Vehicle inspection", 607),
  carWash("کارواش", "Car wash", 608),
  vehicleTransport("حمل خودرو", "Vehicle transport", 609),
  vehicleTrade("خرید و فروش خودرو", "Vehicle trade", 610),
  drivingLesson("آموزش رانندگی", "Driving lesson", 611),
  autoElectrics("برق خودرو", "Auto electrics", 612),
  motorcycleRepair("تعمیر موتورسیکلت", "Motorcycle repair", 613),
  bicycleRepair("تعمیر دوچرخه", "Bicycle repair", 614);

  const ServiceCategory(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagAsset with UNumericIdentifiable {
  home("خانه", "Home", 101),
  rental("اجاره‌ای", "Rental", 102),
  land("زمین", "Land", 103),
  commercial("تجاری", "Commercial", 104),
  holiday("تفریحی", "Holiday", 105),
  rented("اجاره‌داده‌شده", "Rented", 201),
  ownValue("ارزش‌گذاری شخصی", "Own value", 202);

  const TagAsset(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagBuilding with UNumericIdentifiable {
  residential("مسکونی", "Residential", 101),
  commercial("تجاری", "Commercial", 102),
  mixed("مختلط", "Mixed", 103);

  const TagBuilding(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagBuildingCharge with UNumericIdentifiable {
  due("سررسید", "Due", 101),
  paid("پرداخت‌شده", "Paid", 102),
  late("دیرکرد", "Late", 201);

  const TagBuildingCharge(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagBuildingUnit with UNumericIdentifiable {
  apartment("آپارتمان", "Apartment", 101),
  shop("مغازه", "Shop", 102),
  office("دفتر", "Office", 103),
  parking("پارکینگ", "Parking", 104),
  storage("انباری", "Storage", 105);

  const TagBuildingUnit(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagConversation with UNumericIdentifiable {
  direct("مستقیم", "Direct", 101),
  listing("آگهی", "Listing", 102),
  support("پشتیبانی", "Support", 103),
  repair("تعمیر", "Repair", 104),
  open("باز", "Open", 201),
  closed("بسته", "Closed", 202),
  assigned("واگذارشده", "Assigned", 203);

  const TagConversation(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagConversationMember with UNumericIdentifiable {
  muted("بی‌صدا", "Muted", 101),
  archived("بایگانی‌شده", "Archived", 102),
  staff("کارمند", "Staff", 103);

  const TagConversationMember(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDeal with UNumericIdentifiable {
  purchase("خرید", "Purchase", 101),
  tenancy("اجاره‌نشینی", "Tenancy", 102),
  works("اجرای کار", "Works", 103),
  order("سفارش", "Order", 104),
  service("خدمت", "Service", 105),
  moving("اسباب‌کشی", "Moving", 106),
  stay("اقامت", "Stay", 107),
  reservation("رزرو واحد", "Reservation", 108),
  rental("کرایه", "Rental", 109),
  booking("رزرو نوبت", "Booking", 110),
  visit("بازدید", "Visit", 111),
  requested("درخواست‌شده", "Requested", 201),
  active("فعال", "Active", 202),
  completed("کامل‌شده", "Completed", 203),
  cancelled("لغوشده", "Cancelled", 204),
  declined("ردشده", "Declined", 205),
  expired("منقضی", "Expired", 206),
  noShow("عدم حضور", "No show", 208),
  autoPay("پرداخت خودکار", "Auto pay", 301),
  powerOfAttorney("وکالت‌نامه", "Power of attorney", 302),
  entryAllowed("اجازهٔ ورود", "Entry allowed", 303),
  checkInSent("اطلاعات ورود فرستاده شد", "Check in sent", 304),
  cancelledByProvider("لغو توسط ارائه‌دهنده", "Cancelled by provider", 305),
  waitlisted("در فهرست انتظار", "Waitlisted", 306),
  byProvider("ثبت توسط ارائه‌دهنده", "By provider", 307),
  video("تصویری", "Video", 308),
  reminderDaySent("یادآوری روز فرستاده شد", "Reminder day sent", 309),
  reminderHourSent("یادآوری ساعت فرستاده شد", "Reminder hour sent", 310),
  lateCancellation("لغو دیرهنگام", "Late cancellation", 311),
  checkedIn("واردشده", "Checked in", 312),
  returned("برگشته", "Returned", 313),
  returnLate("دیرکرد برگشت", "Return late", 314),
  testDrive("رانندگی آزمایشی", "Test drive", 315),
  urgent("فوری", "Urgent", 316),
  cash("نقدی", "Cash", 317),
  disputed("مورد اعتراض", "Disputed", 318),
  onHold("نگه‌داشته‌شده", "On hold", 319),
  automotive("بازار خودرو", "Automotive", 401);

  const TagDeal(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagDealStep with UNumericIdentifiable {
  stage("مرحله", "Stage", 101),
  payment("پرداخت", "Payment", 102),
  signature("امضا", "Signature", 103),
  deposit("ودیعه", "Deposit", 104),
  note("یادداشت", "Note", 105),
  pending("در انتظار", "Pending", 201),
  submitted("فرستاده‌شده", "Submitted", 202),
  done("انجام‌شده", "Done", 203),
  skipped("ردشده از مرحله", "Skipped", 204),
  held("نگه‌داشته", "Held", 205),
  released("آزادشده", "Released", 206),
  refunded("برگشت‌خورده", "Refunded", 207),
  legalCheck("بررسی حقوقی", "Legal check", 301),
  reservationDeposit("بیعانهٔ رزرو", "Reservation deposit", 302),
  saleContract("قرارداد فروش", "Sale contract", 303),
  contractRegistration("ثبت قرارداد", "Contract registration", 304),
  loanAndPayment("وام و پرداخت", "Loan and payment", 305),
  titleTransfer("انتقال سند", "Title transfer", 306),
  stampDuty("حق تمبر", "Stamp duty", 311),
  clearanceCertificates("گواهی‌های تسویه", "Clearance certificates", 312),
  mortgageRegistration("ثبت رهن", "Mortgage registration", 313),
  transferDay("روز انتقال", "Transfer day", 314),
  deedIssued("صدور سند", "Deed issued", 315),
  tenancyContract("قرارداد اجاره", "Tenancy contract", 321),
  rentDeposit("ودیعهٔ اجاره", "Rent deposit", 322),
  keyHandover("تحویل کلید", "Key handover", 323),
  monthlyRent("اجارهٔ ماهانه", "Monthly rent", 324),
  moveOut("تخلیه", "Move out", 325),
  charge("هزینه", "Charge", 326),
  damage("خسارت", "Damage", 327),
  stayPrice("هزینهٔ اقامت", "Stay price", 328),
  orderAccepted("سفارش پذیرفته شد", "Order accepted", 331),
  preparing("در حال آماده‌سازی", "Preparing", 332),
  inTransit("در راه", "In transit", 333),
  delivered("تحویل‌شده", "Delivered", 334),
  leave("مرخصی", "Leave", 341),
  visitor("ملاقات", "Visitor", 342),
  violation("تخلف", "Violation", 343),
  warning("اخطار", "Warning", 344),
  inspection("بازرسی", "Inspection", 345),
  byClient("توسط مشتری", "By client", 401),
  byProvider("توسط ارائه‌دهنده", "By provider", 402),
  byAnyone("توسط هر کدام", "By anyone", 403),
  late("دیرکرد", "Late", 501),
  reminded("یادآوری‌شده", "Reminded", 502),
  vehicleInspection("کارشناسی خودرو", "Vehicle inspection", 316),
  safePayment("پرداخت امن", "Safe payment", 317),
  auctionFee("کارمزد مزایده", "Auction fee", 318),
  fine("جریمه", "Fine", 329),
  toll("عوارض", "Toll", 330),
  onTheWay("در راه", "On the way", 351),
  arrived("رسید", "Arrived", 352),
  inProgress("در حال کار", "In progress", 353),
  ready("آماده", "Ready", 354),
  vehicleReceived("خودرو تحویل گرفته شد", "Vehicle received", 355),
  needsApproval("منتظر تأیید", "Needs approval", 503),
  approved("تأییدشده", "Approved", 504),
  contested("مورد اعتراض", "Contested", 505);

  const TagDealStep(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagJob with UNumericIdentifiable {
  fullTime("تمام‌وقت", "Full time", 101),
  partTime("پاره‌وقت", "Part time", 102),
  contract("قراردادی", "Contract", 103),
  internship("کارآموزی", "Internship", 104),
  freelance("آزاد", "Freelance", 105),
  remote("دورکاری", "Remote", 201),
  workPermitRequired("مجوز کار لازم", "Work permit required", 202),
  visaSponsor("حمایت ویزا", "Visa sponsor", 203),
  drivingLicence("گواهینامه", "Driving licence", 204),
  daily("روزمزد", "Daily", 106),
  paidHourly("حقوق ساعتی", "Paid hourly", 205);

  const TagJob(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagJobApplication with UNumericIdentifiable {
  newValue("تازه", "New", 201),
  reviewing("در حال بررسی", "Reviewing", 202),
  interview("مصاحبه", "Interview", 203),
  offered("پیشنهاد کار", "Offered", 204),
  rejected("ردشده", "Rejected", 205),
  withdrawn("پس‌گرفته", "Withdrawn", 206),
  hired("استخدام‌شده", "Hired", 207),
  workPermit("مجوز کار", "Work permit", 301);

  const TagJobApplication(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagListingDay with UNumericIdentifiable {
  blocked("بسته", "Blocked", 102),
  holiday("تعطیل", "Holiday", 103);

  const TagListingDay(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagListingPrice with UNumericIdentifiable {
  listed("ثبت قیمت", "Listed", 101),
  changed("تغییر قیمت", "Changed", 102),
  closed("بسته‌شده", "Closed", 103);

  const TagListingPrice(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagListingProgress with UNumericIdentifiable {
  pending("در انتظار", "Pending", 101),
  approved("تأییدشده", "Approved", 102),
  rejected("ردشده", "Rejected", 103),
  onSchedule("طبق برنامه", "On schedule", 201),
  delayed("با تأخیر", "Delayed", 202);

  const TagListingProgress(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagListingUnit with UNumericIdentifiable {
  available("آزاد", "Available", 101),
  reserved("رزروشده", "Reserved", 102),
  sold("فروخته‌شده", "Sold", 103),
  outOfService("خارج از سرویس", "Out of service", 104),
  room("اتاق", "Room", 201),
  bed("تخت", "Bed", 202),
  vehicle("خودرو", "Vehicle", 203),
  court("زمین", "Court", 204),
  table("میز", "Table", 205),
  meal("وعده", "Meal", 206),
  machine("دستگاه", "Machine", 207),
  single("یک‌تخته", "Single", 301),
  double("دوتخته", "Double", 302),
  triple("سه‌تخته", "Triple", 303),
  twin("دو تخت جدا", "Twin", 304),
  suite("سوئیت", "Suite", 305),
  family("خانوادگی", "Family", 306),
  deluxe("لوکس", "Deluxe", 307),
  shared("اشتراکی", "Shared", 308),
  roomOnly("فقط اتاق", "Room only", 401),
  breakfast("با صبحانه", "Breakfast", 402),
  halfBoard("نیم‌پانسیون", "Half board", 403),
  fullBoard("پانسیون کامل", "Full board", 404),
  allInclusive("همه‌چیز شامل", "All inclusive", 405),
  nonRefundable("غیرقابل برگشت", "Non refundable", 501),
  residentsOnly("فقط ساکنان", "Residents only", 502),
  instantBook("رزرو فوری", "Instant book", 503),
  cityView("منظرهٔ شهر", "City view", 601),
  gardenView("منظرهٔ باغ", "Garden view", 602),
  courtyardView("منظرهٔ حیاط", "Courtyard view", 603),
  seaView("منظرهٔ دریا", "Sea view", 604),
  mountainView("منظرهٔ کوه", "Mountain view", 605),
  poolView("منظرهٔ استخر", "Pool view", 606),
  privateBathroom("حمام اختصاصی", "Private bathroom", 701),
  bathtub("وان", "Bathtub", 702),
  airConditioning("تهویهٔ مطبوع", "Air conditioning", 703),
  heating("گرمایش", "Heating", 704),
  tv("تلویزیون", "Tv", 705),
  minibar("مینی‌بار", "Minibar", 706),
  fridge("یخچال", "Fridge", 707),
  kettle("کتری", "Kettle", 708),
  safeBox("گاوصندوق", "Safe box", 709),
  desk("میز کار", "Desk", 710),
  balcony("بالکن", "Balcony", 711),
  hairDryer("سشوار", "Hair dryer", 712),
  kitchenette("آشپزخانهٔ کوچک", "Kitchenette", 713),
  wardrobe("کمد لباس", "Wardrobe", 714),
  locker("کمد قفل‌دار", "Locker", 715),
  readingLamp("چراغ مطالعه", "Reading lamp", 716),
  privacyCurtain("پردهٔ حریم", "Privacy curtain", 717),
  powerOutlet("پریز برق", "Power outlet", 718),
  shelf("قفسه", "Shelf", 719),
  singleBed("تخت یک‌نفره", "Single bed", 801),
  doubleBed("تخت دونفره", "Double bed", 802),
  queenBed("تخت کوئین", "Queen bed", 803),
  kingBed("تخت کینگ", "King bed", 804),
  sofaBed("مبل‌تخت", "Sofa bed", 805),
  bunkBed("تخت دوطبقه", "Bunk bed", 806),
  floorBedding("رختخواب زمینی", "Floor bedding", 807),
  bunkTop("طبقهٔ بالای تخت", "Bunk top", 808),
  bunkBottom("طبقهٔ پایین تخت", "Bunk bottom", 809);

  const TagListingUnit(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagMessage with UNumericIdentifiable {
  text("متن", "Text", 101),
  event("رویداد", "Event", 102),
  visitRequested("درخواست بازدید", "Visit requested", 201),
  visitConfirmed("بازدید تأیید شد", "Visit confirmed", 202),
  visitDeclined("بازدید رد شد", "Visit declined", 203),
  visitCancelled("بازدید لغو شد", "Visit cancelled", 204),
  visitRescheduled("زمان بازدید تغییر کرد", "Visit rescheduled", 205),
  offerSent("پیشنهاد فرستاده شد", "Offer sent", 206),
  offerCountered("پیشنهاد متقابل", "Offer countered", 207),
  offerAccepted("پیشنهاد پذیرفته شد", "Offer accepted", 208),
  offerRejected("پیشنهاد رد شد", "Offer rejected", 209),
  offerWithdrawn("پیشنهاد پس گرفته شد", "Offer withdrawn", 210),
  offerExpired("پیشنهاد منقضی شد", "Offer expired", 211);

  const TagMessage(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagOffer with UNumericIdentifiable {
  sellerTurn("نوبت فروشنده", "Seller turn", 101),
  buyerTurn("نوبت خریدار", "Buyer turn", 102),
  pending("در انتظار", "Pending", 201),
  accepted("پذیرفته", "Accepted", 202),
  rejected("ردشده", "Rejected", 203),
  withdrawn("پس‌گرفته", "Withdrawn", 204),
  expired("منقضی", "Expired", 205),
  cash("نقدی", "Cash", 301),
  bankLoan("وام بانکی", "Bank loan", 302),
  sellerInstallments("اقساط فروشنده", "Seller installments", 303),
  inspection("بازرسی فنی", "Inspection", 401),
  loanApproval("تأیید وام", "Loan approval", 402),
  withFurniture("با مبلمان", "With furniture", 403),
  auction("مزایده", "Auction", 405);

  const TagOffer(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagOrganizationBranch with UNumericIdentifiable {
  main("شعبهٔ اصلی", "Main", 101),
  other("شعبهٔ دیگر", "Other", 102);

  const TagOrganizationBranch(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagPromotion with UNumericIdentifiable {
  homeBanner("بنر خانه", "Home banner", 101),
  sectionCard("کارت بخش", "Section card", 102),
  searchTop("بالای نتایج", "Search top", 103),
  profileCard("کارت پروفایل", "Profile card", 104),
  inReview("در حال بررسی", "In review", 201),
  approved("تأییدشده", "Approved", 202),
  rejected("ردشده", "Rejected", 203),
  stopped("متوقف", "Stopped", 204),
  automotive("بازار خودرو", "Automotive", 301);

  const TagPromotion(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagQuote with UNumericIdentifiable {
  invited("دعوت‌شده", "Invited", 201),
  answered("پاسخ‌داده", "Answered", 202),
  declined("ردشده", "Declined", 203),
  accepted("پذیرفته", "Accepted", 204),
  notChosen("انتخاب‌نشده", "Not chosen", 205),
  withdrawn("پس‌گرفته", "Withdrawn", 206),
  bankGuarantee("ضمانت بانکی", "Bank guarantee", 301),
  insured("بیمه‌شده", "Insured", 302),
  paysOnDelivery("پرداخت هنگام تحویل", "Pays on delivery", 303);

  const TagQuote(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagQuoteRequest with UNumericIdentifiable {
  works("اجرا", "Works", 101),
  design("طراحی", "Design", 102),
  supervision("نظارت", "Supervision", 103),
  jointVenture("مشارکت در ساخت", "Joint venture", 104),
  materials("مصالح", "Materials", 105),
  moving("اسباب‌کشی", "Moving", 106),
  advice("مشاوره", "Advice", 107),
  open("باز", "Open", 201),
  awarded("واگذارشده", "Awarded", 202),
  closed("بسته", "Closed", 203),
  expired("منقضی", "Expired", 204),
  showContact("نمایش تماس", "Show contact", 301),
  openToAll("باز برای همه", "Open to all", 302),
  withCrane("با جرثقیل", "With crane", 303),
  packing("بسته‌بندی", "Packing", 304),
  assembly("نصب و مونتاژ", "Assembly", 305),
  storage("انبارداری", "Storage", 306),
  elevator("آسانسور", "Elevator", 307),
  vehicleWork("کار روی خودرو", "Vehicle work", 108),
  vehicleSale("فروش فوری خودرو", "Vehicle sale", 109);

  const TagQuoteRequest(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagRegion with UNumericIdentifiable {
  country("کشور", "Country", 101),
  city("شهر", "City", 102),
  district("محله", "District", 103),
  active("فعال", "Active", 201),
  comingSoon("به‌زودی", "Coming soon", 202),
  hidden("پنهان", "Hidden", 203);

  const TagRegion(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagService with UNumericIdentifiable {
  emergency("اضطراری", "Emergency", 101),
  insured("بیمه‌شده", "Insured", 102),
  mobile("در محل مشتری", "Mobile", 103),
  walkIn("بدون نوبت", "Walk in", 104),
  womanProvider("ارائه‌دهندهٔ خانم", "Woman provider", 105);

  const TagService(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum UnitCondition with UNumericIdentifiable {
  clean("تمیز", "Clean", 101),
  dirty("کثیف", "Dirty", 102),
  inspected("بازرسی‌شده", "Inspected", 103),
  outOfOrder("خارج از سرویس", "Out of order", 104);

  const UnitCondition(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum AutomotiveService with UNumericIdentifiable {
  sale("خرید و فروش", "Sale", 101),
  rental("کرایه", "Rental", 102),
  hourlyRental("کرایهٔ ساعتی", "Hourly rental", 103),
  longRental("اجارهٔ بلندمدت", "Long rental", 104),
  roadside("امداد", "Roadside", 105),
  garage("تعمیرگاه", "Garage", 106),
  parts("قطعه", "Parts", 107),
  auction("مزایده", "Auction", 108),
  inspection("کارشناسی", "Inspection", 109),
  drivingSchool("آموزش رانندگی", "Driving school", 110),
  jobs("استخدام", "Jobs", 111);

  const AutomotiveService(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum BookingExtraKind with UNumericIdentifiable {
  cover("پوشش بیمه", "Cover", 101),
  equipment("تجهیزات", "Equipment", 102),
  extraDriver("رانندهٔ اضافه", "Extra driver", 103),
  delivery("تحویل در محل", "Delivery", 104),
  returnElsewhere("برگرداندن در جای دیگر", "Return elsewhere", 105);

  const BookingExtraKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum CallSignalKind with UNumericIdentifiable {
  offer("درخواست تماس", "Offer", 101),
  answer("پاسخ", "Answer", 102),
  candidate("مسیر ارتباط", "Candidate", 103),
  caption("زیرنویس", "Caption", 104),
  decline("رد تماس", "Decline", 105),
  end("پایان تماس", "End", 106);

  const CallSignalKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DealReturnReason with UNumericIdentifiable {
  doesNotFit("جور نیست", "Does not fit", 101),
  broken("خراب است", "Broken", 102),
  notWanted("نمی‌خواهم", "Not wanted", 103),
  wrongItem("کالای اشتباه", "Wrong item", 104);

  const DealReturnReason(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DealReturnStatus with UNumericIdentifiable {
  asked("درخواست‌شده", "Asked", 101),
  accepted("پذیرفته‌شده", "Accepted", 102),
  refused("ردشده", "Refused", 103),
  received("دریافت‌شده", "Received", 104);

  const DealReturnStatus(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DefectSeverity with UNumericIdentifiable {
  cosmetic("ظاهری", "Cosmetic", 101),
  minor("جزئی", "Minor", 102),
  serious("جدی", "Serious", 103);

  const DefectSeverity(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum DistanceUnit with UNumericIdentifiable {
  kilometer("کیلومتر", "Kilometer", 101),
  mile("مایل", "Mile", 102);

  const DistanceUnit(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum FuelPolicy with UNumericIdentifiable {
  fullToFull("پر به پر", "Full to full", 101),
  sameToSame("همان مقدار", "Same to same", 102),
  included("داخل قیمت", "Included", 103);

  const FuelPolicy(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum LicenceAcceptance with UNumericIdentifiable {
  accepted("پذیرفته می‌شود", "Accepted", 101),
  withTranslation("با ترجمه", "With translation", 102),
  withInternationalPermit("با گواهی‌نامهٔ بین‌المللی", "With international permit", 103),
  notAccepted("پذیرفته نمی‌شود", "Not accepted", 104);

  const LicenceAcceptance(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum RideAction with UNumericIdentifiable {
  start("شروع", "Start", 101),
  pause("توقف", "Pause", 102),
  resume("ادامه", "Resume", 103),
  end("پایان", "End", 104);

  const RideAction(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum ServiceWork with UNumericIdentifiable {
  oilChange("تعویض روغن", "Oil change", 101),
  frontBrakePads("لنت جلو", "Front brake pads", 102),
  rearBrakePads("لنت عقب", "Rear brake pads", 103),
  diagnosis("عیب‌یابی", "Diagnosis", 104),
  battery("باتری", "Battery", 105),
  airConditioning("کولر", "Air conditioning", 106),
  wheelAlignment("تنظیم فرمان", "Wheel alignment", 107),
  tyreChange("تعویض لاستیک", "Tyre change", 108),
  wiperBlades("تیغهٔ برف‌پاک‌کن", "Wiper blades", 109),
  carWash("کارواش", "Car wash", 110),
  jumpStart("باتری به باتری", "Jump start", 201),
  flatTyre("پنچری", "Flat tyre", 202),
  tow("یدک‌کشی", "Tow", 203),
  fuelDelivery("سوخت‌رسانی", "Fuel delivery", 204),
  keyInside("کلید جامانده", "Key inside", 205),
  quickInspection("کارشناسی سریع", "Quick inspection", 301),
  fullInspection("کارشناسی کامل", "Full inspection", 302),
  electricInspection("کارشناسی خودروی برقی", "Electric inspection", 303),
  drivingLesson("کلاس رانندگی", "Driving lesson", 401);

  const ServiceWork(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagAccident with UNumericIdentifiable {
  open("باز", "Open", 101),
  signed("امضاشده", "Signed", 102);

  const TagAccident(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagAuction with UNumericIdentifiable {
  open("باز", "Open", 101),
  sold("فروخته‌شده", "Sold", 102),
  unsold("فروش نرفته", "Unsold", 103),
  cancelled("لغوشده", "Cancelled", 104);

  const TagAuction(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagAuctionBid with UNumericIdentifiable {
  byBidder("پیشنهاد خریدار", "By bidder", 101),
  automatic("پیشنهاد خودکار", "Automatic", 102);

  const TagAuctionBid(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagInspection with UNumericIdentifiable {
  inProgress("در حال بررسی", "In progress", 101),
  finalReport("نهایی", "Final", 102),
  good("خوب", "Good", 201),
  repairFirst("پس از تعمیر", "Repair first", 202),
  notRecommended("توصیه نمی‌شود", "Not recommended", 203),
  public("عمومی", "Public", 301);

  const TagInspection(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagVehicleRecord with UNumericIdentifiable {
  service("سرویس", "Service", 101),
  repair("تعمیر", "Repair", 102),
  tyres("لاستیک", "Tyres", 103),
  fuel("سوخت", "Fuel", 104),
  charging("شارژ", "Charging", 105),
  parking("پارکینگ", "Parking", 106),
  wash("کارواش", "Wash", 107),
  insurance("بیمه", "Insurance", 108),
  tax("مالیات", "Tax", 109),
  roadworthyTest("معاینهٔ فنی", "Roadworthy test", 110),
  toll("عوارض", "Toll", 111),
  fine("جریمه", "Fine", 112),
  other("سایر", "Other", 199),
  unpaid("پرداخت‌نشده", "Unpaid", 201),
  paid("پرداخت‌شده", "Paid", 202),
  contested("مورد اعتراض", "Contested", 203);

  const TagVehicleRecord(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum TagWalletMember with UNumericIdentifiable {
  family("خانواده", "Family", 101),
  employee("کارمند", "Employee", 102),
  workdaysOnly("فقط روزهای کاری", "Workdays only", 201),
  reasonNeeded("با ذکر دلیل", "Reason needed", 202);

  const TagWalletMember(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum UserPlaceKind with UNumericIdentifiable {
  home("خانه", "Home", 101),
  work("محل کار", "Work", 102),
  other("سایر", "Other", 199);

  const UserPlaceKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum VehicleEventKind with UNumericIdentifiable {
  firstRegistration("اولین ثبت", "First registration", 101),
  service("سرویس", "Service", 102),
  roadworthyTest("معاینهٔ فنی", "Roadworthy test", 103),
  inspection("کارشناسی", "Inspection", 104),
  ownerChange("تغییر مالک", "Owner change", 105),
  accident("تصادف", "Accident", 106),
  repair("تعمیر", "Repair", 107);

  const VehicleEventKind(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}

enum VehicleFeature with UNumericIdentifiable {
  airConditioning("کولر", "Air conditioning", 101),
  rearCamera("دوربین عقب", "Rear camera", 102),
  parkingSensors("سنسور پارک", "Parking sensors", 103),
  spareWheel("زاپاس", "Spare wheel", 104),
  sunroof("سانروف", "Sunroof", 105),
  leatherSeats("صندلی چرم", "Leather seats", 106),
  heatedSeats("گرم‌کن صندلی", "Heated seats", 107),
  cruiseControl("کروز کنترل", "Cruise control", 108),
  adaptiveCruiseControl("کروز تطبیقی", "Adaptive cruise control", 109),
  laneAssist("کمک‌حرکت بین خطوط", "Lane assist", 110),
  blindSpotMonitor("هشدار نقطهٔ کور", "Blind spot monitor", 111),
  navigation("مسیریاب", "Navigation", 112),
  bluetooth("بلوتوث", "Bluetooth", 113),
  carPlay("کارپلی", "Car play", 114),
  keylessEntry("ورود بدون کلید", "Keyless entry", 115),
  alloyWheels("رینگ اسپرت", "Alloy wheels", 116),
  roofRack("باربند", "Roof rack", 117),
  towBar("قلاب یدک", "Tow bar", 118),
  childSeatAnchors("جای صندلی کودک", "Child seat anchors", 119),
  abs("ترمز ABS", "ABS", 120),
  airbags("ایربگ", "Airbags", 121),
  helmet("کلاه ایمنی", "Helmet", 122),
  lock("قفل", "Lock", 123),
  basket("سبد", "Basket", 124);

  const VehicleFeature(this.titleFa, this.titleEn, this.number);

  @override
  final String titleFa;
  @override
  final String titleEn;
  @override
  final int number;
}
