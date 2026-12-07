part of "../data.dart";

class URealEstateListingPageResponse {
  const URealEstateListingPageResponse({required this.items, this.nextCursor});

  final List<URealEstateListingCardResponse> items;
  final String? nextCursor;

  factory URealEstateListingPageResponse.fromMap(Map<String, Object?> map) => URealEstateListingPageResponse(
    items: <URealEstateListingCardResponse>[
      for (final Object? item in map["items"]! as List<Object?>) URealEstateListingCardResponse.fromMap(item! as Map<String, Object?>),
    ],
    nextCursor: map["nextCursor"] as String?,
  );

  Map<String, Object?> toMap() => <String, Object?>{
    "items": <Map<String, Object?>>[for (final URealEstateListingCardResponse item in items) item.toMap()],
    if (nextCursor != null) "nextCursor": nextCursor,
  };
}

class URealEstateListingCardResponse {
  URealEstateListingCardResponse({
    required String id,
    required this.title,
    required this.district,
    required this.price,
    required this.areaM2,
    this.cover,
  }) : id = _requireId(id);

  URealEstateListingCardResponse.fromMap(Map<String, Object?> map)
    : id = _requireId(map["id"]),
      title = map["title"]! as String,
      district = map["district"]! as String,
      price = URealEstateListingPriceResponse.fromMap(map["price"]! as Map<String, Object?>),
      areaM2 = map["areaM2"]! as num,
      cover = map["cover"] == null ? null : URealEstateListingImageResponse.fromMap(map["cover"]! as Map<String, Object?>);

  final String id;
  final String title;
  final String district;
  final URealEstateListingPriceResponse price;
  final num areaM2;
  final URealEstateListingImageResponse? cover;

  Map<String, Object?> toMap() => <String, Object?>{
    "id": id,
    "title": title,
    "district": district,
    "price": price.toMap(),
    "areaM2": areaM2,
    if (cover != null) "cover": cover!.toMap(),
  };

  static String _requireId(Object? id) {
    if (id is! String || id.trim().isEmpty) throw const FormatException("Listing ID must be a non-blank string.");
    return id;
  }
}

class URealEstateListingPriceResponse {
  const URealEstateListingPriceResponse({required this.amountMinor, required this.currency});

  URealEstateListingPriceResponse.fromMap(Map<String, Object?> map) : amountMinor = map["amountMinor"]! as int, currency = CurrencyCode.fromNumber(map["currency"]);

  final int amountMinor;
  final CurrencyCode currency;

  Map<String, Object?> toMap() => <String, Object?>{"amountMinor": amountMinor, "currency": currency.number};
}

class URealEstateListingImageResponse {
  const URealEstateListingImageResponse({required this.url, required this.alt});

  URealEstateListingImageResponse.fromMap(Map<String, Object?> map) : url = map["url"]! as String, alt = map["alt"]! as String;

  final String url;
  final String alt;

  Map<String, Object?> toMap() => <String, Object?>{"url": url, "alt": alt};
}

class URealEstateListingDetailResponse {
  URealEstateListingDetailResponse({
    required this.listing,
    required this.description,
    required List<URealEstateListingImageResponse> gallery,
    required this.bedrooms,
    required this.locationLabel,
  }) : gallery = List<URealEstateListingImageResponse>.unmodifiable(gallery);

  factory URealEstateListingDetailResponse.fromMap(Map<String, Object?> map) => URealEstateListingDetailResponse(
    listing: URealEstateListingCardResponse.fromMap(map),
    description: map["description"]! as String,
    gallery: <URealEstateListingImageResponse>[
      for (final Object? image in map["gallery"]! as List<Object?>) URealEstateListingImageResponse.fromMap(image! as Map<String, Object?>),
    ],
    bedrooms: map["bedrooms"]! as int,
    locationLabel: map["locationLabel"]! as String,
  );

  final URealEstateListingCardResponse listing;
  final String description;
  final List<URealEstateListingImageResponse> gallery;
  final int bedrooms;
  final String locationLabel;

  Map<String, Object?> toMap() => <String, Object?>{
    ...listing.toMap(),
    "description": description,
    "gallery": <Map<String, Object?>>[for (final URealEstateListingImageResponse image in gallery) image.toMap()],
    "bedrooms": bedrooms,
    "locationLabel": locationLabel,
  };
}
