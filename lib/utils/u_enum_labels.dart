import "package:u/utilities.dart";

/// The names of enum values in the interface language, for the four languages of the app (titleFa and titleEn cover only Persian and English).
/// `CountryCode.cyprus.label`, `ListingTransaction.sale.label`
extension UCountryCodeLabel on CountryCode {
  String get label => switch (this) {
    CountryCode.azerbaijan => U.s.azerbaijan,
    CountryCode.armenia => U.s.armenia,
    CountryCode.cyprus => U.s.cyprus,
    CountryCode.iran => U.s.iran,
    CountryCode.unitedArabEmirates => U.s.unitedArabEmirates,
    CountryCode.turkey => U.s.turkey,
  };
}

extension UListingTransactionLabel on ListingTransaction {
  String get label => switch (this) {
    ListingTransaction.sale => U.s.buy,
    ListingTransaction.rent => U.s.rent,
    ListingTransaction.shortStay => U.s.shortStay,
    ListingTransaction.presale => U.s.presale,
    ListingTransaction.job => U.s.jobs,
    ListingTransaction.services => U.s.services,
    ListingTransaction.booking => U.s.booking,
    ListingTransaction.rental => U.s.rental,
  };
}

extension UTagPropertyLabel on TagProperty {
  String get label => switch (this) {
    TagProperty.apartment => U.s.apartment,
    TagProperty.villa => U.s.villa,
    TagProperty.office => U.s.office,
    TagProperty.land => U.s.land,
    TagProperty.house => U.s.house,
    TagProperty.penthouse => U.s.penthouse,
    TagProperty.shop => U.s.shop,
    TagProperty.warehouse => U.s.warehouse,
    TagProperty.hotel => U.s.hotel,
    TagProperty.boutiqueHotel => U.s.boutiqueHotel,
    TagProperty.resort => U.s.resort,
    TagProperty.guesthouse => U.s.guesthouse,
    TagProperty.traditional => U.s.traditionalStay,
    TagProperty.hostel => U.s.hostel,
    TagProperty.dorm => U.s.dormitory,
    TagProperty.deedIssued => U.s.deedIssued,
    TagProperty.deedPending => U.s.deedPending,
    TagProperty.projectDeed => U.s.projectDeed,
    TagProperty.womenOnly => U.s.womenOnly,
    TagProperty.menOnly => U.s.menOnly,
    TagProperty.students => U.s.students,
    TagProperty.staff => U.s.staff,
  };
}

extension UPropertyFeatureLabel on PropertyFeature {
  String get label => switch (this) {
    PropertyFeature.elevator => U.s.elevator,
    PropertyFeature.parking => U.s.parking,
    PropertyFeature.storage => U.s.storageRoom,
    PropertyFeature.terrace => U.s.terraceOrBalcony,
    PropertyFeature.sharedPool => U.s.sharedPool,
    PropertyFeature.airConditioning => U.s.airConditioning,
    PropertyFeature.underfloorHeating => U.s.underfloorHeating,
    PropertyFeature.solarPanels => U.s.solarPanels,
    PropertyFeature.furnished => U.s.furnished,
    PropertyFeature.wheelchairAccess => U.s.wheelchairAccess,
    PropertyFeature.seaView => U.s.seaView,
    PropertyFeature.garden => U.s.garden,
    PropertyFeature.beachfront => U.s.beachfront,
    PropertyFeature.privatePool => U.s.privatePool,
    PropertyFeature.wifi => U.s.wiFi,
    PropertyFeature.reception24 => U.s.receptionAroundTheClock,
    PropertyFeature.restaurant => U.s.restaurant,
    PropertyFeature.cafe => U.s.cafe,
    PropertyFeature.roomService => U.s.roomService,
    PropertyFeature.laundry => U.s.laundry,
    PropertyFeature.luggageStorage => U.s.luggageStorage,
    PropertyFeature.airportShuttle => U.s.airportShuttle,
    PropertyFeature.gym => U.s.gym,
    PropertyFeature.sauna => U.s.sauna,
    PropertyFeature.spa => U.s.spa,
    PropertyFeature.meetingRoom => U.s.meetingRoom,
    PropertyFeature.prayerRoom => U.s.prayerRoom,
    PropertyFeature.playground => U.s.playground,
    PropertyFeature.cctv => U.s.securityCameras,
    PropertyFeature.sharedKitchen => U.s.sharedKitchen,
    PropertyFeature.studyRoom => U.s.studyRoom,
    PropertyFeature.library => U.s.library,
    PropertyFeature.lounge => U.s.lounge,
    PropertyFeature.lockers => U.s.lockers,
    PropertyFeature.securityGuard => U.s.securityGuard,
    PropertyFeature.supervisor => U.s.supervisor,
    PropertyFeature.shuttle => U.s.shuttleService,
    PropertyFeature.bikeParking => U.s.bikeParking,
  };
}

