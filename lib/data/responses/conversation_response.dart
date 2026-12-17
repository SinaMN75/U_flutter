part of "../data.dart";

class UConversationJson {
  const UConversationJson({
    this.detail1 = "",
    this.detail2 = "",
    this.title,
    this.repair,
  });

  final String detail1;
  final String detail2;
  final String? title;
  final URepairDetails? repair;

  factory UConversationJson.fromMap(Map<String, dynamic> json) => UConversationJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    title: json["title"],
    repair: json["repair"] == null ? null : URepairDetails.fromMap(json["repair"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (title != null) "title": title,
    if (repair != null) "repair": repair!.toMap(),
  };
}

class URepairDetails {
  const URepairDetails({
    required this.urgency,
    this.locations = const <RepairLocation>[],
    this.entryAllowed = false,
  });

  final RepairUrgency urgency;
  final List<RepairLocation> locations;
  final bool entryAllowed;

  factory URepairDetails.fromMap(Map<String, dynamic> json) => URepairDetails(
    urgency: RepairUrgency.values.fromNumericIdOrThrow(json["urgency"]),
    locations: json["locations"] == null ? const <RepairLocation>[] : RepairLocation.values.fromNumbers(List<int>.from(json["locations"])),
    entryAllowed: json["entryAllowed"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "urgency": urgency.number,
    "locations": locations.numbers,
    "entryAllowed": entryAllowed,
  };
}

class UMessageTranslation {
  const UMessageTranslation({
    required this.language,
    required this.text,
  });

  final String language;
  final String text;

  factory UMessageTranslation.fromMap(Map<String, dynamic> json) => UMessageTranslation(
    language: json["language"],
    text: json["text"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "language": language,
    "text": text,
  };
}

class UConversationResponse {
  const UConversationResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.lastMessageAt,
    required this.unreadCount,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.dealId,
    this.buildingId,
    this.myTags,
    this.listingId,
    this.organizationId,
    this.members,
    this.lastMessage,
    this.listing,
  });

  final UConversationJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagConversation> tags;
  final DateTime lastMessageAt;
  final int unreadCount;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? dealId;
  final String? buildingId;
  final List<TagConversationMember>? myTags;
  final String? listingId;
  final String? organizationId;
  final List<UConversationMemberResponse>? members;
  final UMessageResponse? lastMessage;
  final UListingResponse? listing;

  factory UConversationResponse.fromMap(Map<String, dynamic> json) => UConversationResponse(
    jsonData: UConversationJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagConversation.values.fromNumbers(List<int>.from(json["tags"])),
    lastMessageAt: DateTime.parse(json["lastMessageAt"]),
    unreadCount: json["unreadCount"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    dealId: json["dealId"],
    buildingId: json["buildingId"],
    myTags: json["myTags"] == null ? null : TagConversationMember.values.fromNumbers(List<int>.from(json["myTags"])),
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    members: json["members"] == null ? null : <UConversationMemberResponse>[for (final dynamic x in json["members"]) UConversationMemberResponse.fromMap(x)],
    lastMessage: json["lastMessage"] == null ? null : UMessageResponse.fromMap(json["lastMessage"]),
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "lastMessageAt": lastMessageAt.toIso8601String(),
    "unreadCount": unreadCount,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (dealId != null) "dealId": dealId,
    if (buildingId != null) "buildingId": buildingId,
    if (myTags != null) "myTags": myTags!.numbers,
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    if (members != null) "members": <dynamic>[for (final UConversationMemberResponse x in members!) x.toMap()],
    if (lastMessage != null) "lastMessage": lastMessage!.toMap(),
    if (listing != null) "listing": listing!.toMap(),
  };
}

class UConversationMemberResponse {
  const UConversationMemberResponse({
    required this.userId,
    required this.tags,
    this.lastReadAt,
    this.user,
  });

  final String userId;
  final List<TagConversationMember> tags;
  final DateTime? lastReadAt;
  final UUserResponse? user;

  factory UConversationMemberResponse.fromMap(Map<String, dynamic> json) => UConversationMemberResponse(
    userId: json["userId"],
    tags: TagConversationMember.values.fromNumbers(List<int>.from(json["tags"])),
    lastReadAt: json["lastReadAt"] == null ? null : DateTime.parse(json["lastReadAt"]),
    user: json["user"] == null ? null : UUserResponse.fromMap(json["user"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "tags": tags.numbers,
    if (lastReadAt != null) "lastReadAt": lastReadAt!.toIso8601String(),
    if (user != null) "user": user!.toMap(),
  };
}

class UMessageResponse {
  const UMessageResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.conversationId,
    required this.text,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.language,
    this.translation,
    this.editedAt,
    this.visitId,
    this.offerId,
    this.media,
  });

  final UBaseJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagMessage> tags;
  final String conversationId;
  final String text;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? language;
  final String? translation;
  final DateTime? editedAt;
  final String? visitId;
  final String? offerId;
  final List<UMediaResponse>? media;

  factory UMessageResponse.fromMap(Map<String, dynamic> json) => UMessageResponse(
    jsonData: UBaseJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagMessage.values.fromNumbers(List<int>.from(json["tags"])),
    conversationId: json["conversationId"],
    text: json["text"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    language: json["language"],
    translation: json["translation"],
    editedAt: json["editedAt"] == null ? null : DateTime.parse(json["editedAt"]),
    visitId: json["visitId"],
    offerId: json["offerId"],
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "conversationId": conversationId,
    "text": text,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (language != null) "language": language,
    if (translation != null) "translation": translation,
    if (editedAt != null) "editedAt": editedAt!.toIso8601String(),
    if (visitId != null) "visitId": visitId,
    if (offerId != null) "offerId": offerId,
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}
