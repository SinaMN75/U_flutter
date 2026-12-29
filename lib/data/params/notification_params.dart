part of "../data.dart";

/// Changes the tags of one notification by its [id], or marks every unread one as read with [allRead].
class UNotificationUpdateParams {
  const UNotificationUpdateParams({this.id, this.addTags, this.removeTags, this.allRead = false, this.automotive});

  factory UNotificationUpdateParams.fromMap(Map<String, dynamic> json) => UNotificationUpdateParams(
    id: json["id"],
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
    allRead: json["allRead"] ?? false,
    automotive: json["automotive"],
  );

  final String? id;
  final List<int>? addTags;
  final List<int>? removeTags;
  final bool allRead;

  /// With [allRead]: the same choice as in reading.
  final bool? automotive;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (id != null) "id": id,
    if (addTags != null) "addTags": addTags,
    if (removeTags != null) "removeTags": removeTags,
    if (allRead) "allRead": allRead,
    if (automotive != null) "automotive": automotive,
  };
}

class UNotificationReadParams {
  final int? pageSize;
  final int? pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final List<int>? tags;
  final List<String>? ids;
  final String? creatorId;
  final String? userId;
  final UNotificationSelectorArgs? selectorArgs;
  final int? orderBy;
  final List<TagNotification>? anyTags;
  final bool? automotive;

  UNotificationReadParams({
    required this.selectorArgs,
    this.pageSize,
    this.pageNumber,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.ids,
    this.creatorId,
    this.userId,
    this.orderBy,
    this.anyTags,
    this.automotive,
  });

  factory UNotificationReadParams.fromJson(String str) => UNotificationReadParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UNotificationReadParams.fromMap(Map<String, dynamic> json) => UNotificationReadParams(
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    ids: json["ids"] == null ? <String>[] : List<String>.from(json["ids"]!.map((dynamic x) => x)),
    creatorId: json["creatorId"],
    userId: json["userId"],
    selectorArgs: json["selectorArgs"] == null ? null : UNotificationSelectorArgs.fromMap(json["selectorArgs"]),
    orderBy: json["orderBy"],
    anyTags: json["anyTags"] == null ? null : TagNotification.values.fromNumbers(List<int>.from(json["anyTags"])),
    automotive: json["automotive"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    "toCreatedAt": toCreatedAt?.toIso8601String(),
    "tags": tags == null ? <dynamic>[] : List<dynamic>.from(tags!.map((int x) => x)),
    "ids": ids == null ? <dynamic>[] : List<dynamic>.from(ids!.map((String x) => x)),
    "creatorId": creatorId,
    "userId": userId,
    "selectorArgs": selectorArgs?.toMap(),
    "orderBy": orderBy,
    if (anyTags != null) "anyTags": anyTags!.numbers,
    if (automotive != null) "automotive": automotive,
  };
}
