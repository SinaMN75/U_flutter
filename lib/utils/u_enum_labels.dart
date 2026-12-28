import "package:u/utilities.dart";

/// The names of enum values in the interface language, for the four languages of the app (titleFa and titleEn cover only Persian and English).
/// `TagCountry.cyprus.label`, `TagListing.sale.label`
extension UTagCountryLabel on TagCountry {
  String get label => switch (this) {
    TagCountry.azerbaijan => U.s.azerbaijan,
    TagCountry.armenia => U.s.armenia,
    TagCountry.cyprus => U.s.cyprus,
    TagCountry.iran => U.s.iran,
    TagCountry.unitedArabEmirates => U.s.unitedArabEmirates,
    TagCountry.turkey => U.s.turkey,
  };

  /// The two-letter code: "CY".
  String get isoCode => switch (this) {
    TagCountry.azerbaijan => "AZ",
    TagCountry.armenia => "AM",
    TagCountry.cyprus => "CY",
    TagCountry.iran => "IR",
    TagCountry.unitedArabEmirates => "AE",
    TagCountry.turkey => "TR",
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
    TagProperty.elevator => U.s.elevator,
    TagProperty.parking => U.s.parking,
    TagProperty.storage => U.s.storageRoom,
    TagProperty.terrace => U.s.terraceOrBalcony,
    TagProperty.sharedPool => U.s.sharedPool,
    TagProperty.airConditioning => U.s.airConditioning,
    TagProperty.underfloorHeating => U.s.underfloorHeating,
    TagProperty.solarPanels => U.s.solarPanels,
    TagProperty.furnished => U.s.furnished,
    TagProperty.wheelchairAccess => U.s.wheelchairAccess,
    TagProperty.seaView => U.s.seaView,
    TagProperty.garden => U.s.garden,
    TagProperty.beachfront => U.s.beachfront,
    TagProperty.privatePool => U.s.privatePool,
    TagProperty.wifi => U.s.wiFi,
    TagProperty.reception24 => U.s.receptionAroundTheClock,
    TagProperty.restaurant => U.s.restaurant,
    TagProperty.cafe => U.s.cafe,
    TagProperty.roomService => U.s.roomService,
    TagProperty.laundry => U.s.laundry,
    TagProperty.luggageStorage => U.s.luggageStorage,
    TagProperty.airportShuttle => U.s.airportShuttle,
    TagProperty.gym => U.s.gym,
    TagProperty.sauna => U.s.sauna,
    TagProperty.spa => U.s.spa,
    TagProperty.meetingRoom => U.s.meetingRoom,
    TagProperty.prayerRoom => U.s.prayerRoom,
    TagProperty.playground => U.s.playground,
    TagProperty.cctv => U.s.securityCameras,
    TagProperty.sharedKitchen => U.s.sharedKitchen,
    TagProperty.studyRoom => U.s.studyRoom,
    TagProperty.library => U.s.library,
    TagProperty.lounge => U.s.lounge,
    TagProperty.lockers => U.s.lockers,
    TagProperty.securityGuard => U.s.securityGuard,
    TagProperty.supervisor => U.s.supervisor,
    TagProperty.shuttle => U.s.shuttleService,
    TagProperty.bikeParking => U.s.bikeParking,
    TagProperty.facesNorth => U.s.north,
    TagProperty.facesSouth => U.s.south,
    TagProperty.facesEast => U.s.east,
    TagProperty.facesWest => U.s.west,
    _ => localizedTitle,
  };
}

extension UTagMaterialLabel on TagMaterial {
  String get label => switch (this) {
    TagMaterial.cement => U.s.cement,
    TagMaterial.rebar => U.s.rebar,
    TagMaterial.concreteBlock => U.s.concreteBlock,
    TagMaterial.brick => U.s.brick,
    TagMaterial.sand => U.s.sand,
    TagMaterial.gravel => U.s.gravel,
    TagMaterial.readyMixConcrete => U.s.readyMixConcrete,
    TagMaterial.tile => U.s.tiles,
    TagMaterial.timber => U.s.timber,
    TagMaterial.paint => U.s.paint,
    TagMaterial.insulation => U.s.insulation,
    TagMaterial.plaster => U.s.plaster,
    TagMaterial.steel => U.s.steel,
    TagMaterial.glass => U.s.glass,
    TagMaterial.pipe => U.s.pipes,
    TagMaterial.cable => U.s.cables,
    TagMaterial.other => U.s.other,
  };
}

