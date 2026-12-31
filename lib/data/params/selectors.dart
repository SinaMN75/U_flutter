part of "../data.dart";

class UUserSelectorArgs {
  final UMediaSelectorArgs? media;
  final UTxnSelectorArgs? txns;
  final UWalletSelectorArgs? wallet;
  final UMerchantSelectorArgs? merchant;
  final UBankAccountSelectorArgs? bankAccount;
  final USimCardSelectorArgs? simCard;
  final UOrganizationSelectorArgs? organization;
  final USubscriptionSelectorArgs? subscription;
  final bool sessions;
  final bool apps;

  const UUserSelectorArgs({
    this.media,
    this.txns,
    this.wallet,
    this.merchant,
    this.bankAccount,
    this.simCard,
    this.organization,
    this.subscription,
    this.sessions = false,
    this.apps = false,
  });

  factory UUserSelectorArgs.fromJson(String str) => UUserSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UUserSelectorArgs.fromMap(Map<String, dynamic> json) => UUserSelectorArgs(
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
    txns: json["txns"] == null ? null : UTxnSelectorArgs.fromMap(json["txns"]),
    wallet: json["wallet"] == null ? null : UWalletSelectorArgs.fromMap(json["wallet"]),
    merchant: json["merchant"] == null ? null : UMerchantSelectorArgs.fromMap(json["merchant"]),
    bankAccount: json["bankAccount"] == null ? null : UBankAccountSelectorArgs.fromMap(json["bankAccount"]),
    simCard: json["simCard"] == null ? null : USimCardSelectorArgs.fromMap(json["simCard"]),
    organization: json["organization"] == null ? null : UOrganizationSelectorArgs.fromMap(json["organization"]),
    subscription: json["subscription"] == null ? null : USubscriptionSelectorArgs.fromMap(json["subscription"]),
    sessions: json["sessions"] ?? false,
    apps: json["apps"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "media": media?.toMap(),
    "txns": txns?.toMap(),
    "wallet": wallet?.toMap(),
    "merchant": merchant?.toMap(),
    "bankAccount": bankAccount?.toMap(),
    "simCard": simCard?.toMap(),
    "organization": organization?.toMap(),
    if (subscription != null) "subscription": subscription!.toMap(),
    "sessions": sessions,
    if (apps) "apps": apps,
  };
}

class UOrganizationSelectorArgs {
  final UUserSelectorArgs? creator;

  const UOrganizationSelectorArgs({this.creator});

  factory UOrganizationSelectorArgs.fromMap(Map<String, dynamic> json) => UOrganizationSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UOrganizationSelectorArgs.fromJson(String str) => UOrganizationSelectorArgs.fromMap(json.decode(str));
}

class UParkingReportSelectorArgs {
  final UUserSelectorArgs? creator;
  final UVehicleSelectorArgs? vehicle;
  final UParkingSelectorArgs? parking;

  const UParkingReportSelectorArgs({this.creator, this.vehicle, this.parking});

  factory UParkingReportSelectorArgs.fromJson(String str) => UParkingReportSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UParkingReportSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingReportSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    vehicle: json["vehicle"] == null ? null : UVehicleSelectorArgs.fromMap(json["vehicle"]),
    parking: json["parking"] == null ? null : UParkingSelectorArgs.fromMap(json["parking"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "vehicle": vehicle?.toMap(),
    "parking": parking?.toMap(),
  };
}

class UContentSelectorArgs {
  final UUserSelectorArgs? creator;
  final UMediaSelectorArgs? media;

  const UContentSelectorArgs({this.creator, this.media});

  factory UContentSelectorArgs.fromJson(String str) => UContentSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UContentSelectorArgs.fromMap(Map<String, dynamic> json) => UContentSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "media": media?.toMap(),
  };
}

class UTerminalSelectorArgs {
  final UUserSelectorArgs? creator;
  final UMerchantSelectorArgs? merchant;
  final UTerminalBrandSelectorArgs? terminalBrand;
  final UTerminalBrokerSelectorArgs? terminalBroker;

