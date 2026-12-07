part of "../data.dart";

class URealEstateListingReadParams {
  const URealEstateListingReadParams({this.limit = 24, this.cursor});

  final int limit;
  final String? cursor;

  factory URealEstateListingReadParams.fromMap(Map<String, Object?> map) => URealEstateListingReadParams(limit: map["limit"] as int? ?? 24, cursor: map["cursor"] as String?);

  Map<String, Object?> toMap() => <String, Object?>{"limit": limit, if (cursor != null) "cursor": cursor};
}
