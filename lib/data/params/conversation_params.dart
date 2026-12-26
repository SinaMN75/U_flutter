part of "../data.dart";

class UConversationCreateParams {
  const UConversationCreateParams({
    required this.tags,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.listingId,
    this.userId,
    this.dealId,
    this.buildingId,
    this.repair,
    this.mediaIds,
    this.title,
    this.text,
  });

  final List<TagConversation> tags;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String? listingId;
  final String? userId;
  final String? dealId;
  final String? buildingId;
  final URepairParams? repair;
  final List<String>? mediaIds;
  final String? title;
  final String? text;

  factory UConversationCreateParams.fromMap(Map<String, dynamic> json) => UConversationCreateParams(
    tags: TagConversation.values.fromNumbers(List<int>.from(json["tags"])),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    listingId: json["listingId"],
    userId: json["userId"],
    dealId: json["dealId"],
    buildingId: json["buildingId"],
    repair: json["repair"] == null ? null : URepairParams.fromMap(json["repair"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    title: json["title"],
    text: json["text"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (listingId != null) "listingId": listingId,
    if (userId != null) "userId": userId,
    if (dealId != null) "dealId": dealId,
    if (buildingId != null) "buildingId": buildingId,
    if (repair != null) "repair": repair!.toMap(),
    if (mediaIds != null) "mediaIds": mediaIds,
    if (title != null) "title": title,
    if (text != null) "text": text,
  };
}

class UConversationReadParams {
  const UConversationReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.listingId,
    this.query,
    this.unread = false,
    this.archived = false,
    this.support = false,
    this.dealId,
    this.buildingId,
    this.selectorArgs = const UConversationSelectorArgs(),
    this.automotive,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagConversation>? tags;
  final List<String> ids;
  final String? listingId;
  final String? query;
  final bool unread;
  final bool archived;
  final bool support;
  final String? dealId;
  final String? buildingId;
  final UConversationSelectorArgs selectorArgs;
  final bool? automotive;

  factory UConversationReadParams.fromMap(Map<String, dynamic> json) => UConversationReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagConversation.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    listingId: json["listingId"],
    query: json["query"],
    unread: json["unread"] ?? false,
    archived: json["archived"] ?? false,
    support: json["support"] ?? false,
    dealId: json["dealId"],
    buildingId: json["buildingId"],
    selectorArgs: json["selectorArgs"] == null ? const UConversationSelectorArgs() : UConversationSelectorArgs.fromMap(json["selectorArgs"]),
    automotive: json["automotive"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt!.toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt!.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    "orderBy": orderBy.number,
    if (tags != null) "tags": tags!.numbers,
    "ids": ids,
    if (listingId != null) "listingId": listingId,
    if (query != null) "query": query,
    "unread": unread,
    "archived": archived,
    "support": support,
    if (dealId != null) "dealId": dealId,
    if (buildingId != null) "buildingId": buildingId,
    "selectorArgs": selectorArgs.toMap(),
    if (automotive != null) "automotive": automotive,
  };
}

class UConversationUpdateParams {
  const UConversationUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.read = false,
    this.muted,
    this.archived,
    this.status,
    this.call,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagConversation>? addTags;
  final List<TagConversation>? removeTags;
  final List<TagConversation>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final bool read;
  final bool? muted;
  final bool? archived;
  final TagConversation? status;
  final UCallSignal? call;

  factory UConversationUpdateParams.fromMap(Map<String, dynamic> json) => UConversationUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagConversation.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagConversation.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagConversation.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    read: json["read"] ?? false,
    muted: json["muted"],
    archived: json["archived"],
    status: json["status"] == null ? null : TagConversation.values.fromNumericIdOrThrow(json["status"]),
    call: json["call"] == null ? null : UCallSignal.fromMap(json["call"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (addTags != null) "addTags": addTags!.numbers,
    if (removeTags != null) "removeTags": removeTags!.numbers,
    if (tags != null) "tags": tags!.numbers,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    "read": read,
    if (muted != null) "muted": muted,
    if (archived != null) "archived": archived,
    if (status != null) "status": status!.number,
    if (call != null) "call": call!.toMap(),
  };
}

class UMessageCreateParams {
  const UMessageCreateParams({
    required this.conversationId,
    this.text,
    this.mediaIds,
  });

  final String conversationId;
  final String? text;
  final List<String>? mediaIds;

  factory UMessageCreateParams.fromMap(Map<String, dynamic> json) => UMessageCreateParams(
    conversationId: json["conversationId"],
    text: json["text"],
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "conversationId": conversationId,
    if (text != null) "text": text,
    if (mediaIds != null) "mediaIds": mediaIds,
  };
}

class UMessageReadParams {
  const UMessageReadParams({
    required this.conversationId,
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.before,
    this.translate = true,
  });

  final String conversationId;
  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagMessage>? tags;
  final List<String> ids;
  final DateTime? before;
  final bool translate;

  factory UMessageReadParams.fromMap(Map<String, dynamic> json) => UMessageReadParams(
    conversationId: json["conversationId"],
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagMessage.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    before: json["before"] == null ? null : DateTime.parse(json["before"]),
    translate: json["translate"] ?? true,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "conversationId": conversationId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt!.toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt!.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    "orderBy": orderBy.number,
    if (tags != null) "tags": tags!.numbers,
    "ids": ids,
    if (before != null) "before": before!.toIso8601String(),
    "translate": translate,
  };
}

class UMessageUpdateParams {
  const UMessageUpdateParams({
    required this.id,
    required this.text,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
  });

  final String id;
  final String text;
  final String? detail1;
  final String? detail2;
  final List<TagMessage>? addTags;
  final List<TagMessage>? removeTags;
  final List<TagMessage>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;

  factory UMessageUpdateParams.fromMap(Map<String, dynamic> json) => UMessageUpdateParams(
    id: json["id"],
    text: json["text"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagMessage.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagMessage.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagMessage.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "text": text,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (addTags != null) "addTags": addTags!.numbers,
    if (removeTags != null) "removeTags": removeTags!.numbers,
    if (tags != null) "tags": tags!.numbers,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
  };
}

class URepairParams {
  const URepairParams({
    this.locations = const <RepairLocation>[],
    this.urgency = RepairUrgency.normal,
    this.entryAllowed = false,
  });

  final List<RepairLocation> locations;
  final RepairUrgency urgency;
  final bool entryAllowed;

  factory URepairParams.fromMap(Map<String, dynamic> json) => URepairParams(
    locations: json["locations"] == null ? const <RepairLocation>[] : RepairLocation.values.fromNumbers(List<int>.from(json["locations"])),
    urgency: json["urgency"] == null ? RepairUrgency.normal : RepairUrgency.values.fromNumericIdOrThrow(json["urgency"]),
    entryAllowed: json["entryAllowed"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "locations": locations.numbers,
    "urgency": urgency.number,
    "entryAllowed": entryAllowed,
  };
}

class UCallSignal {
  const UCallSignal({
    required this.callId,
    this.kind = CallSignalKind.offer,
    this.data,
  });

  final String callId;
  final CallSignalKind kind;
  final String? data;

  factory UCallSignal.fromMap(Map<String, dynamic> json) => UCallSignal(
    callId: json["callId"],
    kind: json["kind"] == null ? CallSignalKind.offer : CallSignalKind.values.fromNumericIdOrThrow(json["kind"]),
    data: json["data"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "callId": callId,
    "kind": kind.number,
    if (data != null) "data": data,
  };
}