extension UMaterialKindLabel on MaterialKind {
  String get label => switch (this) {
    MaterialKind.cement => U.s.cement,
    MaterialKind.rebar => U.s.rebar,
    MaterialKind.concreteBlock => U.s.concreteBlock,
    MaterialKind.brick => U.s.brick,
    MaterialKind.sand => U.s.sand,
    MaterialKind.gravel => U.s.gravel,
    MaterialKind.readyMixConcrete => U.s.readyMixConcrete,
    MaterialKind.tile => U.s.tiles,
    MaterialKind.timber => U.s.timber,
    MaterialKind.paint => U.s.paint,
    MaterialKind.insulation => U.s.insulation,
    MaterialKind.plaster => U.s.plaster,
    MaterialKind.steel => U.s.steel,
    MaterialKind.glass => U.s.glass,
    MaterialKind.pipe => U.s.pipes,
    MaterialKind.cable => U.s.cables,
    MaterialKind.other => U.s.other,
  };
}

extension UServiceCategoryLabel on ServiceCategory {
  String get label => switch (this) {
    ServiceCategory.renovation => U.s.renovation,
    ServiceCategory.construction => U.s.construction,
    ServiceCategory.architecture => U.s.architecture,
    ServiceCategory.supervision => U.s.supervision,
    ServiceCategory.jointVenture => U.s.jointVenture,
    ServiceCategory.plumbing => U.s.plumbing,
    ServiceCategory.electrical => U.s.electrical,
    ServiceCategory.cleaning => U.s.cleaning,
    ServiceCategory.painting => U.s.painting,
    ServiceCategory.airConditioning => U.s.airConditioning,
    ServiceCategory.carpentry => U.s.carpentry,
    ServiceCategory.locksmith => U.s.locksmith,
    ServiceCategory.gardening => U.s.gardening,
    ServiceCategory.pestControl => U.s.pestControl,
    ServiceCategory.moving => U.s.moving,
    ServiceCategory.handyman => U.s.handyman,
    ServiceCategory.materials => U.s.materials,
    ServiceCategory.mortgage => U.s.mortgage,
    ServiceCategory.legal => U.s.legal,
    ServiceCategory.valuation => U.s.valuation,
    ServiceCategory.immigration => U.s.immigration,
    ServiceCategory.buildingManagement => U.s.buildingManagement,
    ServiceCategory.roadside => U.s.roadsideAssistance,
    ServiceCategory.carRepair => U.s.carRepair,
    ServiceCategory.parts => U.s.vehicleParts,
    ServiceCategory.tyres => U.s.tyres,
    ServiceCategory.oilAndService => U.s.oilAndService,
    ServiceCategory.bodyAndPaint => U.s.bodyAndPaint,
    ServiceCategory.vehicleInspection => U.s.vehicleInspection,
    ServiceCategory.carWash => U.s.carWash,
    ServiceCategory.vehicleTransport => U.s.vehicleTransport,
    ServiceCategory.vehicleTrade => U.s.vehicleTrade,
    ServiceCategory.drivingLesson => U.s.drivingLessons,
    ServiceCategory.autoElectrics => U.s.autoElectrics,
    ServiceCategory.motorcycleRepair => U.s.motorcycleRepair,
    ServiceCategory.bicycleRepair => U.s.bicycleRepair,
  };
}