extension UTagServiceCategoryLabel on TagServiceCategory {
  String get label => switch (this) {
    TagServiceCategory.renovation => U.s.renovation,
    TagServiceCategory.construction => U.s.construction,
    TagServiceCategory.architecture => U.s.architecture,
    TagServiceCategory.supervision => U.s.supervision,
    TagServiceCategory.jointVenture => U.s.jointVenture,
    TagServiceCategory.plumbing => U.s.plumbing,
    TagServiceCategory.electrical => U.s.electrical,
    TagServiceCategory.cleaning => U.s.cleaning,
    TagServiceCategory.painting => U.s.painting,
    TagServiceCategory.airConditioning => U.s.airConditioning,
    TagServiceCategory.carpentry => U.s.carpentry,
    TagServiceCategory.locksmith => U.s.locksmith,
    TagServiceCategory.gardening => U.s.gardening,
    TagServiceCategory.pestControl => U.s.pestControl,
    TagServiceCategory.moving => U.s.moving,
    TagServiceCategory.handyman => U.s.handyman,
    TagServiceCategory.materials => U.s.materials,
    TagServiceCategory.mortgage => U.s.mortgage,
    TagServiceCategory.legal => U.s.legal,
    TagServiceCategory.valuation => U.s.valuation,
    TagServiceCategory.immigration => U.s.immigration,
    TagServiceCategory.buildingManagement => U.s.buildingManagement,
    TagServiceCategory.roadside => U.s.roadsideAssistance,
    TagServiceCategory.carRepair => U.s.carRepair,
    TagServiceCategory.parts => U.s.vehicleParts,
    TagServiceCategory.tyres => U.s.tyres,
    TagServiceCategory.oilAndService => U.s.oilAndService,
    TagServiceCategory.bodyAndPaint => U.s.bodyAndPaint,
    TagServiceCategory.vehicleInspection => U.s.vehicleInspection,
    TagServiceCategory.carWash => U.s.carWash,
    TagServiceCategory.vehicleTransport => U.s.vehicleTransport,
    TagServiceCategory.vehicleTrade => U.s.vehicleTrade,
    TagServiceCategory.drivingLesson => U.s.drivingLessons,
    TagServiceCategory.autoElectrics => U.s.autoElectrics,
    TagServiceCategory.motorcycleRepair => U.s.motorcycleRepair,
    TagServiceCategory.bicycleRepair => U.s.bicycleRepair,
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
    TagJob.engineering => U.s.engineering,
    TagJob.architecture => U.s.architecture,
    TagJob.construction => U.s.construction,
    TagJob.siteManagement => U.s.siteManagement,
    TagJob.sales => U.s.sales,
    TagJob.propertyManagement => U.s.propertyManagement,
    TagJob.design => U.s.design,
    TagJob.surveying => U.s.surveying,
    TagJob.finance => U.s.finance,
    TagJob.legal => U.s.legal,
    TagJob.marketing => U.s.marketing,
    TagJob.administration => U.s.administration,
    TagJob.otherField => U.s.other,
    TagJob.driving => U.s.driving,
    TagJob.vehicleRepair => U.s.vehicleRepair,
    TagJob.courier => U.s.courier,
    TagJob.drivingInstruction => U.s.drivingInstruction,
  };
}

extension UTagLanguageLabel on TagLanguage {
  String get label => switch (this) {
    TagLanguage.persian => U.s.persian,
    TagLanguage.english => U.s.english,
    TagLanguage.turkish => U.s.turkish,
    TagLanguage.arabic => U.s.arabic,
    TagLanguage.greek => U.s.greek,
    TagLanguage.russian => U.s.russian,
    TagLanguage.armenian => U.s.armenian,
    TagLanguage.azerbaijani => U.s.azerbaijani,
  };

