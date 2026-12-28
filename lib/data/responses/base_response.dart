part of "../data.dart";

class UEmptyResponse {
  UEmptyResponse({
    required this.status,
    required this.message,
  });

  factory UEmptyResponse.fromJson(String str) {
    try {
      final dynamic decoded = json.decode(str);
      if (decoded is Map<String, dynamic>) return UEmptyResponse(status: decoded["status"] ?? 0, message: decoded["message"] ?? "");
    } catch (_) {}
    return UEmptyResponse(status: 0, message: U.s.somethingWentWrong);
  }

  final int status;
  final String message;
}

class UResponse<T> {
  UResponse({
    required this.result,
    required this.status,
    required this.message,
    this.pageSize = 0,
    this.pageCount = 0,
    this.totalCount = 0,
  });

  factory UResponse.fromJson(String str, T Function(dynamic) fromMapT) {
    final Map<String, dynamic> jsonMap = json.decode(str);
    final dynamic rawResult = jsonMap["result"];
    final T? parsedResult = rawResult == null ? null : fromMapT(rawResult);
    return UResponse<T>(
      result: parsedResult,
      status: jsonMap["status"] ?? 0,
      pageSize: jsonMap["pageSize"] ?? 0,
      pageCount: jsonMap["pageCount"] ?? 0,
      totalCount: jsonMap["totalCount"] ?? 0,
      message: jsonMap["message"] ?? "",
    );
  }

  final T? result;
  final int status;
  final int pageSize;
  final int pageCount;
  final int totalCount;
  final String message;
}

class UBaseJson {
  UBaseJson({
    this.detail1,
    this.detail2,
  });

  factory UBaseJson.fromJson(String str) => UBaseJson.fromMap(json.decode(str));

  factory UBaseJson.fromMap(Map<String, dynamic> json) => UBaseJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
  );
  final String? detail1;
  final String? detail2;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
  };
}

class UKeyValueData {
  final String key;
  final String value;

  UKeyValueData({
    this.key = "",
    this.value = "",
  });

  factory UKeyValueData.fromJson(String str) => UKeyValueData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UKeyValueData.fromMap(Map<String, dynamic> json) => UKeyValueData(
    key: json["key"] ?? "",
    value: json["value"] ?? "",
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "key": key,
    "value": value,
  };
}

class UPlaceNearby {
  UPlaceNearby({this.title = "", this.distanceMeters, this.minutes});

  factory UPlaceNearby.fromMap(Map<String, dynamic> json) => UPlaceNearby(
    title: json["title"] ?? "",
    distanceMeters: json["distanceMeters"] == null ? null : (json["distanceMeters"] as num).toInt(),
    minutes: json["minutes"] == null ? null : (json["minutes"] as num).toInt(),
  );

  final String title;
  final int? distanceMeters;
  final int? minutes;

  Map<String, dynamic> toMap() => <String, dynamic>{"title": title, "distanceMeters": distanceMeters, "minutes": minutes};
}

class UPlaceFaq {
  UPlaceFaq({this.question = "", this.answer = ""});

  factory UPlaceFaq.fromMap(Map<String, dynamic> json) => UPlaceFaq(question: json["question"] ?? "", answer: json["answer"] ?? "");

  final String question;
  final String answer;

  Map<String, dynamic> toMap() => <String, dynamic>{"question": question, "answer": answer};
}

class UAnnouncement {
  const UAnnouncement({
    required this.id,
    required this.title,
    required this.text,
    required this.createdAt,
    required this.creatorId,
    this.eventAt,
    this.rsvp = false,
    this.replies = const <UAnnouncementReply>[],
  });

  final String id;
  final String title;
  final String text;
  final DateTime createdAt;
  final String creatorId;
  final DateTime? eventAt;
  final bool rsvp;
  final List<UAnnouncementReply> replies;

  factory UAnnouncement.fromMap(Map<String, dynamic> json) => UAnnouncement(
    id: json["id"],
    title: json["title"],
    text: json["text"],
    createdAt: DateTime.parse(json["createdAt"]),
    creatorId: json["creatorId"],
    eventAt: json["eventAt"] == null ? null : DateTime.parse(json["eventAt"]),
    rsvp: json["rsvp"] ?? false,
    replies: json["replies"] == null ? const <UAnnouncementReply>[] : <UAnnouncementReply>[for (final dynamic x in json["replies"]) UAnnouncementReply.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "text": text,
    "createdAt": createdAt.toIso8601String(),
    "creatorId": creatorId,
    if (eventAt != null) "eventAt": eventAt!.toIso8601String(),
    "rsvp": rsvp,
    "replies": <dynamic>[for (final UAnnouncementReply x in replies) x.toMap()],
  };
}

class UAnnouncementReply {
  const UAnnouncementReply({
    required this.userId,
    required this.answer,
    required this.at,
  });

  final String userId;
  final TagRsvpAnswer answer;
  final DateTime at;

  factory UAnnouncementReply.fromMap(Map<String, dynamic> json) => UAnnouncementReply(
    userId: json["userId"],
    answer: TagRsvpAnswer.values.fromNumericIdOrThrow(json["answer"]),
    at: DateTime.parse(json["at"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "answer": answer.number,
    "at": at.toIso8601String(),
  };
}