  const UTerminalSelectorArgs({
    this.creator,
    this.merchant,
    this.terminalBrand,
    this.terminalBroker,
  });

  factory UTerminalSelectorArgs.fromJson(String str) => UTerminalSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UTerminalSelectorArgs.fromMap(Map<String, dynamic> json) => UTerminalSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    merchant: json["merchant"] == null ? null : UMerchantSelectorArgs.fromMap(json["merchant"]),
    terminalBrand: json["terminalBrand"] == null ? null : UTerminalBrandSelectorArgs.fromMap(json["terminalBrand"]),
    terminalBroker: json["terminalBroker"] == null ? null : UTerminalBrokerSelectorArgs.fromMap(json["terminalBroker"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "merchant": merchant?.toMap(),
    "terminalBrand": terminalBrand?.toMap(),
    "terminalBroker": terminalBroker?.toMap(),
  };
}

class UMerchantSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;
  final UTerminalSelectorArgs? terminal;

  const UMerchantSelectorArgs({this.creator, this.user, this.terminal});

  factory UMerchantSelectorArgs.fromJson(String str) => UMerchantSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UMerchantSelectorArgs.fromMap(Map<String, dynamic> json) => UMerchantSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
    terminal: json["terminal"] == null ? null : UTerminalSelectorArgs.fromMap(json["terminal"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
    "terminal": terminal?.toMap(),
  };
}

class UMoadiSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;

  const UMoadiSelectorArgs({this.creator, this.user});

  factory UMoadiSelectorArgs.fromJson(String str) => UMoadiSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UMoadiSelectorArgs.fromMap(Map<String, dynamic> json) => UMoadiSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
  };
}

class UWalletTxnSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? sender;
  final UUserSelectorArgs? receiver;

  const UWalletTxnSelectorArgs({this.creator, this.sender, this.receiver});

  factory UWalletTxnSelectorArgs.fromJson(String str) => UWalletTxnSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletTxnSelectorArgs.fromMap(Map<String, dynamic> json) => UWalletTxnSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    sender: json["sender"] == null ? null : UUserSelectorArgs.fromMap(json["sender"]),
    receiver: json["receiver"] == null ? null : UUserSelectorArgs.fromMap(json["receiver"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "sender": sender?.toMap(),
    "receiver": receiver?.toMap(),
  };
}

class UNotificationSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;

  const UNotificationSelectorArgs({this.creator, this.user});

  factory UNotificationSelectorArgs.fromJson(String str) => UNotificationSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UNotificationSelectorArgs.fromMap(Map<String, dynamic> json) => UNotificationSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
  };
}

class UCommentSelectorArgs {
  final UUserSelectorArgs? creator;
  final UCommentSelectorArgs? children;
  final UUserSelectorArgs? user;
  final UMediaSelectorArgs? media;

  const UCommentSelectorArgs({this.creator, this.children, this.user, this.media});

  factory UCommentSelectorArgs.fromJson(String str) => UCommentSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UCommentSelectorArgs.fromMap(Map<String, dynamic> json) => UCommentSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    children: json["children"] == null ? null : UCommentSelectorArgs.fromMap(json["children"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "children": children?.toMap(),
    "user": user?.toMap(),
    "media": media?.toMap(),
  };
}

class UTxnSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;

  const UTxnSelectorArgs({this.creator, this.user});

  factory UTxnSelectorArgs.fromJson(String str) => UTxnSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UTxnSelectorArgs.fromMap(Map<String, dynamic> json) => UTxnSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
  };
}

class UListingSelectorArgs {
  const UListingSelectorArgs({
    this.creator,
    this.property = false,
    this.region = false,
    this.stats = false,
    this.prices = false,
    this.contact = false,
    this.service = false,
    this.job = false,
    this.units = false,
    this.progress = false,
    this.rating = false,
    this.estimate = false,
    this.calendar,
    this.media,
    this.vehicle = false,
    this.inspection = false,
    this.auction = false,
  });

