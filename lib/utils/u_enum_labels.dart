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

  /// The two-letter code: "CY".
  String get isoCode => switch (this) {
    CountryCode.azerbaijan => "AZ",
    CountryCode.armenia => "AM",
    CountryCode.cyprus => "CY",
    CountryCode.iran => "IR",
    CountryCode.unitedArabEmirates => "AE",
    CountryCode.turkey => "TR",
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

extension UVehicleFeatureLabel on VehicleFeature {
  String get label => switch (this) {
    VehicleFeature.airConditioning => U.s.airConditioning,
    VehicleFeature.rearCamera => U.s.rearCamera,
    VehicleFeature.parkingSensors => U.s.parkingSensors,
    VehicleFeature.spareWheel => U.s.spareWheel,
    VehicleFeature.sunroof => U.s.sunroof,
    VehicleFeature.leatherSeats => U.s.leatherSeats,
    VehicleFeature.heatedSeats => U.s.heatedSeats,
    VehicleFeature.cruiseControl => U.s.cruiseControl,
    VehicleFeature.adaptiveCruiseControl => U.s.adaptiveCruiseControl,
    VehicleFeature.laneAssist => U.s.laneAssist,
    VehicleFeature.blindSpotMonitor => U.s.blindSpotMonitor,
    VehicleFeature.navigation => U.s.navigation,
    VehicleFeature.bluetooth => U.s.bluetooth,
    VehicleFeature.carPlay => U.s.carplay,
    VehicleFeature.keylessEntry => U.s.keylessEntry,
    VehicleFeature.alloyWheels => U.s.alloyWheels,
    VehicleFeature.roofRack => U.s.roofRack,
    VehicleFeature.towBar => U.s.towBar,
    VehicleFeature.childSeatAnchors => U.s.childSeatAnchors,
    VehicleFeature.abs => U.s.absBrakes,
    VehicleFeature.airbags => U.s.airbags,
    VehicleFeature.helmet => U.s.helmet,
    VehicleFeature.lock => U.s.lock,
    VehicleFeature.basket => U.s.basket,
  };
}

extension UVehicleEventKindLabel on VehicleEventKind {
  String get label => switch (this) {
    VehicleEventKind.firstRegistration => U.s.firstRegistration,
    VehicleEventKind.service => U.s.maintenanceService,
    VehicleEventKind.roadworthyTest => U.s.roadworthyTest,
    VehicleEventKind.inspection => U.s.vehicleInspectionReport,
    VehicleEventKind.ownerChange => U.s.ownerChange,
    VehicleEventKind.accident => U.s.accident,
    VehicleEventKind.repair => U.s.repair,
  };
}

extension UTagVehicleRecordLabel on TagVehicleRecord {
  String get label => switch (this) {
    TagVehicleRecord.service => U.s.maintenanceService,
    TagVehicleRecord.repair => U.s.repair,
    TagVehicleRecord.tyres => U.s.tyres,
    TagVehicleRecord.fuel => U.s.fuel,
    TagVehicleRecord.charging => U.s.batteryCharging,
    TagVehicleRecord.parking => U.s.parking,
    TagVehicleRecord.wash => U.s.carWash,
    TagVehicleRecord.insurance => U.s.insurance,
    TagVehicleRecord.tax => U.s.tax,
    TagVehicleRecord.roadworthyTest => U.s.roadworthyTest,
    TagVehicleRecord.toll => U.s.toll,
    TagVehicleRecord.fine => U.s.fine,
    TagVehicleRecord.other => U.s.other,
    TagVehicleRecord.unpaid => U.s.unpaid,
    TagVehicleRecord.paid => U.s.paid,
    TagVehicleRecord.contested => U.s.contested,
  };
}

extension UTagAccidentLabel on TagAccident {
  String get label => switch (this) {
    TagAccident.open => U.s.openStatus,
    TagAccident.signed => U.s.signed,
  };
}

extension UDefectSeverityLabel on DefectSeverity {
  String get label => switch (this) {
    DefectSeverity.cosmetic => U.s.cosmetic,
    DefectSeverity.minor => U.s.minor,
    DefectSeverity.serious => U.s.serious,
  };
}

extension UTagInspectionLabel on TagInspection {
  String get label => switch (this) {
    TagInspection.inProgress => U.s.inProgress,
    TagInspection.finalReport => U.s.finalReport,
    TagInspection.good => U.s.good,
    TagInspection.repairFirst => U.s.repairFirst,
    TagInspection.notRecommended => U.s.notRecommended,
    TagInspection.public => U.s.public,
  };
}

extension UTagAuctionLabel on TagAuction {
  String get label => switch (this) {
    TagAuction.open => U.s.openStatus,
    TagAuction.sold => U.s.sold,
    TagAuction.unsold => U.s.unsold,
    TagAuction.cancelled => U.s.cancelled,
  };
}

extension UTagWalletMemberLabel on TagWalletMember {
  String get label => switch (this) {
    TagWalletMember.family => U.s.family,
    TagWalletMember.employee => U.s.employee,
    TagWalletMember.workdaysOnly => U.s.workdaysOnly,
    TagWalletMember.reasonNeeded => U.s.reasonNeeded,
  };
}

extension UBookingExtraKindLabel on BookingExtraKind {
  String get label => switch (this) {
    BookingExtraKind.cover => U.s.insuranceCover,
    BookingExtraKind.equipment => U.s.equipment,
    BookingExtraKind.extraDriver => U.s.extraDriver,
    BookingExtraKind.delivery => U.s.deliveryToYourPlace,
    BookingExtraKind.returnElsewhere => U.s.returnElsewhere,
  };
}

extension UFuelPolicyLabel on FuelPolicy {
  String get label => switch (this) {
    FuelPolicy.fullToFull => U.s.fullToFull,
    FuelPolicy.sameToSame => U.s.sameToSame,
    FuelPolicy.included => U.s.includedInThePrice,
  };
}

extension UAutomotiveServiceLabel on AutomotiveService {
  String get label => switch (this) {
    AutomotiveService.sale => U.s.buyAndSell,
    AutomotiveService.rental => U.s.rental,
    AutomotiveService.hourlyRental => U.s.hourlyRental,
    AutomotiveService.longRental => U.s.longRental,
    AutomotiveService.roadside => U.s.roadsideHelp,
    AutomotiveService.garage => U.s.garage,
    AutomotiveService.parts => U.s.parts,
    AutomotiveService.auction => U.s.auction,
    AutomotiveService.inspection => U.s.vehicleInspectionReport,
    AutomotiveService.drivingSchool => U.s.drivingSchool,
    AutomotiveService.jobs => U.s.jobs,
  };
}

extension UServiceWorkLabel on ServiceWork {
  String get label => switch (this) {
    ServiceWork.oilChange => U.s.oilChange,
    ServiceWork.frontBrakePads => U.s.frontBrakePads,
    ServiceWork.rearBrakePads => U.s.rearBrakePads,
    ServiceWork.diagnosis => U.s.diagnosis,
    ServiceWork.battery => U.s.battery,
    ServiceWork.airConditioning => U.s.airConditioning,
    ServiceWork.wheelAlignment => U.s.wheelAlignment,
    ServiceWork.tyreChange => U.s.tyreChange,
    ServiceWork.wiperBlades => U.s.wiperBlades,
    ServiceWork.carWash => U.s.carWash,
    ServiceWork.jumpStart => U.s.jumpStart,
    ServiceWork.flatTyre => U.s.flatTyre,
    ServiceWork.tow => U.s.towing,
    ServiceWork.fuelDelivery => U.s.fuelDelivery,
    ServiceWork.keyInside => U.s.keyLeftInside,
    ServiceWork.quickInspection => U.s.quickInspection,
    ServiceWork.fullInspection => U.s.fullInspection,
    ServiceWork.electricInspection => U.s.electricVehicleInspection,
    ServiceWork.drivingLesson => U.s.drivingLesson,
  };
}

extension UTagServiceLabel on TagService {
  String get label => switch (this) {
    TagService.emergency => U.s.emergencyWork,
    TagService.insured => U.s.insured,
    TagService.mobile => U.s.comesToYou,
    TagService.walkIn => U.s.withoutAnAppointment,
    TagService.womanProvider => U.s.womanProvider,
  };
}

extension UDealReturnReasonLabel on DealReturnReason {
  String get label => switch (this) {
    DealReturnReason.doesNotFit => U.s.doesNotFit,
    DealReturnReason.broken => U.s.itIsBroken,
    DealReturnReason.notWanted => U.s.notWanted,
    DealReturnReason.wrongItem => U.s.wrongItem,
  };
}

extension UDealReturnStatusLabel on DealReturnStatus {
  String get label => switch (this) {
    DealReturnStatus.asked => U.s.returnAsked,
    DealReturnStatus.accepted => U.s.accepted,
    DealReturnStatus.refused => U.s.refused,
    DealReturnStatus.received => U.s.receivedBack,
  };
}

extension UUserPlaceKindLabel on UserPlaceKind {
  String get label => switch (this) {
    UserPlaceKind.home => U.s.home,
    UserPlaceKind.work => U.s.workplace,
    UserPlaceKind.other => U.s.other,
  };
}

extension UDistanceUnitLabel on DistanceUnit {
  String get label => switch (this) {
    DistanceUnit.kilometer => U.s.kilometer,
    DistanceUnit.mile => U.s.mile,
  };
}

extension UDealLineKindLabel on DealLineKind {
  String get label => switch (this) {
    DealLineKind.nights => U.s.nights,
    DealLineKind.cleaning => U.s.cleaning,
    DealLineKind.serviceFee => U.s.serviceFee,
    DealLineKind.tax => U.s.tax,
    DealLineKind.damageDeposit => U.s.damageDeposit,
    DealLineKind.discount => U.s.discount,
    DealLineKind.delivery => U.s.shippingFee,
    DealLineKind.service => U.s.service,
    DealLineKind.items => U.s.orderItems,
    DealLineKind.rent => U.s.rent,
    DealLineKind.extraGuest => U.s.extraGuest,
    DealLineKind.extra => U.s.extra,
    DealLineKind.unlock => U.s.unlockFee,
    DealLineKind.minutes => U.s.minutes,
    DealLineKind.pausedMinutes => U.s.pausedMinutes,
    DealLineKind.distance => U.s.distance,
    DealLineKind.swap => U.s.vehicleInExchange,
  };
}

extension UTagPlanLimitLabel on TagPlanLimit {
  String get label => switch (this) {
    TagPlanLimit.places => U.s.branches,
    TagPlanLimit.rooms => U.s.hotelRooms,
    TagPlanLimit.beds => U.s.beds,
    TagPlanLimit.members => U.s.staffMembers,
    TagPlanLimit.products => U.s.products,
    TagPlanLimit.listings => U.s.listings,
    TagPlanLimit.projectListings => U.s.projectListings,
    TagPlanLimit.units => U.s.units,
    TagPlanLimit.vehicleListings => U.s.vehicleListings,
    TagPlanLimit.rescuesPerYear => U.s.rescuesPerYear,
    TagPlanLimit.rentalsWithoutDeposit => U.s.rentalsWithoutDeposit,
  };
}

extension UTagVehicleLabel on TagVehicle {
  String get label => switch (this) {
    TagVehicle.motorcycle => U.s.motorcycle,
    TagVehicle.car => U.s.car,
    TagVehicle.van => U.s.van,
    TagVehicle.truck => U.s.truck,
    TagVehicle.bus => U.s.bus,
    TagVehicle.pickup => U.s.pickupTruck,
    TagVehicle.electric => U.s.electric,
    TagVehicle.bicycle => U.s.bicycle,
    TagVehicle.electricBicycle => U.s.electricBicycle,
    TagVehicle.scooter => U.s.motorScooter,
    TagVehicle.kickScooter => U.s.kickScooter,
    TagVehicle.camper => U.s.camper,
    TagVehicle.trailer => U.s.trailer,
    TagVehicle.hatchback => U.s.hatchback,
    TagVehicle.sedan => U.s.sedan,
    TagVehicle.suv => U.s.suv,
    TagVehicle.coupe => U.s.coupe,
    TagVehicle.convertible => U.s.convertible,
    TagVehicle.estate => U.s.estateCar,
    TagVehicle.minivan => U.s.minivan,
    TagVehicle.petrol => U.s.petrol,
    TagVehicle.diesel => U.s.diesel,
    TagVehicle.hybrid => U.s.hybrid,
    TagVehicle.plugInHybrid => U.s.plugInHybrid,
    TagVehicle.fullyElectric => U.s.fullyElectric,
    TagVehicle.lpg => U.s.lpg,
    TagVehicle.cng => U.s.cng,
    TagVehicle.automatic => U.s.automaticGearbox,
    TagVehicle.manual => U.s.manualGearbox,
    TagVehicle.frontWheelDrive => U.s.frontWheelDrive,
    TagVehicle.rearWheelDrive => U.s.rearWheelDrive,
    TagVehicle.allWheelDrive => U.s.allWheelDrive,
    TagVehicle.acceptsSwap => U.s.acceptsASwap,
    TagVehicle.accidentFree => U.s.accidentFree,
    TagVehicle.oneOwner => U.s.oneOwner,
    TagVehicle.warranty => U.s.warranty,
    TagVehicle.deliversToBuyer => U.s.deliversToTheBuyer,
    TagVehicle.unlimitedMileage => U.s.unlimitedMileage,
    TagVehicle.newDrivers => U.s.newDriversWelcome,
    TagVehicle.dealerServiced => U.s.dealerServiced,
  };
}

extension UBookingPeriodLabel on BookingPeriod {
  String get label => switch (this) {
    BookingPeriod.night => U.s.night,
    BookingPeriod.day => U.s.day,
    BookingPeriod.month => U.s.month,
    BookingPeriod.slot => U.s.timeSlot,
    BookingPeriod.minute => U.s.minute,
  };
}

extension UTagOrganizationLabel on TagOrganization {
  String get label => switch (this) {
    TagOrganization.active => U.s.active,
    TagOrganization.inactive => U.s.inactive,
    TagOrganization.agent => U.s.agent,
    TagOrganization.agency => U.s.agency,
    TagOrganization.developer => U.s.developer,
    TagOrganization.contractor => U.s.contractor,
    TagOrganization.services => U.s.services,
    TagOrganization.supplier => U.s.supplier,
    TagOrganization.architect => U.s.architect,
    TagOrganization.engineer => U.s.engineer,
    TagOrganization.bank => U.s.bank,
    TagOrganization.mortgageBroker => U.s.mortgageBroker,
    TagOrganization.lawyer => U.s.lawyer,
    TagOrganization.valuer => U.s.valuer,
    TagOrganization.profileDraft => U.s.profileDraft,
    TagOrganization.profileInReview => U.s.profileInReview,
    TagOrganization.profileApproved => U.s.profileApproved,
    TagOrganization.profileRejected => U.s.profileRejected,
    TagOrganization.licenceVerified => U.s.licenceVerified,
    TagOrganization.insuranceVerified => U.s.insuranceVerified,
    TagOrganization.carRental => U.s.carRental,
    TagOrganization.garage => U.s.garage,
    TagOrganization.roadside => U.s.roadsideHelp,
    TagOrganization.dealer => U.s.carDealer,
    TagOrganization.inspector => U.s.vehicleInspector,
    TagOrganization.drivingSchool => U.s.drivingSchool,
    TagOrganization.partsSeller => U.s.partsSeller,
    _ => localizedTitle, // a mark of the server, not shown to people
  };
}

extension UTagDealLabel on TagDeal {
  String get label => switch (this) {
    TagDeal.purchase => U.s.purchase,
    TagDeal.tenancy => U.s.tenancy,
    TagDeal.works => U.s.buildingWorks,
    TagDeal.order => U.s.purchaseOrder,
    TagDeal.service => U.s.service,
    TagDeal.moving => U.s.moving,
    TagDeal.stay => U.s.stay,
    TagDeal.reservation => U.s.reservation,
    TagDeal.rental => U.s.rental,
    TagDeal.booking => U.s.booking,
    TagDeal.visit => U.s.visit,
    TagDeal.requested => U.s.requested,
    TagDeal.active => U.s.active,
    TagDeal.completed => U.s.completed,
    TagDeal.cancelled => U.s.cancelled,
    TagDeal.declined => U.s.declined,
    TagDeal.expired => U.s.expired,
    TagDeal.noShow => U.s.noShow,
    TagDeal.autoPay => U.s.automaticPayment,
    TagDeal.powerOfAttorney => U.s.powerOfAttorney,
    TagDeal.entryAllowed => U.s.entryAllowed,
    TagDeal.cancelledByProvider => U.s.cancelledByTheProvider,
    TagDeal.waitlisted => U.s.onTheWaitingList,
    TagDeal.video => U.s.videoVisit,
    TagDeal.lateCancellation => U.s.lateCancellation,
    TagDeal.checkedIn => U.s.checkedIn,
    TagDeal.returned => U.s.vehicleReturned,
    TagDeal.returnLate => U.s.returnIsLate,
    TagDeal.testDrive => U.s.testDrive,
    TagDeal.urgent => U.s.urgent,
    TagDeal.cash => U.s.cash,
    TagDeal.disputed => U.s.disputed,
    TagDeal.onHold => U.s.keptForYou,
    _ => localizedTitle, // a mark of the server, not shown to people
  };
}

extension UTagDealStepLabel on TagDealStep {
  String get label => switch (this) {
    TagDealStep.stage => U.s.stage,
    TagDealStep.payment => U.s.payment,
    TagDealStep.signature => U.s.signature,
    TagDealStep.deposit => U.s.depositPayment,
    TagDealStep.note => U.s.note,
    TagDealStep.pending => U.s.pending,
    TagDealStep.submitted => U.s.submitted,
    TagDealStep.done => U.s.done,
    TagDealStep.skipped => U.s.skipped,
    TagDealStep.held => U.s.heldByAtlas,
    TagDealStep.released => U.s.released,
    TagDealStep.refunded => U.s.refunded,
    TagDealStep.legalCheck => U.s.legalCheck,
    TagDealStep.reservationDeposit => U.s.reservationDeposit,
    TagDealStep.saleContract => U.s.saleContract,
    TagDealStep.contractRegistration => U.s.contractRegistration,
    TagDealStep.loanAndPayment => U.s.loanAndPayment,
    TagDealStep.titleTransfer => U.s.titleTransfer,
    TagDealStep.stampDuty => U.s.stampDuty,
    TagDealStep.clearanceCertificates => U.s.clearanceCertificates,
    TagDealStep.mortgageRegistration => U.s.mortgageRegistration,
    TagDealStep.transferDay => U.s.transferDay,
    TagDealStep.deedIssued => U.s.deedIssued,
    TagDealStep.tenancyContract => U.s.tenancyContract,
    TagDealStep.rentDeposit => U.s.rentDeposit,
    TagDealStep.keyHandover => U.s.keyHandover,
    TagDealStep.monthlyRent => U.s.monthlyRent,
    TagDealStep.moveOut => U.s.moveOut,
    TagDealStep.charge => U.s.extraCharge,
    TagDealStep.damage => U.s.damage,
    TagDealStep.stayPrice => U.s.stayPrice,
    TagDealStep.orderAccepted => U.s.orderAccepted,
    TagDealStep.preparing => U.s.preparingTheOrder,
    TagDealStep.inTransit => U.s.inTransit,
    TagDealStep.delivered => U.s.delivered,
    TagDealStep.leave => U.s.nightAway,
    TagDealStep.visitor => U.s.visitor,
    TagDealStep.violation => U.s.ruleViolation,
    TagDealStep.warning => U.s.warning,
    TagDealStep.inspection => U.s.roomInspection,
    TagDealStep.late => U.s.late,
    TagDealStep.vehicleInspection => U.s.vehicleInspection,
    TagDealStep.safePayment => U.s.safePayment,
    TagDealStep.auctionFee => U.s.auctionFee,
    TagDealStep.fine => U.s.fine,
    TagDealStep.toll => U.s.toll,
    TagDealStep.onTheWay => U.s.onTheWay,
    TagDealStep.arrived => U.s.arrived,
    TagDealStep.inProgress => U.s.inProgress,
    TagDealStep.ready => U.s.ready,
    TagDealStep.vehicleReceived => U.s.vehicleReceived,
    TagDealStep.needsApproval => U.s.needsYourApproval,
    TagDealStep.approved => U.s.approved,
    TagDealStep.contested => U.s.contested,
    _ => localizedTitle, // a mark of the server, not shown to people
  };
}

extension UCurrencyCodeLabel on CurrencyCode {
  String get label => switch (this) {
    CurrencyCode.euro => U.s.euro,
    CurrencyCode.usDollar => U.s.usDollar,
    CurrencyCode.britishPound => U.s.britishPound,
    CurrencyCode.turkishLira => U.s.turkishLira,
    CurrencyCode.iranianRial => U.s.iranianRial,
    CurrencyCode.uaeDirham => U.s.uaeDirham,
    CurrencyCode.armenianDram => U.s.armenianDram,
    CurrencyCode.azerbaijaniManat => U.s.azerbaijaniManat,
  };
}

extension UIdentityDocumentKindLabel on IdentityDocumentKind {
  String get label => switch (this) {
    IdentityDocumentKind.passport => U.s.passport,
    IdentityDocumentKind.identityCard => U.s.identityCard,
    IdentityDocumentKind.drivingLicence => U.s.drivingLicence,
  };
}

extension UTagJobApplicationLabel on TagJobApplication {
  String get label => switch (this) {
    TagJobApplication.newValue => U.s.sentStillNew,
    TagJobApplication.reviewing => U.s.reviewing,
    TagJobApplication.interview => U.s.interview,
    TagJobApplication.offered => U.s.offered,
    TagJobApplication.rejected => U.s.rejected,
    TagJobApplication.withdrawn => U.s.withdrawn,
    TagJobApplication.hired => U.s.hired,
    TagJobApplication.workPermit => U.s.hasAWorkPermit,
  };
}

extension UTagReportLabel on TagReport {
  String get label => switch (this) {
    TagReport.wrongPrice => U.s.wrongPrice,
    TagReport.wrongAddress => U.s.wrongAddress,
    TagReport.inappropriate => U.s.inappropriateContent,
    TagReport.fake => U.s.fakeOrMisleading,
    TagReport.other => U.s.other,
    TagReport.soldOrRented => U.s.soldOrRented,
    TagReport.unrelatedPhotos => U.s.unrelatedPhotos,
    TagReport.duplicate => U.s.duplicate,
    TagReport.scam => U.s.scam,
    TagReport.noResponse => U.s.noResponse,
    _ => localizedTitle, // what the report is about and how it stands, not a reason
  };
}
