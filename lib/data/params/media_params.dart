part of "../data.dart";

class UMediaCreateParams {
  UMediaCreateParams({
    required this.file,
    required this.tag1,
    this.tag2,
    this.tag3,
    this.userId,
    this.contentId,
    this.commentId,
    this.productId,
    this.blogId,
    this.title,
    this.description,
    this.creatorId,
    this.hotelId,
    this.hotelRoomId,
    this.dormId,
    this.dormRoomId,
    this.dormBedId,
    this.storeId,
    this.organizationId,
    this.listingId,
    this.unitId,
  });

  final UFileData file;
  final String? userId;
  final String? contentId;
  final String? commentId;
  final String? productId;
  final String? blogId;
  final String? title;
  final String? description;
  final int tag1;
  final int? tag2;
  final int? tag3;
  final String? creatorId;
  final String? hotelId;
  final String? hotelRoomId;
  final String? dormId;
  final String? dormRoomId;
  final String? dormBedId;
  final String? storeId;
  final String? organizationId;

  /// A listing's photo, video, 360 photo, floor plan, or document; only its editor uploads it.
  final String? listingId;

  /// A photo of one unit of a listing (room, bed, car, court, table).
  final String? unitId;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "contentId": contentId,
    "commentId": commentId,
    "productId": productId,
    "blogId": blogId,
    "title": title,
    "description": description,
    "tag1": tag1,
    "tag2": tag2,
    "tag3": tag3,
    "creatorId": creatorId,
    "hotelId": hotelId,
    "hotelRoomId": hotelRoomId,
    "dormId": dormId,
    "dormRoomId": dormRoomId,
    "dormBedId": dormBedId,
    "storeId": storeId,
    "organizationId": organizationId,
    "listingId": listingId,
    "unitId": unitId,
  };
}

class UMediaUpdateParams {
  UMediaUpdateParams({
    required this.id,
    this.addTags,
    this.removeTags,
    this.title,
    this.description,
    this.userId,
    this.contentId,
    this.commentId,
    this.productId,
    this.blogId,
    this.detail1,
    this.detail2,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.hotelId,
    this.hotelRoomId,
    this.dormId,
    this.dormRoomId,
    this.dormBedId,
    this.storeId,
    this.organizationId,
    this.rooms,
    this.links,
    this.chapters,
    this.unitId,
  });

  factory UMediaUpdateParams.fromJson(String str) => UMediaUpdateParams.fromMap(json.decode(str));

