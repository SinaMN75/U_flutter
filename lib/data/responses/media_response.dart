part of "../data.dart";

extension MediaListExtension on Iterable<UMediaResponse> {
  UMediaResponse? firstByTag(TagMedia tag) => firstWhereOrNull((UMediaResponse i) => i.tags.contains(tag.number));

  List<UMediaResponse> byTag(TagMedia tag) => where((UMediaResponse i) => i.tags.contains(tag.number)).toList();

  List<UMediaResponse> sortedForGallery() => toList()
    ..sort((UMediaResponse a, UMediaResponse b) {
      final int cover = (b.tags.contains(TagMedia.cover.number) ? 1 : 0) - (a.tags.contains(TagMedia.cover.number) ? 1 : 0);
      return cover != 0 ? cover : a.id.compareTo(b.id);
    });
}

class UMediaResponse {
  final String path;

  UMediaResponse({
    required this.id,
    required this.jsonData,
    required this.tags,
    required this.url,
    required this.path,
    this.order,
    this.alt,
    this.rooms,
    this.links,
    this.chapters,
  });

  factory UMediaResponse.fromJson(String str) => UMediaResponse.fromMap(json.decode(str));

  factory UMediaResponse.fromMap(Map<String, dynamic> json) => UMediaResponse(
    id: json["id"],
    jsonData: UBaseJson.fromMap(json["jsonData"]),
    tags: List<int>.from(json["tags"].map((dynamic x) => x)),
    url: json["url"],
    path: json["path"],
    order: json["order"] as int?,
    alt: json["alt"] as String?,
    rooms: json["rooms"] == null ? null : <UMediaRoom>[for (final dynamic x in json["rooms"]) UMediaRoom.fromMap(x)],
    links: json["links"] == null ? null : <UMediaLink>[for (final dynamic x in json["links"]) UMediaLink.fromMap(x)],
    chapters: json["chapters"] == null ? null : <UMediaChapter>[for (final dynamic x in json["chapters"]) UMediaChapter.fromMap(x)],
  );
  final String id;
  final UBaseJson jsonData;
  final List<int> tags;
  final String? url;
  final int? order;
  final String? alt;
  final List<UMediaRoom>? rooms;
  final List<UMediaLink>? links;
  final List<UMediaChapter>? chapters;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "jsonData": jsonData.toMap(),
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "url": url,
    "path": path,
    if (order != null) "order": order,
    if (alt != null) "alt": alt,
    if (rooms != null) "rooms": <dynamic>[for (final UMediaRoom x in rooms!) x.toMap()],
    if (links != null) "links": <dynamic>[for (final UMediaLink x in links!) x.toMap()],
    if (chapters != null) "chapters": <dynamic>[for (final UMediaChapter x in chapters!) x.toMap()],
  };
}