  final UUserSelectorArgs? creator;
  final bool property;
  final bool region;
  final bool stats;
  final bool prices;
  final bool contact;
  final bool service;
  final bool job;
  final bool units;
  final bool progress;
  final bool rating;
  final bool estimate;
  final UListingCalendarArgs? calendar;
  final UMediaSelectorArgs? media;
  final bool vehicle;
  final bool inspection;
  final bool auction;

  factory UListingSelectorArgs.fromMap(Map<String, dynamic> json) => UListingSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    property: json["property"] ?? false,
    region: json["region"] ?? false,
    stats: json["stats"] ?? false,
    prices: json["prices"] ?? false,
    contact: json["contact"] ?? false,
    service: json["service"] ?? false,
    job: json["job"] ?? false,
    units: json["units"] ?? false,
    progress: json["progress"] ?? false,
    rating: json["rating"] ?? false,
    estimate: json["estimate"] ?? false,
    calendar: json["calendar"] == null ? null : UListingCalendarArgs.fromMap(json["calendar"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
    vehicle: json["vehicle"] ?? false,
    inspection: json["inspection"] ?? false,
    auction: json["auction"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    "property": property,
    "region": region,
    "stats": stats,
    "prices": prices,
    "contact": contact,
    "service": service,
    "job": job,
    "units": units,
    "progress": progress,
    "rating": rating,
    "estimate": estimate,
    if (calendar != null) "calendar": calendar!.toMap(),
    if (media != null) "media": media!.toMap(),
    if (vehicle) "vehicle": vehicle,
    if (inspection) "inspection": inspection,
    if (auction) "auction": auction,
  };
}

class UMediaSelectorArgs {
  final UUserSelectorArgs? creator;

  const UMediaSelectorArgs({this.creator});

  factory UMediaSelectorArgs.fromMap(Map<String, dynamic> json) => UMediaSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UMediaSelectorArgs.fromJson(String str) => UMediaSelectorArgs.fromMap(json.decode(str));
}

class UParkingSelectorArgs {
  final UUserSelectorArgs? creator;

  const UParkingSelectorArgs({this.creator});

  factory UParkingSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UParkingSelectorArgs.fromJson(String str) => UParkingSelectorArgs.fromMap(json.decode(str));
}

class UVehicleSelectorArgs {
  const UVehicleSelectorArgs({
    this.creator,
    this.media,
    this.costMonths,
    this.members = false,
  });

  final UUserSelectorArgs? creator;
  final UMediaSelectorArgs? media;
  final int? costMonths;
  final bool members;

  factory UVehicleSelectorArgs.fromMap(Map<String, dynamic> json) => UVehicleSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
    costMonths: json["costMonths"],
    members: json["members"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    if (media != null) "media": media!.toMap(),
    if (costMonths != null) "costMonths": costMonths,
    "members": members,
  };

  String toJson() => json.encode(toMap());

  factory UVehicleSelectorArgs.fromJson(String str) => UVehicleSelectorArgs.fromMap(json.decode(str));
}

class UBankAccountSelectorArgs {
  final UUserSelectorArgs? creator;

  const UBankAccountSelectorArgs({this.creator});

  factory UBankAccountSelectorArgs.fromMap(Map<String, dynamic> json) => UBankAccountSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UBankAccountSelectorArgs.fromJson(String str) => UBankAccountSelectorArgs.fromMap(json.decode(str));
}

class UWalletSelectorArgs {
  final UUserSelectorArgs? creator;

  const UWalletSelectorArgs({this.creator});

  factory UWalletSelectorArgs.fromMap(Map<String, dynamic> json) => UWalletSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UWalletSelectorArgs.fromJson(String str) => UWalletSelectorArgs.fromMap(json.decode(str));
}

class USimCardSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;

  const USimCardSelectorArgs({this.creator, this.user});

  factory USimCardSelectorArgs.fromJson(String str) => USimCardSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory USimCardSelectorArgs.fromMap(Map<String, dynamic> json) => USimCardSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
  };
}

class UDormBedContractSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;
  final UDormBedSelectorArgs? bed;
  final UDormBedInvoiceSelectorArgs? invoice;

  const UDormBedContractSelectorArgs({
    this.creator,
    this.user,
    this.bed,
    this.invoice,
  });

  factory UDormBedContractSelectorArgs.fromJson(String str) => UDormBedContractSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UDormBedContractSelectorArgs.fromMap(Map<String, dynamic> json) => UDormBedContractSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
    bed: json["bed"] == null ? null : UDormBedSelectorArgs.fromMap(json["bed"]),
    invoice: json["invoice"] == null ? null : UDormBedInvoiceSelectorArgs.fromMap(json["invoice"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
    "bed": bed?.toMap(),
    "invoice": invoice?.toMap(),
  };
}

class UDormBedInvoiceSelectorArgs {
  final UDormBedContractSelectorArgs? contract;
  final UUserSelectorArgs? creator;

  const UDormBedInvoiceSelectorArgs({
    this.contract,
    this.creator,
  });

  factory UDormBedInvoiceSelectorArgs.fromJson(String str) => UDormBedInvoiceSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UDormBedInvoiceSelectorArgs.fromMap(Map<String, dynamic> json) => UDormBedInvoiceSelectorArgs(
    contract: json["contract"] == null ? null : UDormBedContractSelectorArgs.fromMap(json["contract"]),
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "contract": contract?.toMap(),
    "creator": creator?.toMap(),
  };
}

class UHotelSelectorArgs {
  final UUserSelectorArgs? creator;
  final UHotelRoomSelectorArgs? rooms;
  final UHotelReservationSelectorArgs? reservations;
  final UCommentSelectorArgs? comments;
  final UMediaSelectorArgs? media;

  const UHotelSelectorArgs({this.creator, this.rooms, this.reservations, this.comments, this.media});

  factory UHotelSelectorArgs.fromJson(String str) => UHotelSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UHotelSelectorArgs.fromMap(Map<String, dynamic> json) => UHotelSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    rooms: json["rooms"] == null ? null : UHotelRoomSelectorArgs.fromMap(json["rooms"]),
    reservations: json["reservations"] == null ? null : UHotelReservationSelectorArgs.fromMap(json["reservations"]),
    comments: json["comments"] == null ? null : UCommentSelectorArgs.fromMap(json["comments"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "rooms": rooms?.toMap(),
    "reservations": reservations?.toMap(),
    "comments": comments?.toMap(),
    "media": media?.toMap(),
  };
}

class UHotelRoomSelectorArgs {
  final UUserSelectorArgs? creator;
  final UHotelSelectorArgs? hotel;
  final UHotelReservationSelectorArgs? reservations;
  final UMediaSelectorArgs? media;

  const UHotelRoomSelectorArgs({this.creator, this.hotel, this.reservations, this.media});

  factory UHotelRoomSelectorArgs.fromJson(String str) => UHotelRoomSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UHotelRoomSelectorArgs.fromMap(Map<String, dynamic> json) => UHotelRoomSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    hotel: json["hotel"] == null ? null : UHotelSelectorArgs.fromMap(json["hotel"]),
    reservations: json["reservations"] == null ? null : UHotelReservationSelectorArgs.fromMap(json["reservations"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "hotel": hotel?.toMap(),
    "reservations": reservations?.toMap(),
    "media": media?.toMap(),
  };
}

class UHotelReservationSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;
  final UHotelRoomSelectorArgs? room;
  final UHotelSelectorArgs? hotel;
  final UHotelInvoiceSelectorArgs? invoice;

  const UHotelReservationSelectorArgs({this.creator, this.user, this.room, this.hotel, this.invoice});