  /// The ISO 639-1 code, like "fa".
  String get isoCode => switch (this) {
    TagLanguage.persian => "fa",
    TagLanguage.english => "en",
    TagLanguage.turkish => "tr",
    TagLanguage.arabic => "ar",
    TagLanguage.greek => "el",
    TagLanguage.russian => "ru",
    TagLanguage.armenian => "hy",
    TagLanguage.azerbaijani => "az",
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

extension UTagInspectionLabel on TagInspection {
  String get label => switch (this) {
    TagInspection.inProgress => U.s.inProgress,
    TagInspection.finalReport => U.s.finalReport,
    TagInspection.good => U.s.good,
    TagInspection.repairFirst => U.s.repairFirst,
    TagInspection.notRecommended => U.s.notRecommended,
    TagInspection.public => U.s.public,
    TagInspection.defectCosmetic => U.s.cosmetic,
    TagInspection.defectMinor => U.s.minor,
    TagInspection.defectSerious => U.s.serious,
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

extension UTagAutomotiveServiceLabel on TagAutomotiveService {
  String get label => switch (this) {
    TagAutomotiveService.sale => U.s.buyAndSell,
    TagAutomotiveService.rental => U.s.rental,
    TagAutomotiveService.hourlyRental => U.s.hourlyRental,
    TagAutomotiveService.longRental => U.s.longRental,
    TagAutomotiveService.roadside => U.s.roadsideHelp,
    TagAutomotiveService.garage => U.s.garage,
    TagAutomotiveService.parts => U.s.parts,
    TagAutomotiveService.auction => U.s.auction,
    TagAutomotiveService.inspection => U.s.vehicleInspectionReport,
    TagAutomotiveService.drivingSchool => U.s.drivingSchool,
    TagAutomotiveService.jobs => U.s.jobs,
  };
}

extension UTagServiceLabel on TagService {
  String get label => switch (this) {
    TagService.emergency => U.s.emergencyWork,
    TagService.insured => U.s.insured,
    TagService.mobile => U.s.comesToYou,
    TagService.walkIn => U.s.withoutAnAppointment,
    TagService.womanProvider => U.s.womanProvider,
    TagService.oilChange => U.s.oilChange,
    TagService.frontBrakePads => U.s.frontBrakePads,
    TagService.rearBrakePads => U.s.rearBrakePads,
    TagService.diagnosis => U.s.diagnosis,
    TagService.battery => U.s.battery,
    TagService.airConditioning => U.s.airConditioning,
    TagService.wheelAlignment => U.s.wheelAlignment,
    TagService.tyreChange => U.s.tyreChange,
    TagService.wiperBlades => U.s.wiperBlades,
    TagService.carWash => U.s.carWash,
    TagService.jumpStart => U.s.jumpStart,
    TagService.flatTyre => U.s.flatTyre,
    TagService.tow => U.s.towing,
    TagService.fuelDelivery => U.s.fuelDelivery,
    TagService.keyInside => U.s.keyLeftInside,
    TagService.quickInspection => U.s.quickInspection,
    TagService.fullInspection => U.s.fullInspection,
    TagService.electricInspection => U.s.electricVehicleInspection,
    TagService.drivingLesson => U.s.drivingLesson,
  };
}

extension UTagDistanceUnitLabel on TagDistanceUnit {
  String get label => switch (this) {
    TagDistanceUnit.kilometer => U.s.kilometer,
    TagDistanceUnit.mile => U.s.mile,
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
    TagPlanLimit.listingsPerField => U.s.freeListingsInEachField,
    TagPlanLimit.vehicleListingsPerField => U.s.freeVehicleListingsInEachField,
    TagPlanLimit.bookingsPerMonth => U.s.bookingsAMonth,
    TagPlanLimit.quotesPerMonth => U.s.priceAnswersAMonth,
    TagPlanLimit.photosPerListing => U.s.photosOfAListing,
    TagPlanLimit.garageVehicles => U.s.vehiclesInTheGarage,
  };
}

extension UTagModuleLabel on TagModule {
  String get label => switch (this) {
    TagModule.hotel => U.s.hotel,
    TagModule.dorm => U.s.dormAndBoardingHouse,
    TagModule.staff => U.s.staffAndTasks,
    TagModule.store => U.s.store,
    TagModule.videosAndLinks => U.s.videosAndLinks,
    TagModule.quickSale => U.s.quickSaleAndStock,
    TagModule.tableMenu => U.s.menuAndTableQr,
    TagModule.followerAlerts => U.s.newItemAlertsToFollowers,
    TagModule.arModels => U.s.models3dAndAr,
    TagModule.profitReports => U.s.profitReports,
    TagModule.customPosters => U.s.customPostersAndLabels,
    TagModule.listings => U.s.listings,
    TagModule.bookings => U.s.bookings,
  };
}

extension UTagSubscriptionLabel on TagSubscription {
  String get label => switch (this) {
    TagSubscription.pending => U.s.waitingForPayment,
    TagSubscription.active => U.s.active,
    TagSubscription.replaced => U.s.replaced,
    TagSubscription.cancelled => U.s.cancelled,
    TagSubscription.pastDue => U.s.pastDue,
    TagSubscription.paidByWallet => U.s.wallet,
    TagSubscription.paidByIpg => U.s.paymentGateway,
    _ => localizedTitle,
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
    TagVehicle.airConditioning => U.s.airConditioning,
    TagVehicle.rearCamera => U.s.rearCamera,
    TagVehicle.parkingSensors => U.s.parkingSensors,
    TagVehicle.spareWheel => U.s.spareWheel,
    TagVehicle.sunroof => U.s.sunroof,
    TagVehicle.leatherSeats => U.s.leatherSeats,
    TagVehicle.heatedSeats => U.s.heatedSeats,
    TagVehicle.cruiseControl => U.s.cruiseControl,
    TagVehicle.adaptiveCruiseControl => U.s.adaptiveCruiseControl,
    TagVehicle.laneAssist => U.s.laneAssist,
    TagVehicle.blindSpotMonitor => U.s.blindSpotMonitor,
    TagVehicle.navigation => U.s.navigation,
    TagVehicle.bluetooth => U.s.bluetooth,
    TagVehicle.carPlay => U.s.carplay,
    TagVehicle.keylessEntry => U.s.keylessEntry,
    TagVehicle.alloyWheels => U.s.alloyWheels,
    TagVehicle.roofRack => U.s.roofRack,
    TagVehicle.towBar => U.s.towBar,
    TagVehicle.childSeatAnchors => U.s.childSeatAnchors,
    TagVehicle.abs => U.s.absBrakes,
    TagVehicle.airbags => U.s.airbags,
    TagVehicle.helmet => U.s.helmet,
    TagVehicle.lock => U.s.lock,
    TagVehicle.basket => U.s.basket,
    TagVehicle.historyFirstRegistration => U.s.firstRegistration,
    TagVehicle.historyService => U.s.maintenanceService,
    TagVehicle.historyRoadworthyTest => U.s.roadworthyTest,
    TagVehicle.historyInspection => U.s.vehicleInspectionReport,
    TagVehicle.historyOwnerChange => U.s.ownerChange,
    TagVehicle.historyAccident => U.s.accident,
    TagVehicle.historyRepair => U.s.repair,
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
    TagDeal.returnDoesNotFit => U.s.doesNotFit,
    TagDeal.returnBroken => U.s.itIsBroken,
    TagDeal.returnNotWanted => U.s.notWanted,
    TagDeal.returnWrongItem => U.s.wrongItem,
    TagDeal.returnAsked => U.s.returnAsked,
    TagDeal.returnAccepted => U.s.accepted,
    TagDeal.returnRefused => U.s.refused,
    TagDeal.returnReceived => U.s.receivedBack,
    TagDeal.lineNights => U.s.nights,
    TagDeal.lineCleaning => U.s.cleaning,
    TagDeal.lineServiceFee => U.s.serviceFee,
    TagDeal.lineTax => U.s.tax,
    TagDeal.lineDamageDeposit => U.s.damageDeposit,
    TagDeal.lineDiscount => U.s.discount,
    TagDeal.lineDelivery => U.s.shippingFee,
    TagDeal.lineService => U.s.service,
    TagDeal.lineItems => U.s.orderItems,
    TagDeal.lineRent => U.s.rent,
    TagDeal.lineExtraGuest => U.s.extraGuest,
    TagDeal.lineExtra => U.s.extra,
    TagDeal.lineUnlock => U.s.unlockFee,
    TagDeal.lineMinutes => U.s.minutes,
    TagDeal.linePausedMinutes => U.s.pausedMinutes,
    TagDeal.lineDistance => U.s.distance,
    TagDeal.lineSwap => U.s.vehicleInExchange,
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

extension UTagCurrencyLabel on TagCurrency {
  String get label => switch (this) {
    TagCurrency.euro => U.s.euro,
    TagCurrency.usDollar => U.s.usDollar,
    TagCurrency.britishPound => U.s.britishPound,
    TagCurrency.turkishLira => U.s.turkishLira,
    TagCurrency.iranianRial => U.s.iranianRial,
    TagCurrency.uaeDirham => U.s.uaeDirham,
    TagCurrency.armenianDram => U.s.armenianDram,
    TagCurrency.azerbaijaniManat => U.s.azerbaijaniManat,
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

extension UTagListingLabel on TagListing {
  String get label => switch (this) {
    TagListing.sale => U.s.buy,
    TagListing.rent => U.s.rent,
    TagListing.shortStay => U.s.shortStay,
    TagListing.presale => U.s.presale,
    TagListing.hiring => U.s.jobs,
    TagListing.services => U.s.services,
    TagListing.booking => U.s.booking,
    TagListing.rental => U.s.rental,
    TagListing.includesWater => U.s.water,
    TagListing.includesElectricity => U.s.electricity,
    TagListing.includesInternet => U.s.internet,
    TagListing.includesServiceCharge => U.s.serviceCharge,
    TagListing.includesCleaning => U.s.cleaning,
    TagListing.perNight => U.s.night,
    TagListing.perDay => U.s.day,
    TagListing.perMonth => U.s.month,
    TagListing.perSlot => U.s.timeSlot,
    TagListing.perMinute => U.s.minute,
    TagListing.extraCover => U.s.insuranceCover,
    TagListing.extraEquipment => U.s.equipment,
    TagListing.extraDriver => U.s.extraDriver,
    TagListing.extraDelivery => U.s.deliveryToYourPlace,
    TagListing.extraReturnElsewhere => U.s.returnElsewhere,
    TagListing.fuelFullToFull => U.s.fullToFull,
    TagListing.fuelSameToSame => U.s.sameToSame,
    TagListing.fuelIncluded => U.s.includedInThePrice,
    _ => localizedTitle,
  };
}

extension UTagUserLabel on TagUser {
  String get label => switch (this) {
    TagUser.placeHome => U.s.home,
    TagUser.placeWork => U.s.workplace,
    TagUser.placeOther => U.s.other,
    TagUser.identityPassport => U.s.passport,
    TagUser.identityCard => U.s.identityCard,
    TagUser.identityDrivingLicence => U.s.drivingLicence,
    _ => localizedTitle,
  };
}

extension UTagRegionLabel on TagRegion {
  String get label => switch (this) {
    TagRegion.costValueAddedTax => U.s.valueAddedTax,
    TagRegion.costStampDuty => U.s.stampDuty,
    TagRegion.costLegalFee => U.s.legalFee,
    TagRegion.costTransferFee => U.s.transferFee,
    TagRegion.costLandRegistry => U.s.landRegistry,
    TagRegion.costInsurance => U.s.insurance,
    TagRegion.costPropertyTax => U.s.propertyTax,
    TagRegion.costOther => U.s.other,
    _ => localizedTitle,
  };
}

extension UTagListingUnitLabel on TagListingUnit {
  String get label => switch (this) {
    TagListingUnit.facesNorth => U.s.north,
    TagListingUnit.facesSouth => U.s.south,
    TagListingUnit.facesEast => U.s.east,
    TagListingUnit.facesWest => U.s.west,
    _ => localizedTitle,
  };
}