extension UTagJobLabel on TagJob {
  String get label => switch (this) {
    TagJob.fullTime => U.s.fullTime,
    TagJob.partTime => U.s.partTime,
    TagJob.contract => U.s.contract,
    TagJob.internship => U.s.internship,
    TagJob.freelance => U.s.freelance,
    TagJob.remote => U.s.remote,
    TagJob.workPermitRequired => U.s.workPermitRequired,
    TagJob.visaSponsor => U.s.visaSponsor,
    TagJob.drivingLicence => U.s.drivingLicence,
    TagJob.daily => U.s.dailyWork,
    TagJob.paidHourly => U.s.paidHourly,
  };
}

extension UJobFieldLabel on JobField {
  String get label => switch (this) {
    JobField.engineering => U.s.engineering,
    JobField.architecture => U.s.architecture,
    JobField.construction => U.s.construction,
    JobField.siteManagement => U.s.siteManagement,
    JobField.sales => U.s.sales,
    JobField.propertyManagement => U.s.propertyManagement,
    JobField.design => U.s.design,
    JobField.surveying => U.s.surveying,
    JobField.finance => U.s.finance,
    JobField.legal => U.s.legal,
    JobField.marketing => U.s.marketing,
    JobField.administration => U.s.administration,
    JobField.other => U.s.other,
    JobField.driving => U.s.driving,
    JobField.vehicleRepair => U.s.vehicleRepair,
    JobField.courier => U.s.courier,
    JobField.drivingInstruction => U.s.drivingInstruction,
  };
}

extension UCompassDirectionLabel on CompassDirection {
  String get label => switch (this) {
    CompassDirection.north => U.s.north,
    CompassDirection.south => U.s.south,
    CompassDirection.east => U.s.east,
    CompassDirection.west => U.s.west,
  };
}

extension UPurchaseCostKindLabel on PurchaseCostKind {
  String get label => switch (this) {
    PurchaseCostKind.valueAddedTax => U.s.valueAddedTax,
    PurchaseCostKind.stampDuty => U.s.stampDuty,
    PurchaseCostKind.legalFee => U.s.legalFee,
    PurchaseCostKind.transferFee => U.s.transferFee,
    PurchaseCostKind.landRegistry => U.s.landRegistry,
    PurchaseCostKind.insurance => U.s.insurance,
    PurchaseCostKind.propertyTax => U.s.propertyTax,
    PurchaseCostKind.other => U.s.other,
  };
}

extension ULanguageCodeLabel on LanguageCode {
  String get label => switch (this) {
    LanguageCode.persian => U.s.persian,
    LanguageCode.english => U.s.english,
    LanguageCode.turkish => U.s.turkish,
    LanguageCode.arabic => U.s.arabic,
    LanguageCode.greek => U.s.greek,
    LanguageCode.russian => U.s.russian,
    LanguageCode.armenian => U.s.armenian,
    LanguageCode.azerbaijani => U.s.azerbaijani,
  };

  /// The ISO 639-1 code, like "fa".
  String get isoCode => switch (this) {
    LanguageCode.persian => "fa",
    LanguageCode.english => "en",
    LanguageCode.turkish => "tr",
    LanguageCode.arabic => "ar",
    LanguageCode.greek => "el",
    LanguageCode.russian => "ru",
    LanguageCode.armenian => "hy",
    LanguageCode.azerbaijani => "az",
  };
}

extension UListingInclusionLabel on ListingInclusion {
  String get label => switch (this) {
    ListingInclusion.water => U.s.water,
    ListingInclusion.electricity => U.s.electricity,
    ListingInclusion.internet => U.s.internet,
    ListingInclusion.serviceCharge => U.s.serviceCharge,
    ListingInclusion.cleaning => U.s.cleaning,
  };
}