  factory UHotelReservationSelectorArgs.fromJson(String str) => UHotelReservationSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UHotelReservationSelectorArgs.fromMap(Map<String, dynamic> json) => UHotelReservationSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
    room: json["room"] == null ? null : UHotelRoomSelectorArgs.fromMap(json["room"]),
    hotel: json["hotel"] == null ? null : UHotelSelectorArgs.fromMap(json["hotel"]),
    invoice: json["invoice"] == null ? null : UHotelInvoiceSelectorArgs.fromMap(json["invoice"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "user": user?.toMap(),
    "room": room?.toMap(),
    "hotel": hotel?.toMap(),
    "invoice": invoice?.toMap(),
  };
}

class UHotelInvoiceSelectorArgs {
  final UUserSelectorArgs? creator;
  final UHotelReservationSelectorArgs? reservation;

  const UHotelInvoiceSelectorArgs({this.creator, this.reservation});

  factory UHotelInvoiceSelectorArgs.fromJson(String str) => UHotelInvoiceSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UHotelInvoiceSelectorArgs.fromMap(Map<String, dynamic> json) => UHotelInvoiceSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    reservation: json["reservation"] == null ? null : UHotelReservationSelectorArgs.fromMap(json["reservation"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "reservation": reservation?.toMap(),
  };
}

class UDormSelectorArgs {
  final UUserSelectorArgs? creator;
  final UDormRoomSelectorArgs? rooms;
  final UDormBedSelectorArgs? beds;
  final UCommentSelectorArgs? comments;
  final UMediaSelectorArgs? media;

  const UDormSelectorArgs({this.creator, this.rooms, this.beds, this.comments, this.media});

  factory UDormSelectorArgs.fromJson(String str) => UDormSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UDormSelectorArgs.fromMap(Map<String, dynamic> json) => UDormSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    rooms: json["rooms"] == null ? null : UDormRoomSelectorArgs.fromMap(json["rooms"]),
    beds: json["beds"] == null ? null : UDormBedSelectorArgs.fromMap(json["beds"]),
    comments: json["comments"] == null ? null : UCommentSelectorArgs.fromMap(json["comments"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "rooms": rooms?.toMap(),
    "beds": beds?.toMap(),
    "comments": comments?.toMap(),
    "media": media?.toMap(),
  };
}

class UDormRoomSelectorArgs {
  final UUserSelectorArgs? creator;
  final UDormSelectorArgs? dorm;
  final UDormBedSelectorArgs? beds;
  final UMediaSelectorArgs? media;

  const UDormRoomSelectorArgs({this.creator, this.dorm, this.beds, this.media});

  factory UDormRoomSelectorArgs.fromJson(String str) => UDormRoomSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UDormRoomSelectorArgs.fromMap(Map<String, dynamic> json) => UDormRoomSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    dorm: json["dorm"] == null ? null : UDormSelectorArgs.fromMap(json["dorm"]),
    beds: json["beds"] == null ? null : UDormBedSelectorArgs.fromMap(json["beds"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "dorm": dorm?.toMap(),
    "beds": beds?.toMap(),
    "media": media?.toMap(),
  };
}

class UBlogSelectorArgs {
  final UUserSelectorArgs? creator;
  final UMediaSelectorArgs? media;
  final UCommentSelectorArgs? comments;
  final bool? commentsCount;
  final String? userId;
  final UBlogSelectorArgs? children;
  final bool childrenCount;
  final int childrenDebt;

  const UBlogSelectorArgs({
    this.creator,
    this.media,
    this.comments,
    this.commentsCount,
    this.userId,
    this.children,
    this.childrenCount = false,
    this.childrenDebt = 0,
  });

