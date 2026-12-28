part of "../data.dart";

class UBaseParams {
  UBaseParams();

  factory UBaseParams.fromJson(String str) => UBaseParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UBaseParams.fromMap(Map<String, dynamic> _) => UBaseParams();

  Map<String, dynamic> toMap() => <String, dynamic>{};
}

class UIdParams {
  UIdParams({
    required this.id,
    this.selectorArgs,
  });

  final String id;
  final dynamic selectorArgs;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "selectorArgs": selectorArgs?.toMap(),
  };

  factory UIdParams.fromMap(Map<String, dynamic> json) => UIdParams(
    id: json["id"],
    selectorArgs: json["selectorArgs"],
  );

  factory UIdParams.fromJson(String str) => UIdParams.fromMap(json.decode(str));
}

class UAnnouncementParams {
  const UAnnouncementParams({
    this.title = "",
    this.text = "",
    this.eventAt,
    this.rsvp = false,
  });

  final String title;
  final String text;
  final DateTime? eventAt;
  final bool rsvp;

  factory UAnnouncementParams.fromMap(Map<String, dynamic> json) => UAnnouncementParams(
    title: json["title"] ?? "",
    text: json["text"] ?? "",
    eventAt: json["eventAt"] == null ? null : DateTime.parse(json["eventAt"]),
    rsvp: json["rsvp"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "text": text,
    if (eventAt != null) "eventAt": eventAt!.toIso8601String(),
    "rsvp": rsvp,
  };
}

class UAnnouncementReplyParams {
  const UAnnouncementReplyParams({
    required this.announcementId,
    required this.answer,
  });

  final String announcementId;
  final TagRsvpAnswer answer;

  factory UAnnouncementReplyParams.fromMap(Map<String, dynamic> json) => UAnnouncementReplyParams(
    announcementId: json["announcementId"],
    answer: TagRsvpAnswer.values.fromNumericIdOrThrow(json["answer"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "announcementId": announcementId,
    "answer": answer.number,
  };
}

class UCancellationRule {
  const UCancellationRule({
    this.daysBefore = 0,
    this.refundPercent = 0,
  });

  final int daysBefore;
  final int refundPercent;

  factory UCancellationRule.fromMap(Map<String, dynamic> json) => UCancellationRule(
    daysBefore: json["daysBefore"] ?? 0,
    refundPercent: json["refundPercent"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "daysBefore": daysBefore,
    "refundPercent": refundPercent,
  };
}

class UGeoPointData {
  const UGeoPointData({
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;

  factory UGeoPointData.fromMap(Map<String, dynamic> json) => UGeoPointData(
    latitude: (json["latitude"] as num).toDouble(),
    longitude: (json["longitude"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "latitude": latitude,
    "longitude": longitude,
  };
}

class UGeoBounds {
  const UGeoBounds({
    required this.south,
    required this.west,
    required this.north,
    required this.east,
  });

  final double south;
  final double west;
  final double north;
  final double east;

  factory UGeoBounds.fromMap(Map<String, dynamic> json) => UGeoBounds(
    south: (json["south"] as num).toDouble(),
    west: (json["west"] as num).toDouble(),
    north: (json["north"] as num).toDouble(),
    east: (json["east"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "south": south,
    "west": west,
    "north": north,
    "east": east,
  };
}

class UGeoCircle {
  const UGeoCircle({
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
  });

  final double latitude;
  final double longitude;
  final int radiusMeters;

  factory UGeoCircle.fromMap(Map<String, dynamic> json) => UGeoCircle(
    latitude: (json["latitude"] as num).toDouble(),
    longitude: (json["longitude"] as num).toDouble(),
    radiusMeters: json["radiusMeters"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "latitude": latitude,
    "longitude": longitude,
    "radiusMeters": radiusMeters,
  };
}