  factory UMediaUpdateParams.fromMap(Map<String, dynamic> json) => UMediaUpdateParams(
    id: json["id"],
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"].map((dynamic x) => x)),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"].map((dynamic x) => x)),
    title: json["title"],
    description: json["description"],
    userId: json["userId"],
    contentId: json["contentId"],
    commentId: json["commentId"],
    productId: json["productId"],
    blogId: json["blogId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
    addAdminUserIds: json["addAdminUserIds"] == null ? <String>[] : List<String>.from(json["addAdminUserIds"]!.map((dynamic x) => x)),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? <String>[] : List<String>.from(json["removeAdminUserIds"]!.map((dynamic x) => x)),
    hotelId: json["hotelId"],
    hotelRoomId: json["hotelRoomId"],
    dormId: json["dormId"],
    dormRoomId: json["dormRoomId"],
    dormBedId: json["dormBedId"],
    storeId: json["storeId"],
    organizationId: json["organizationId"],
    rooms: json["rooms"] == null ? null : <UMediaRoom>[for (final dynamic x in json["rooms"]) UMediaRoom.fromMap(x)],
    links: json["links"] == null ? null : <UMediaLink>[for (final dynamic x in json["links"]) UMediaLink.fromMap(x)],
    chapters: json["chapters"] == null ? null : <UMediaChapter>[for (final dynamic x in json["chapters"]) UMediaChapter.fromMap(x)],
    unitId: json["unitId"],
  );

  final String id;
  final List<int>? addTags;
  final List<int>? removeTags;
  final String? title;
  final String? description;
  final String? userId;
  final String? contentId;
  final String? commentId;
  final String? productId;
  final String? blogId;
  final String? detail1;
  final String? detail2;
  final List<int>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final String? hotelId;
  final String? hotelRoomId;
  final String? dormId;
  final String? dormRoomId;
  final String? dormBedId;
  final String? storeId;
  final String? organizationId;
  final List<UMediaRoom>? rooms;
  final List<UMediaLink>? links;
  final List<UMediaChapter>? chapters;
  final String? unitId;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "addTags": addTags == null ? null : List<dynamic>.from(addTags!.map((int x) => x)),
    "removeTags": removeTags == null ? null : List<dynamic>.from(removeTags!.map((int x) => x)),
    "title": title,
    "description": description,
    "userId": userId,
    "contentId": contentId,
    "commentId": commentId,
    "productId": productId,
    "blogId": blogId,
    "detail1": detail1,
    "detail2": detail2,
    "tags": tags == null ? <dynamic>[] : List<dynamic>.from(tags!.map((int x) => x)),
    "adminUserIds": adminUserIds == null ? <dynamic>[] : List<dynamic>.from(adminUserIds!.map((String x) => x)),
    "addAdminUserIds": addAdminUserIds == null ? <dynamic>[] : List<dynamic>.from(addAdminUserIds!.map((String x) => x)),
    "removeAdminUserIds": removeAdminUserIds == null ? <dynamic>[] : List<dynamic>.from(removeAdminUserIds!.map((String x) => x)),
    "hotelId": hotelId,
    "hotelRoomId": hotelRoomId,
    "dormId": dormId,
    "dormRoomId": dormRoomId,
    "dormBedId": dormBedId,
    "storeId": storeId,
    "organizationId": organizationId,
    if (rooms != null) "rooms": <dynamic>[for (final UMediaRoom x in rooms!) x.toMap()],
    if (links != null) "links": <dynamic>[for (final UMediaLink x in links!) x.toMap()],
    if (chapters != null) "chapters": <dynamic>[for (final UMediaChapter x in chapters!) x.toMap()],
    if (unitId != null) "unitId": unitId,
  };
}

class UMediaRoom {
  const UMediaRoom({
    required this.title,
    this.description,
    this.areaM2,
    this.widthM,
    this.lengthM,
    this.x,
    this.y,
    this.width,
    this.height,
  });

  final String title;
  final String? description;
  final double? areaM2;
  final double? widthM;
  final double? lengthM;
  final double? x;
  final double? y;
  final double? width;
  final double? height;

  factory UMediaRoom.fromMap(Map<String, dynamic> json) => UMediaRoom(
    title: json["title"],
    description: json["description"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    widthM: json["widthM"] == null ? null : (json["widthM"] as num).toDouble(),
    lengthM: json["lengthM"] == null ? null : (json["lengthM"] as num).toDouble(),
    x: json["x"] == null ? null : (json["x"] as num).toDouble(),
    y: json["y"] == null ? null : (json["y"] as num).toDouble(),
    width: json["width"] == null ? null : (json["width"] as num).toDouble(),
    height: json["height"] == null ? null : (json["height"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    if (description != null) "description": description,
    if (areaM2 != null) "areaM2": areaM2,
    if (widthM != null) "widthM": widthM,
    if (lengthM != null) "lengthM": lengthM,
    if (x != null) "x": x,
    if (y != null) "y": y,
    if (width != null) "width": width,
    if (height != null) "height": height,
  };
}

class UMediaLink {
  const UMediaLink({
    required this.mediaId,
    this.title,
    this.yaw = 0.0,
    this.pitch = 0.0,
  });

  final String mediaId;
  final String? title;
  final double yaw;
  final double pitch;

  factory UMediaLink.fromMap(Map<String, dynamic> json) => UMediaLink(
    mediaId: json["mediaId"],
    title: json["title"],
    yaw: json["yaw"] == null ? 0.0 : (json["yaw"] as num).toDouble(),
    pitch: json["pitch"] == null ? 0.0 : (json["pitch"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "mediaId": mediaId,
    if (title != null) "title": title,
    "yaw": yaw,
    "pitch": pitch,
  };
}

class UMediaChapter {
  const UMediaChapter({
    required this.title,
    this.second = 0,
  });

  final String title;
  final int second;

  factory UMediaChapter.fromMap(Map<String, dynamic> json) => UMediaChapter(
    title: json["title"],
    second: json["second"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "second": second,
  };
}