  factory UBlogSelectorArgs.fromJson(String str) => UBlogSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UBlogSelectorArgs.fromMap(Map<String, dynamic> json) => UBlogSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
    comments: json["comments"] == null ? null : UCommentSelectorArgs.fromMap(json["comments"]),
    commentsCount: json["commentsCount"],
    userId: json["userId"],
    children: json["children"] == null ? null : UBlogSelectorArgs.fromMap(json["children"]),
    childrenCount: json["childrenCount"] ?? false,
    childrenDebt: json["childrenDebt"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "media": media?.toMap(),
    "comments": comments?.toMap(),
    "commentsCount": commentsCount,
    "userId": userId,
    "children": children?.toMap(),
    "childrenCount": childrenCount,
    "childrenDebt": childrenDebt,
  };
}

class UDormBedSelectorArgs {
  final UUserSelectorArgs? creator;
  final UDormRoomSelectorArgs? room;
  final UMediaSelectorArgs? media;
  final UDormBedContractSelectorArgs? contract;

  const UDormBedSelectorArgs({this.creator, this.room, this.media, this.contract});

  factory UDormBedSelectorArgs.fromJson(String str) => UDormBedSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UDormBedSelectorArgs.fromMap(Map<String, dynamic> json) => UDormBedSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    room: json["room"] == null ? null : UDormRoomSelectorArgs.fromMap(json["room"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
    contract: json["contract"] == null ? null : UDormBedContractSelectorArgs.fromMap(json["contract"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "room": room?.toMap(),
    "media": media?.toMap(),
    "contract": contract?.toMap(),
  };
}

class UParkingTariffSelectorArgs {
  final UUserSelectorArgs? creator;

  const UParkingTariffSelectorArgs({this.creator});

  factory UParkingTariffSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingTariffSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UParkingTariffSelectorArgs.fromJson(String str) => UParkingTariffSelectorArgs.fromMap(json.decode(str));
}

class UParkingPlateFlagSelectorArgs {
  final UUserSelectorArgs? creator;

  const UParkingPlateFlagSelectorArgs({this.creator});

  factory UParkingPlateFlagSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingPlateFlagSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UParkingPlateFlagSelectorArgs.fromJson(String str) => UParkingPlateFlagSelectorArgs.fromMap(json.decode(str));
}

class UParkingShiftSelectorArgs {
  final UUserSelectorArgs? creator;

  const UParkingShiftSelectorArgs({this.creator});

  factory UParkingShiftSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingShiftSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UParkingShiftSelectorArgs.fromJson(String str) => UParkingShiftSelectorArgs.fromMap(json.decode(str));
}

class UTerminalBrandSelectorArgs {
  final UUserSelectorArgs? creator;

  const UTerminalBrandSelectorArgs({this.creator});

  factory UTerminalBrandSelectorArgs.fromMap(Map<String, dynamic> json) => UTerminalBrandSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UTerminalBrandSelectorArgs.fromJson(String str) => UTerminalBrandSelectorArgs.fromMap(json.decode(str));
}

class UTerminalBrokerSelectorArgs {
  final UUserSelectorArgs? creator;

  const UTerminalBrokerSelectorArgs({this.creator});

  factory UTerminalBrokerSelectorArgs.fromMap(Map<String, dynamic> json) => UTerminalBrokerSelectorArgs(creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap()};

  String toJson() => json.encode(toMap());

  factory UTerminalBrokerSelectorArgs.fromJson(String str) => UTerminalBrokerSelectorArgs.fromMap(json.decode(str));
}

class UParkingSubscriptionSelectorArgs {
  final UUserSelectorArgs? creator;
  final UVehicleSelectorArgs? vehicle;

  const UParkingSubscriptionSelectorArgs({this.creator, this.vehicle});

  factory UParkingSubscriptionSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingSubscriptionSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    vehicle: json["vehicle"] == null ? null : UVehicleSelectorArgs.fromMap(json["vehicle"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap(), "vehicle": vehicle?.toMap()};

  String toJson() => json.encode(toMap());

  factory UParkingSubscriptionSelectorArgs.fromJson(String str) => UParkingSubscriptionSelectorArgs.fromMap(json.decode(str));
}

class UParkingStaffSelectorArgs {
  final UUserSelectorArgs? creator;
  final UUserSelectorArgs? user;

  const UParkingStaffSelectorArgs({this.creator, this.user});

  factory UParkingStaffSelectorArgs.fromMap(Map<String, dynamic> json) => UParkingStaffSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{"creator": creator?.toMap(), "user": user?.toMap()};

  String toJson() => json.encode(toMap());

  factory UParkingStaffSelectorArgs.fromJson(String str) => UParkingStaffSelectorArgs.fromMap(json.decode(str));
}

class UApiLogSelectorArgs {
  final UUserSelectorArgs? creator;

  const UApiLogSelectorArgs({
    this.creator,
  });

  factory UApiLogSelectorArgs.fromJson(String str) => UApiLogSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UApiLogSelectorArgs.fromMap(Map<String, dynamic> json) => UApiLogSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
  };
}

class UGoldTxnSelectorArgs {
  final UUserSelectorArgs? user;
  final UUserSelectorArgs? creator;

  const UGoldTxnSelectorArgs({
    this.user,
    this.creator,
  });

  factory UGoldTxnSelectorArgs.fromJson(String str) => UGoldTxnSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UGoldTxnSelectorArgs.fromMap(Map<String, dynamic> json) => UGoldTxnSelectorArgs(
    user: json["user"] == null ? null : UUserSelectorArgs.fromMap(json["user"]),
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "user": user?.toMap(),
    "creator": creator?.toMap(),
  };
}

class UReportSelectorArgs {
  final UUserSelectorArgs? creator;

  const UReportSelectorArgs({this.creator});

  factory UReportSelectorArgs.fromJson(String str) => UReportSelectorArgs.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UReportSelectorArgs.fromMap(Map<String, dynamic> json) => UReportSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
  };
}

class UBuildingSelectorArgs {
  const UBuildingSelectorArgs({
    this.creator,
    this.units = false,
    this.charges,
  });

  final UUserSelectorArgs? creator;
  final bool units;
  final UBuildingChargeArgs? charges;

  factory UBuildingSelectorArgs.fromMap(Map<String, dynamic> json) => UBuildingSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    units: json["units"] ?? false,
    charges: json["charges"] == null ? null : UBuildingChargeArgs.fromMap(json["charges"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    "units": units,
    if (charges != null) "charges": charges!.toMap(),
  };
}

class UConversationSelectorArgs {
  const UConversationSelectorArgs({
    this.creator,
    this.members = false,
    this.lastMessage = false,
    this.listing,
  });

  final UUserSelectorArgs? creator;
  final bool members;
  final bool lastMessage;
  final UListingSelectorArgs? listing;

  factory UConversationSelectorArgs.fromMap(Map<String, dynamic> json) => UConversationSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    members: json["members"] ?? false,
    lastMessage: json["lastMessage"] ?? false,
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    "members": members,
    "lastMessage": lastMessage,
    if (listing != null) "listing": listing!.toMap(),
  };
}

class UDealSelectorArgs {
  const UDealSelectorArgs({
    this.creator,
    this.steps = false,
    this.people = false,
    this.unit = false,
    this.listing,
    this.media,
    this.vehicle = false,
    this.cancelQuote = false,
    this.change,
  });

  final UUserSelectorArgs? creator;
  final bool steps;
  final bool people;
  final bool unit;
  final UListingSelectorArgs? listing;
  final UMediaSelectorArgs? media;
  final bool vehicle;
  final bool cancelQuote;
  final UDealChangeArgs? change;

  factory UDealSelectorArgs.fromMap(Map<String, dynamic> json) => UDealSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    steps: json["steps"] ?? false,
    people: json["people"] ?? false,
    unit: json["unit"] ?? false,
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
    vehicle: json["vehicle"] ?? false,
    cancelQuote: json["cancelQuote"] ?? false,
    change: json["change"] == null ? null : UDealChangeArgs.fromMap(json["change"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    "steps": steps,
    "people": people,
    "unit": unit,
    if (listing != null) "listing": listing!.toMap(),
    if (media != null) "media": media!.toMap(),
    if (vehicle) "vehicle": vehicle,
    if (cancelQuote) "cancelQuote": cancelQuote,
    if (change != null) "change": change!.toMap(),
  };
}

class UJobApplicationSelectorArgs {
  const UJobApplicationSelectorArgs({
    this.creator,
    this.applicant = false,
    this.listing,
    this.media,
  });

  final UUserSelectorArgs? creator;
  final bool applicant;
  final UListingSelectorArgs? listing;
  final UMediaSelectorArgs? media;

  factory UJobApplicationSelectorArgs.fromMap(Map<String, dynamic> json) => UJobApplicationSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    applicant: json["applicant"] ?? false,
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    "applicant": applicant,
    if (listing != null) "listing": listing!.toMap(),
    if (media != null) "media": media!.toMap(),
  };
}

class UOfferSelectorArgs {
  const UOfferSelectorArgs({
    this.creator,
    this.listing,
    this.people = false,
  });

  final UUserSelectorArgs? creator;
  final UListingSelectorArgs? listing;
  final bool people;

  factory UOfferSelectorArgs.fromMap(Map<String, dynamic> json) => UOfferSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
    people: json["people"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    if (listing != null) "listing": listing!.toMap(),
    "people": people,
  };
}

class UPromotionSelectorArgs {
  const UPromotionSelectorArgs({
    this.creator,
    this.listing,
    this.media = false,
  });

  final UUserSelectorArgs? creator;
  final UListingSelectorArgs? listing;
  final bool media;

  factory UPromotionSelectorArgs.fromMap(Map<String, dynamic> json) => UPromotionSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
    media: json["media"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    if (listing != null) "listing": listing!.toMap(),
    "media": media,
  };
}

class UQuoteSelectorArgs {
  const UQuoteSelectorArgs({
    this.creator,
    this.quotes = false,
    this.organizations = false,
    this.client = false,
    this.media,
  });

  final UUserSelectorArgs? creator;
  final bool quotes;
  final bool organizations;
  final bool client;
  final UMediaSelectorArgs? media;

  factory UQuoteSelectorArgs.fromMap(Map<String, dynamic> json) => UQuoteSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    quotes: json["quotes"] ?? false,
    organizations: json["organizations"] ?? false,
    client: json["client"] ?? false,
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
    "quotes": quotes,
    "organizations": organizations,
    "client": client,
    if (media != null) "media": media!.toMap(),
  };
}

class URegionSelectorArgs {
  const URegionSelectorArgs({
    this.children = false,
    this.listings = false,
    this.stats = false,
    this.automotive = false,
  });

  final bool children;
  final bool listings;
  final bool stats;
  final bool automotive;

  factory URegionSelectorArgs.fromMap(Map<String, dynamic> json) => URegionSelectorArgs(
    children: json["children"] ?? false,
    listings: json["listings"] ?? false,
    stats: json["stats"] ?? false,
    automotive: json["automotive"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "children": children,
    "listings": listings,
    "stats": stats,
    if (automotive) "automotive": automotive,
  };
}

class USubscriptionSelectorArgs {
  const USubscriptionSelectorArgs({
    this.creator,
  });

  final UUserSelectorArgs? creator;

  factory USubscriptionSelectorArgs.fromMap(Map<String, dynamic> json) => USubscriptionSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (creator != null) "creator": creator!.toMap(),
  };
}

class UDealChangeArgs {
  const UDealChangeArgs({
    this.startAt,
    this.endAt,
    this.unitId,
  });

  final DateTime? startAt;
  final DateTime? endAt;
  final String? unitId;

  factory UDealChangeArgs.fromMap(Map<String, dynamic> json) => UDealChangeArgs(
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    unitId: json["unitId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (endAt != null) "endAt": endAt!.toIso8601String(),
    if (unitId != null) "unitId": unitId,
  };
}
