part of "../data.dart";

/// A call of [_Lodging] the server refused, or that never reached it.
class _Refused implements Exception {
  const _Refused(this.response, this.exception);

  final UEmptyResponse? response;
  final String? exception;
}

/// Hotels and dorms over the shared booking system of the server: a hotel is a short-stay listing whose units are its room types, a dorm is a rent listing whose units are
/// rooms with beds, meals, and washing machines, and every reservation, contract, application, and meal booking is a deal. [UHotelService] and [UDormService] answer from here.
abstract final class _Lodging {
  static const TagCurrency _currency = TagCurrency.iranianRial;
  static const List<TagProperty> _dormKind = <TagProperty>[TagProperty.dorm];

  /// The listing of each unit and the deal of each step seen so far; the server asks for both.
  static final Map<String, String> _listingOf = <String, String>{};
  static final Map<String, String> _dealOf = <String, String>{};
  static List<URegionResponse>? _cities;

  // ---------- Calls ----------

  static Future<(T?, E?, String?)> run<T, E>(Future<T> Function() call, Function(T r)? onOk, Function(E e)? onError, Function(String e)? onException) async {
    try {
      final T r = await call();
      onOk?.call(r);
      return (r, null, null);
    } on _Refused catch (e) {
      final UEmptyResponse? refused = e.response;
      if (refused != null) {
        final E error = (refused is E ? refused : UResponse<dynamic>(result: null, status: refused.status, message: refused.message)) as E;
        onError?.call(error);
        return (null, error, null);
      }
      final String text = e.exception ?? U.s.somethingWentWrong;
      onException?.call(text);
      return (null, null, text);
    }
  }

  static T _ok<T>((T?, UEmptyResponse?, String?) r) => r.$1 ?? (throw _Refused(r.$2, r.$3));

  static UEmptyResponse get _done => UEmptyResponse(status: 200, message: "");

  static Never _missing() => throw _Refused(UEmptyResponse(status: 404, message: U.s.errorReadingData), null);

  static UResponse<T> _of<T>(T result, {int? count}) => UResponse<T>(result: result, status: 200, message: "", totalCount: count ?? (result is List ? result.length : 0));

  static UResponse<List<T>> _page<T>(List<T> all, int? size, int? number) {
    final int take = size ?? 100;
    return UResponse<List<T>>(
      result: all.skip(((number ?? 1) - 1) * take).take(take).toList(),
      status: 200,
      message: "",
      pageSize: take,
      pageCount: (all.length / take).ceil(),
      totalCount: all.length,
    );
  }

  static bool get _signedIn => ULocalStorage.getToken().isNotNullOrEmpty();

  static String? get _me {
    try {
      return U.user.id;
    } catch (_) {
      return null;
    }
  }

  // ---------- Values ----------

  /// The day a server time stands for; bookings by the night start and end at the UTC start of their day.
  static DateTime _day(DateTime d) {
    final DateTime u = d.toUtc();
    return DateTime(u.year, u.month, u.day);
  }

  static DateTime _utc(DateTime d) => DateTime.utc(d.year, d.month, d.day);

  static int? _minute(String? clock) {
    final List<int?> parts = (clock ?? "").toLatinNumber().split(":").map(int.tryParse).toList();
    return parts.length < 2 || parts[0] == null || parts[1] == null ? null : (parts[0]! * 60 + parts[1]!).clamp(0, 1440);
  }

  static String? _clock(int? minute) => minute == null ? null : "${(minute ~/ 60).toString().padLeft(2, "0")}:${(minute % 60).toString().padLeft(2, "0")}";

  static String _code(String prefix) => "$prefix${DateTime.now().microsecondsSinceEpoch.toRadixString(36).substring(3)}";

  /// The value of [to] with the same name as each tag of [numbers] among [from].
  static List<T> _named<T extends Enum, S extends Enum>(List<S> from, int Function(S) number, List<int> numbers, List<T> to, [Map<String, String> other = const <String, String>{}]) => <T>[
    for (final S s in from)
      if (numbers.contains(number(s))) ?to.where((T t) => t.name == (other[s.name] ?? s.name)).firstOrNull,
  ];

  static List<int> _change(List<int> now, List<int>? tags, List<int>? add, List<int>? remove) => <int>{...(tags ?? now).where((int t) => !(remove ?? <int>[]).contains(t)), ...?add}.toList();

  static Future<String?> _regionOf(String? cityCode) async {
    final String? city = cityCode == null || cityCode.isEmpty ? null : UCountries.infoByCode(cityCode).city?.nameFa;
    if (city == null) return null;
    _cities ??= (await UServices.region.read(p: const URegionReadParams(country: TagCountry.iran, pageSize: 200))).$1?.result;
    return _cities?.where((URegionResponse r) => r.parentId != null && r.jsonData.titles.any((URegionTitle t) => t.title == city)).firstOrNull?.id;
  }

  static String _cityCodeOf(UListingResponse l) {
    final String? kept = l.jsonData.place?.cityCode;
    if (kept != null) return kept;
    final Iterable<String> names = l.region?.jsonData.titles.map((URegionTitle t) => t.title) ?? <String>[];
    for (final UProvince p in UCountries.iran().provinces) {
      for (final UCity c in p.cities) {
        if (names.contains(c.nameFa)) return c.code;
      }
    }
    // A city that is not in the list, like an island, is shown by its own name.
    return _regionTitle(l) ?? "";
  }

  /// The city in the language of the app, for a place without an address or a city code.
  static String? _regionTitle(UListingResponse l) => l.region?.jsonData.titles.where((URegionTitle t) => t.language?.isoCode == UApp.locale()).firstOrNull?.title ?? l.region?.title;

  // ---------- Listings ----------

  static Future<UResponse<List<UListingResponse>>> _listings({
    required bool manage,
    List<String> ids = const <String>[],
    TagListing? transaction,
    List<TagProperty>? kinds,
    List<TagProperty>? features,
    List<TagListing>? tags,
    double? min,
    double? max,
    String? organizationId,
    String? query,
    String? regionId,
    int? size,
    int? page,
    UBookingFilter? booking,
    UListingCalendarArgs? calendar,
    bool media = false,
  }) async {
    final UResponse<List<UListingResponse>> r = _ok(
      await UServices.listing.read(
        p: UListingReadParams(
          ids: ids,
          publishedOnly: !manage,
          organizationId: organizationId,
          pageSize: size ?? 100,
          pageNumber: page ?? 1,
          filter: UListingFilter(
            currency: ids.isEmpty ? _currency : null,
            query: query.nullIfEmpty(),
            regionId: regionId,
            tags: transaction == null && tags.isNullOrEmpty() ? null : <TagListing>[?transaction, ...?tags],
            minAmountMinor: min?.round(),
            maxAmountMinor: max?.round(),
            property: kinds.isNullOrEmpty() && features.isNullOrEmpty() ? null : UPropertyFilter(tags: <TagProperty>[...?kinds, ...?features]),
            booking: booking,
          ),
          selectorArgs: UListingSelectorArgs(property: true, region: true, units: true, rating: !manage, calendar: calendar, media: media ? const UMediaSelectorArgs() : null),
        ),
      ),
    );
    for (final UListingResponse l in r.result ?? <UListingResponse>[]) {
      for (final UListingUnitResponse u in l.units ?? <UListingUnitResponse>[]) {
        _listingOf[u.id] = l.id;
      }
    }
    return r;
  }

  /// One listing: as its manager when the caller manages it, or as everyone sees it.
  static Future<UListingResponse> _listing(String id, {bool media = true, UListingCalendarArgs? calendar, UBookingFilter? booking}) async {
    if (_signedIn) {
      final UListingResponse? mine = (await _listings(manage: true, ids: <String>[id], media: media, calendar: calendar, booking: booking)).result?.firstOrNull;
      if (mine != null) return mine;
    }
    return (await _listings(manage: false, ids: <String>[id], media: media, calendar: calendar, booking: booking)).result?.firstOrNull ?? _missing();
  }

  static Future<String> _listingOfUnit(String unitId) async {
    if (!_listingOf.containsKey(unitId)) {
      for (final TagListing t in <TagListing>[TagListing.shortStay, TagListing.rent]) {
        if (_signedIn) await _listings(manage: true, transaction: t, size: 200);
        await _listings(manage: false, transaction: t, size: 200);
      }
    }
    return _listingOf[unitId] ?? _missing();
  }

  static Future<UListingUnitResponse> _unit(String id) async => (await _listing(await _listingOfUnit(id))).units?.where((UListingUnitResponse u) => u.id == id).firstOrNull ?? _missing();

  static Future<UEmptyResponse> _update(UListingUpdateParams p) async => _ok(await UServices.listing.update(p: p));

  /// The price a place is listed at is the one of its cheapest room or bed.
  static Future<void> _listPrice(String listingId) async {
    final UListingResponse l = await _listing(listingId, media: false);
    final Iterable<int> prices = (l.units ?? <UListingUnitResponse>[])
        .where((UListingUnitResponse u) => _isRoom(u) || _isBed(u))
        .map((UListingUnitResponse u) => u.amountMinor)
        .nonNulls
        .where((int x) => x > 0);
    if (prices.isEmpty) return;
    final int lowest = prices.reduce((int a, int b) => a < b ? a : b);
    if (lowest != l.amountMinor) await _update(UListingUpdateParams(id: listingId, amountMinor: lowest));
  }

  static Future<UResponse<String>> _saveUnit(String listingId, UListingUnitParams unit) async {
    await _update(UListingUpdateParams(id: listingId, units: <UListingUnitParams>[unit]));
    final UListingResponse l = await _listing(listingId, media: false);
    await _listPrice(listingId);
    return _of(unit.id ?? l.units!.firstWhere((UListingUnitResponse u) => u.code == unit.code).id);
  }

  static Future<UEmptyResponse> _removeUnits(List<String> ids) async {
    final String listingId = await _listingOfUnit(ids.first);
    final UEmptyResponse r = await _update(UListingUpdateParams(id: listingId, removeUnitIds: ids));
    await _listPrice(listingId);
    return r;
  }

  /// The review a place waits for, passed, or did not pass (4xx), and whether it is shown (2xx).
  static List<int> _state(UListingResponse l) {
    final TagListing status = l.tags.where(TagListing.statuses.contains).firstOrNull ?? TagListing.draft;
    return <int>[
      if (status == TagListing.published) TagHotel.active.number else TagHotel.inactive.number,
      switch (status) {
        TagListing.draft => TagHotel.notSent.number,
        TagListing.inReview => TagHotel.pendingApproval.number,
        TagListing.changesRequired || TagListing.suspended => TagHotel.rejected.number,
        _ => TagHotel.approved.number,
      },
    ];
  }

  /// The status a change of those tags asks for, or null.
  static TagListing? _statusFor(List<int> now, List<int> wanted) {
    final bool wasApproved = now.contains(TagHotel.approved.number);
    final bool wasActive = now.contains(TagHotel.active.number);
    if (wanted.contains(TagHotel.rejected.number) && !now.contains(TagHotel.rejected.number)) return TagListing.changesRequired;
    if (wanted.contains(TagHotel.approved.number) && !wasApproved) return TagListing.published;
    if (!wasApproved) return wanted.contains(TagHotel.pendingApproval.number) && !now.contains(TagHotel.pendingApproval.number) ? TagListing.inReview : null;
    if (wasActive && wanted.contains(TagHotel.inactive.number)) return TagListing.paused;
    return !wasActive && wanted.contains(TagHotel.active.number) ? TagListing.published : null;
  }

  static const Map<String, String> _hotelFeatures = <String, String>{"pool": "sharedPool", "wheelchair": "wheelchairAccess"};
  static const Map<String, String> _hotelKinds = <String, String>{"boutique": "boutiqueHotel"};
  static const Map<String, String> _dormFeatures = <String, String>{"bikeParking": "bikeParking"};

  static List<TagListing> _hotelOptions(List<int> tags) => _named(TagHotel.policies, (TagHotel t) => t.number, tags, TagListing.options);

  static List<TagProperty> _hotelFeaturesOf(List<int> tags) => _named(TagHotel.amenities, (TagHotel t) => t.number, tags, TagProperty.features, _hotelFeatures);

  /// What the server has no field of its own for: the extra bed and the meals a hotel includes.
  static List<int> _hotelExtras(List<int> tags) => tags.where((int t) => t == TagHotel.featured.number || t == TagHotel.extraBedAvailable.number || TagHotel.mealPlans.numbers.contains(t)).toList();

  static List<int> _dormExtras(List<int> tags) => tags.where((int t) => t == TagDorm.featured.number || <TagDorm>[...TagDorm.residents, ...TagDorm.mealServices, ...TagDorm.includedInRent].numbers.contains(t)).toList();

  static List<TagProperty> _hotelKind(List<int> tags) {
    final List<TagProperty> kind = _named(TagHotel.types, (TagHotel t) => t.number, tags, TagProperty.kinds, _hotelKinds);
    return <TagProperty>[kind.firstOrNull ?? TagProperty.hotel];
  }

  static List<TagProperty> _dormTags(List<int> tags) => <TagProperty>[
    TagProperty.dorm,
    if (tags.contains(TagDorm.girls.number)) TagProperty.womenOnly,
    if (tags.contains(TagDorm.boys.number)) TagProperty.menOnly,
    if (<TagDorm>[TagDorm.bachelor, TagDorm.master, TagDorm.phd].numbers.any(tags.contains)) TagProperty.students,
    if (tags.contains(TagDorm.staff.number)) TagProperty.staff,
  ];

  static List<TagProperty> _dormFeaturesOf(List<int> tags) => _named(
    TagDorm.amenities,
    (TagDorm t) => t.number,
    tags,
    TagProperty.features,
    _dormFeatures,
  );

  static List<TagListing> _included(List<int> tags) => <TagListing>[
    if (tags.contains(TagDorm.internetIncluded.number)) TagListing.includesInternet,
    if (tags.contains(TagDorm.utilitiesIncluded.number)) ...<TagListing>[TagListing.includesWater, TagListing.includesElectricity],
    if (tags.contains(TagDorm.cleaningIncluded.number)) TagListing.includesCleaning,
  ];

  static List<UCancellationRule> _cancellation(int? freeHours, int? penaltyNights) => <UCancellationRule>[
    UCancellationRule(daysBefore: ((freeHours ?? 24) / 24).ceil(), refundPercent: 100),
    if ((penaltyNights ?? 1) == 1) const UCancellationRule(refundPercent: 50),
  ];

  static UBookingRules _hotelRules(UBookingRules? now, {String? checkIn, String? checkOut, int? freeHours, int? penaltyNights}) => UBookingRules.fromMap(<String, dynamic>{
    ...?now?.toMap(),
    "period": TagListing.perNight.number,
    "checkInMinute": _minute(checkIn) ?? now?.checkInMinute,
    "checkOutMinute": _minute(checkOut) ?? now?.checkOutMinute,
    if (now == null || freeHours != null || penaltyNights != null) "cancellation": _cancellation(freeHours, penaltyNights).map((UCancellationRule x) => x.toMap()).toList(),
  });

  // ---------- Hotels ----------

  static UHotelResponse _hotel(UListingResponse l, {bool rooms = true}) {
    final UPlaceInfo? place = l.jsonData.place;
    final UBookingRules? rules = l.jsonData.booking;
    final List<UCancellationRule> cancellation = rules?.cancellation ?? <UCancellationRule>[];
    final int freeDays = cancellation.where((UCancellationRule x) => x.refundPercent == 100).map((UCancellationRule x) => x.daysBefore).fold(1000, (int a, int b) => a < b ? a : b);
    final List<UListingUnitResponse> units = (l.units ?? <UListingUnitResponse>[]).where(_isRoom).toList();
    return UHotelResponse(
      id: l.id,
      createdAt: l.createdAt,
      title: l.title,
      cityCode: _cityCodeOf(l),
      creatorId: l.creatorId,
      organizationId: l.organizationId,
      adminUserIds: l.adminUserIds,
      stars: l.property?.jsonData.stars ?? 0,
      address: place?.address ?? l.jsonData.address ?? _Lodging._regionTitle(l),
      phoneNumber: place?.phoneNumber,
      email: place?.email,
      averageScore: l.rating?.average ?? 0,
      commentCount: l.rating?.count ?? 0,
      minPricePerNight: l.amountMinor?.toDouble(),
      roomCount: units.fold(0, (int a, UListingUnitResponse u) => a + u.quantity),
      media: l.media,
      tags: <int>[
        ..._named(TagProperty.kinds, (TagProperty t) => t.number, l.property?.tags.numbers ?? <int>[], TagHotel.values, <String, String>{"boutiqueHotel": "boutique"}).numbers,
        ..._state(l),
        ..._named(TagListing.options, (TagListing t) => t.number, l.tags.numbers, TagHotel.values).numbers,
        ..._named(TagProperty.features, (TagProperty t) => t.number, l.property?.features.numbers ?? <int>[], TagHotel.values, <String, String>{
          "sharedPool": "pool",
          "wheelchairAccess": "wheelchair",
        }).numbers,
        ...?place?.options,
      ],
      jsonData: UHotelJson(
        detail1: l.jsonData.detail1,
        detail2: l.jsonData.detail2,
        description: l.jsonData.description,
        policies: place?.policies,
        checkInTime: _clock(rules?.checkInMinute),
        checkOutTime: _clock(rules?.checkOutMinute),
        highlights: place?.highlights ?? <String>[],
        rules: l.jsonData.rules,
        howToGetThere: place?.howToGetThere,
        nearby: l.property?.jsonData.nearby ?? <UPlaceNearby>[],
        faqs: l.jsonData.faqs,
        website: place?.website,
        whatsapp: place?.whatsapp,
        instagram: place?.instagram,
        telegram: place?.telegram,
        latitude: l.latitude,
        longitude: l.longitude,
        cancellationFreeHours: freeDays == 1000 ? 0 : freeDays * 24,
        cancellationPenaltyNights: freeDays == 0 ? 0 : (cancellation.any((UCancellationRule x) => x.refundPercent > 0 && x.refundPercent < 100) ? 1 : 2),
        lastAuditDate: place?.lastAuditAt,
      ),
      rooms: !rooms ? null : <UHotelRoomResponse>[for (final UListingUnitResponse u in units) _hotelRoom(u, l.id, _hotel(l, rooms: false))],
    );
  }

  static Future<UResponse<String>> createHotel(UHotelCreateParams p) async => _ok(
    await UServices.listing.create(
      p: UListingCreateParams(
        tags: <TagListing>[TagListing.property, TagListing.shortStay, TagListing.byOwner, ..._hotelOptions(p.tags)],
        country: TagCountry.iran,
        currency: _currency,
        id: p.id,
        detail1: p.detail1 ?? "",
        detail2: p.detail2 ?? "",
        adminUserIds: p.adminUserIds,
        organizationId: p.organizationId,
        title: p.title,
        description: p.description,
        regionId: await _regionOf(p.cityCode),
        latitude: p.latitude,
        longitude: p.longitude,
        address: p.address,
        faqs: p.faqs,
        rules: p.rules,
        booking: _hotelRules(null, checkIn: p.checkInTime, checkOut: p.checkOutTime, freeHours: p.cancellationFreeHours, penaltyNights: p.cancellationPenaltyNights),
        property: UPropertyParams(tags: <TagProperty>[..._hotelKind(p.tags), ..._hotelFeaturesOf(p.tags)], nearby: p.nearby, stars: p.stars == 0 ? null : p.stars),
        place: UPlaceInfo(
          address: p.address,
          cityCode: p.cityCode.nullIfEmpty(),
          phoneNumber: p.phoneNumber.nullIfEmpty(),
          email: p.email.nullIfEmpty(),
          website: p.website.nullIfEmpty(),
          whatsapp: p.whatsapp.nullIfEmpty(),
          instagram: p.instagram.nullIfEmpty(),
          telegram: p.telegram.nullIfEmpty(),
          policies: p.policies.nullIfEmpty(),
          howToGetThere: p.howToGetThere.nullIfEmpty(),
          highlights: p.highlights ?? <String>[],
          options: _hotelExtras(p.tags),
        ),
      ),
    ),
  );

  static Future<UEmptyResponse> updateHotel(UHotelUpdateParams p) async {
    final UListingResponse l = await _listing(p.id, media: false);
    final List<int> now = _hotel(l, rooms: false).tags;
    final List<int> tags = _change(now, p.tags, p.addTags, p.removeTags);
    final List<TagListing> had = l.tags.where((TagListing t) => _hotelOptions(TagHotel.values.numbers).contains(t)).toList();
    final List<TagListing> want = _hotelOptions(tags);
    final TagListing? status = _statusFor(now, tags);
    final bool facts = p.tags != null || p.addTags != null || p.removeTags != null;
    final UPlaceInfo? place = l.jsonData.place;
    // A reviewer who does not manage the place may only decide on it, so nothing else is sent with a decision.
    final bool decision = status != null && p.title == null && p.description == null;
    if (decision) {
      return _update(
        UListingUpdateParams(id: p.id, status: status, rejectionReason: status == TagListing.changesRequired ? p.detail1.nullIfEmpty() ?? U.s.rejected : null),
      );
    }
    return _update(
      UListingUpdateParams(
        id: p.id,
        status: status,
        detail1: p.detail1,
        detail2: p.detail2,
        adminUserIds: p.adminUserIds,
        addAdminUserIds: p.addAdminUserIds,
        removeAdminUserIds: p.removeAdminUserIds,
        title: p.title,
        description: p.description,
        regionId: p.cityCode == null ? null : await _regionOf(p.cityCode),
        latitude: p.latitude,
        longitude: p.longitude,
        address: p.address,
        faqs: p.faqs,
        rules: p.rules,
        addTags: facts ? want.where((TagListing t) => !had.contains(t)).toList() : null,
        removeTags: facts ? had.where((TagListing t) => !want.contains(t)).toList() : null,
        booking: p.checkInTime == null && p.checkOutTime == null && p.cancellationFreeHours == null && p.cancellationPenaltyNights == null
            ? null
            : _hotelRules(l.jsonData.booking, checkIn: p.checkInTime, checkOut: p.checkOutTime, freeHours: p.cancellationFreeHours, penaltyNights: p.cancellationPenaltyNights),
        property: UPropertyParams(tags: facts ? <TagProperty>[..._hotelKind(tags), ..._hotelFeaturesOf(tags)] : null, nearby: p.nearby, stars: p.stars == 0 ? null : p.stars),
        place: UPlaceInfo(
          address: p.address ?? place?.address,
          cityCode: p.cityCode.nullIfEmpty() ?? place?.cityCode,
          phoneNumber: p.phoneNumber ?? place?.phoneNumber,
          email: (p.email ?? place?.email).nullIfEmpty(),
          website: p.website ?? place?.website,
          whatsapp: p.whatsapp ?? place?.whatsapp,
          instagram: p.instagram ?? place?.instagram,
          telegram: p.telegram ?? place?.telegram,
          policies: p.policies ?? place?.policies,
          howToGetThere: p.howToGetThere ?? place?.howToGetThere,
          highlights: p.highlights ?? place?.highlights ?? <String>[],
          options: facts ? _hotelExtras(tags) : place?.options ?? <int>[],
          lastAuditAt: place?.lastAuditAt,
        ),
      ),
    );
  }

  static Future<UResponse<List<UHotelResponse>>> readHotels(UHotelReadParams p) async {
    final List<int> tags = p.tags ?? <int>[];
    final UResponse<List<UListingResponse>> r = await _listings(
      manage: p.manage ?? false,
      ids: p.ids ?? <String>[],
      transaction: TagListing.shortStay,
      kinds: TagHotel.types.numbers.any(tags.contains) ? _hotelKind(tags) : null,
      features: _hotelFeaturesOf(tags),
      tags: _hotelOptions(tags),
      min: p.minPrice,
      max: p.maxPrice,
      organizationId: p.organizationId,
      query: p.title,
      regionId: await _regionOf(p.cityCode),
      size: p.pageSize,
      page: p.pageNumber,
      media: p.selectorArgs?.media != null,
    );
    // What the server cannot filter by is checked here.
    bool fits(UHotelResponse h) =>
        h.stars >= (p.minStars ?? 0) &&
        h.averageScore >= (p.minScore ?? 0) &&
        (p.cityCode.isNullOrEmpty() || h.cityCode == p.cityCode) &&
        <TagHotel>[...TagHotel.states, ...TagHotel.approvals, ...TagHotel.mealPlans].numbers.where(tags.contains).every(h.tags.contains);
    final List<UHotelResponse> list = <UHotelResponse>[for (final UListingResponse l in r.result ?? <UListingResponse>[]) _hotel(l)].where(fits).toList();
    return UResponse<List<UHotelResponse>>(
      result: list,
      status: r.status,
      message: r.message,
      pageSize: r.pageSize,
      pageCount: r.pageCount,
      totalCount: list.length < (r.result?.length ?? 0) ? list.length : r.totalCount,
    );
  }

  static Future<UResponse<UHotelResponse>> readHotelById(UIdParams p) async => _of(_hotel(await _listing(p.id)));

  static Future<UEmptyResponse> deleteHotel(UIdParams p) async => _ok(await UServices.listing.delete(p: p));

  // ---------- Room types ----------

  static bool _isRoom(UListingUnitResponse u) => u.tags.contains(TagListingUnit.room);

  static bool _isBed(UListingUnitResponse u) => u.tags.contains(TagListingUnit.bed);

  static const Map<String, String> _roomNames = <String, String>{"double_": "double", "breakfastIncluded": "breakfast"};

  static List<TagListingUnit> _roomTags(List<int> tags) => _named(TagRoom.values.where((TagRoom t) => !TagRoom.states.contains(t)).toList(), (TagRoom t) => t.number, tags, TagListingUnit.values, _roomNames);

  static UHotelRoomResponse _hotelRoom(UListingUnitResponse u, String hotelId, [UHotelResponse? hotel]) {
    _listingOf[u.id] = hotelId;
    final bool available = !u.tags.contains(TagListingUnit.outOfService);
    return UHotelRoomResponse(
      id: u.id,
      createdAt: u.createdAt,
      title: u.title ?? u.code,
      capacity: u.capacity ?? 1,
      pricePerNight: (u.amountMinor ?? 0).toDouble(),
      roomNumber: u.jsonData.rooms.map((UUnitRoom x) => x.number).join(", ").nullIfEmpty(),
      quantity: u.quantity,
      isAvailable: available,
      hotelId: hotelId,
      hotel: hotel,
      media: u.media,
      creatorId: u.creatorId,
      adminUserIds: u.adminUserIds,
      tags: <int>[
        if (available) TagRoom.available.number else TagRoom.outOfService.number,
        ..._named(TagListingUnit.details, (TagListingUnit t) => t.number, u.tags.numbers, TagRoom.values, const <String, String>{
          "double": "double_",
          "breakfast": "breakfastIncluded",
        }).numbers,
      ],
      jsonData: UHotelRoomJson(
        detail1: u.jsonData.detail1,
        detail2: u.jsonData.detail2,
        description: u.jsonData.description,
        sizeSquareMeters: u.areaM2,
        floor: u.floor,
        extraGuestCapacity: u.jsonData.extraGuests,
        extraGuestPrice: u.jsonData.extraGuestMinor?.toDouble(),
        units: <UHotelRoomUnit>[
          for (final UUnitRoom x in u.jsonData.rooms) UHotelRoomUnit(number: x.number, status: x.condition.number, note: x.note, updatedAt: x.updatedAt, updatedBy: x.updatedBy),
        ],
      ),
    );
  }

  static List<String> _numbers(String? text) => (text ?? "").toLatinNumber().split(RegExp(r"[,،\s]+")).where((String x) => x.isNotEmpty).toSet().toList();

  static Future<UResponse<String>> createHotelRoom(UHotelRoomCreateParams p) {
    final List<String> numbers = _numbers(p.roomNumber);
    return _saveUnit(
      p.hotelId,
      UListingUnitParams(
        code: _code("R"),
        title: p.title,
        capacity: p.capacity,
        quantity: numbers.length > p.quantity ? numbers.length : p.quantity,
        amountMinor: p.pricePerNight.round(),
        description: p.description,
        areaM2: p.sizeSquareMeters,
        floor: p.floor,
        extraGuests: p.extraGuestCapacity,
        extraGuestMinor: p.extraGuestPrice?.round(),
        tags: <TagListingUnit>[
          TagListingUnit.room,
          ..._roomTags(<int>[...p.tags, ...?p.beds?.numbers]),
        ],
        status: p.isAvailable && !p.tags.contains(TagRoom.outOfService.number) ? TagListingUnit.available : TagListingUnit.outOfService,
        rooms: <UUnitRoom>[for (final String n in numbers) UUnitRoom(number: n)],
      ),
    );
  }

  static Future<UEmptyResponse> updateHotelRoom(UHotelRoomUpdateParams p) async {
    final UListingUnitResponse u = await _unit(p.id);
    final UHotelRoomResponse now = _hotelRoom(u, _listingOf[p.id]!);
    final List<int> tags = _change(now.tags, p.tags == null ? null : <int>[...p.tags!, ...?p.beds?.numbers], p.addTags, p.removeTags);
    final bool available = p.isAvailable ?? !tags.contains(TagRoom.outOfService.number);
    final List<String>? numbers = p.roomNumber == null ? null : _numbers(p.roomNumber);
    final List<String> had = u.jsonData.rooms.map((UUnitRoom x) => x.number).toList();
    await _saveUnit(
      _listingOf[p.id]!,
      UListingUnitParams(
        id: u.id,
        code: u.code,
        title: p.title,
        capacity: p.capacity,
        quantity: p.quantity ?? (numbers != null && numbers.length > u.quantity ? numbers.length : null),
        amountMinor: p.pricePerNight?.round(),
        description: p.description,
        areaM2: p.sizeSquareMeters,
        floor: p.floor,
        extraGuests: p.extraGuestCapacity,
        extraGuestMinor: p.extraGuestPrice?.round(),
        tags: p.tags == null && p.addTags == null && p.removeTags == null ? null : <TagListingUnit>[TagListingUnit.room, ..._roomTags(tags)],
        status: available == now.isAvailable ? null : (available ? TagListingUnit.available : TagListingUnit.outOfService),
        rooms: numbers == null ? null : <UUnitRoom>[for (final String n in numbers.where((String x) => !had.contains(x))) UUnitRoom(number: n)],
        removeRooms: numbers == null ? null : had.where((String x) => !numbers.contains(x)).toList(),
      ),
    );
    return _done;
  }

  static Future<UResponse<List<UHotelRoomResponse>>> readHotelRooms(UHotelRoomReadParams p) async {
    final List<UListingResponse> hotels = p.hotelId != null
        ? <UListingResponse>[await _listing(p.hotelId!)]
        : p.ids?.length == 1
        ? <UListingResponse>[await _listing(await _listingOfUnit(p.ids!.first))]
        : (await _listings(manage: p.manage ?? false, transaction: TagListing.shortStay, size: 200, media: p.selectorArgs?.media != null)).result ?? <UListingResponse>[];
    final List<UHotelRoomResponse> rooms = <UHotelRoomResponse>[for (final UListingResponse l in hotels) ...?_hotel(l).rooms]
        .where(
          (UHotelRoomResponse r) =>
              (p.ids.isNullOrEmpty() || p.ids!.contains(r.id)) &&
              (p.title.isNullOrEmpty() || r.title.contains(p.title!)) &&
              r.pricePerNight >= (p.minPrice ?? 0) &&
              r.pricePerNight <= (p.maxPrice ?? double.infinity) &&
              r.capacity >= (p.minCapacity ?? 0) &&
              r.capacity <= (p.maxCapacity ?? 1000) &&
              (p.availableOnly != true || r.isAvailable) &&
              (p.tags ?? <int>[]).every(r.tags.contains),
        )
        .toList();
    return _page(rooms, p.pageSize, p.pageNumber);
  }

  static Future<UResponse<UHotelRoomResponse>> readHotelRoomById(UIdParams p) async {
    final UHotelResponse hotel = _hotel(await _listing(await _listingOfUnit(p.id)));
    return _of(hotel.rooms!.where((UHotelRoomResponse r) => r.id == p.id).firstOrNull ?? _missing());
  }

  static Future<UEmptyResponse> deleteHotelRoom(UIdParams p) => _removeUnits(<String>[p.id]);

  static Future<UEmptyResponse> setHousekeeping(UHotelHousekeepingParams p) async => _update(
    UListingUpdateParams(
      id: await _listingOfUnit(p.roomId),
      units: <UListingUnitParams>[
        UListingUnitParams(
          id: p.roomId,
          code: (await _unit(p.roomId)).code,
          rooms: <UUnitRoom>[UUnitRoom(number: p.number, condition: TagListingUnit.values.fromNumericIdOrThrow(p.status), note: p.note)],
        ),
      ],
    ),
  );

  static Future<UResponse<List<UHotelRoomAvailabilityResponse>>> readHotelRoomAvailability(UHotelRoomAvailabilityParams p) async {
    final DateTime from = _utc(p.checkInDate);
    final DateTime to = _utc(p.checkOutDate);
    final int nights = to.difference(from).inDays;
    if (nights <= 0) return _of(<UHotelRoomAvailabilityResponse>[]);
    final String id = p.hotelId ?? await _listingOfUnit(p.roomId!);
    final UListingResponse l = await _listing(
      id,
      calendar: UListingCalendarArgs(from: from, days: nights),
    );
    final UListingResponse? priced = (await _listings(
      manage: false,
      ids: <String>[id],
      booking: UBookingFilter(startAt: from, endAt: to, adults: p.guestCount),
    )).result?.firstOrNull;
    final UHotelResponse hotel = _hotel(l);
    int left(UListingUnitResponse u) {
      int most = 0;
      for (int i = 0; i < nights; i++) {
        final DateTime night = from.add(Duration(days: i));
        final DateTime next = night.add(const Duration(days: 1));
        final int taken = (l.calendar?.busy ?? <UBusyRange>[])
            .where((UBusyRange b) => b.unitId == u.id && b.startAt != null && b.endAt != null && b.startAt!.toUtc().isBefore(next) && b.endAt!.toUtc().isAfter(night))
            .fold(0, (int a, UBusyRange b) => a + b.quantity);
        if (taken > most) most = taken;
      }
      return u.quantity - most;
    }

    return _of(<UHotelRoomAvailabilityResponse>[
      for (final UListingUnitResponse u in (l.units ?? <UListingUnitResponse>[]).where(_isRoom))
        if ((p.roomId == null || u.id == p.roomId) && !u.tags.contains(TagListingUnit.outOfService) && left(u) > 0)
          UHotelRoomAvailabilityResponse(
            room: hotel.rooms!.firstWhere((UHotelRoomResponse r) => r.id == u.id),
            availableQuantity: left(u),
            nightCount: nights,
            totalPrice: (priced?.units?.where((UListingUnitResponse x) => x.id == u.id).firstOrNull?.quote?.totalMinor ?? (u.amountMinor ?? 0) * nights).toDouble(),
            fitsGuestCount: p.guestCount <= (u.capacity ?? 1) + (u.jsonData.extraGuests ?? 0),
          ),
    ]);
  }

  static Future<UResponse<List<UHotelCalendarDay>>> readRoomCalendar(UHotelRoomCalendarParams p) async {
    final DateTime from = _utc(p.fromDate);
    final UListingResponse l = await _listing(
      await _listingOfUnit(p.roomId),
      media: false,
      calendar: UListingCalendarArgs(from: from, unitId: p.roomId, days: p.days.clamp(1, 120)),
    );
    final UListingUnitResponse u = l.units!.firstWhere((UListingUnitResponse x) => x.id == p.roomId);
    return _of(<UHotelCalendarDay>[
      for (int i = 0; i < p.days; i++) _calendarDay(l, u, from.add(Duration(days: i))),
    ]);
  }

  static UHotelCalendarDay _calendarDay(UListingResponse l, UListingUnitResponse u, DateTime day) {
    final DateTime next = day.add(const Duration(days: 1));
    final List<UListingDayResponse> rules = (l.calendar?.days ?? <UListingDayResponse>[]).where((UListingDayResponse d) => _utc(_day(d.day)) == day && (d.unitId == null || d.unitId == u.id)).toList()
      ..sort((UListingDayResponse a, UListingDayResponse b) => (a.unitId == null ? 1 : 0).compareTo(b.unitId == null ? 1 : 0));
    final int booked = (l.calendar?.busy ?? <UBusyRange>[])
        .where((UBusyRange b) => (b.unitId == null || b.unitId == u.id) && b.startAt != null && b.endAt != null && b.startAt!.toUtc().isBefore(next) && b.endAt!.toUtc().isAfter(day))
        .fold(0, (int a, UBusyRange b) => a + b.quantity);
    final bool closed = rules.any((UListingDayResponse d) => d.tags.contains(TagListingDay.blocked));
    return UHotelCalendarDay(
      date: DateTime(day.year, day.month, day.day),
      price: (rules.map((UListingDayResponse d) => d.amountMinor).nonNulls.firstOrNull ?? u.amountMinor ?? 0).toDouble(),
      booked: booked,
      available: closed ? 0 : (u.quantity - booked).clamp(0, u.quantity),
      closed: closed,
    );
  }

  // ---------- Rates: days of the calendar with the same price and rule, shown as one range ----------

  static Future<UResponse<List<UHotelRateResponse>>> readRates(UHotelRateReadParams p) async {
    final String listingId = p.hotelId ?? await _listingOfUnit(p.roomId!);
    final DateTime today = _utc(DateTime.now());
    final DateTime asked = _utc(p.fromDate ?? DateTime.now());
    final DateTime from = asked.isBefore(today) ? today : asked;
    final UListingResponse l = await _listing(listingId, media: false, calendar: UListingCalendarArgs(from: from, days: 120));
    final List<UListingDayResponse> days =
        (l.calendar?.days ?? <UListingDayResponse>[])
            .where(
              (UListingDayResponse d) =>
                  (p.roomId == null || d.unitId == p.roomId) &&
                  (p.toDate == null || !_day(d.day).isAfter(p.toDate!)) &&
                  (d.amountMinor != null || d.minCount != null || d.tags.isNotEmpty) &&
                  !_isMealDay(l, d),
            )
            .toList()
          ..sort((UListingDayResponse a, UListingDayResponse b) => "${a.unitId}".compareTo("${b.unitId}") != 0 ? "${a.unitId}".compareTo("${b.unitId}") : a.day.compareTo(b.day));
    final List<UHotelRateResponse> rates = <UHotelRateResponse>[];
    UListingDayResponse? last;
    for (final UListingDayResponse d in days) {
      final bool same =
          last != null &&
          last.unitId == d.unitId &&
          last.amountMinor == d.amountMinor &&
          last.minCount == d.minCount &&
          last.title == d.title &&
          listEquals(last.tags, d.tags) &&
          _day(d.day).difference(_day(last.day)).inHours <= 25;
      final UHotelRateResponse? open = same ? rates.removeLast() : null;
      final DateTime start = open?.startDate ?? _day(d.day);
      final DateTime end = _day(d.day);
      final UListingUnitResponse? unit = l.units?.where((UListingUnitResponse u) => u.id == d.unitId).firstOrNull;
      rates.add(
        UHotelRateResponse(
          id: "$listingId|${d.unitId ?? ""}|${start.toIso8601String()}|${end.toIso8601String()}",
          createdAt: l.createdAt,
          hotelId: listingId,
          roomId: d.unitId,
          roomTitle: unit?.title,
          startDate: start,
          endDate: end,
          price: d.amountMinor?.toDouble(),
          minNights: d.minCount,
          detail1: d.title,
          tags: <int>[
            if (d.tags.contains(TagListingDay.blocked)) TagHotelRate.closed.number else if (d.tags.contains(TagListingDay.holiday)) TagHotelRate.holiday.number else TagHotelRate.seasonal.number,
          ],
        ),
      );
      last = d;
    }
    return _page(rates.where((UHotelRateResponse r) => (p.tags ?? <int>[]).every(r.tags.contains)).toList(), p.pageSize, p.pageNumber);
  }

  static bool _isMealDay(UListingResponse l, UListingDayResponse d) =>
      l.units?.where((UListingUnitResponse u) => u.id == d.unitId).firstOrNull?.tags.any((TagListingUnit t) => t == TagListingUnit.meal || t == TagListingUnit.machine) ?? false;

  static UListingDayRange _range(DateTime start, DateTime end, String? roomId, List<int> tags, {double? price, double? percent, List<int>? weekdays, int? minNights, String? note}) => UListingDayRange(
    from: _utc(start).isBefore(_utc(DateTime.now())) ? _utc(DateTime.now()) : _utc(start),
    to: _utc(end).add(const Duration(days: 1)),
    unitId: roomId.nullIfEmpty(),
    reset: true,
    // The server counts the days of the week from Sunday, like .NET.
    weekdays: weekdays.isNullOrEmpty() ? null : weekdays!.map((int d) => d % 7).toList(),
    status: tags.contains(TagHotelRate.closed.number) ? TagListingDay.blocked : (tags.contains(TagHotelRate.holiday.number) ? TagListingDay.holiday : null),
    amountMinor: price?.round(),
    percent: price == null ? percent?.round() : null,
    minCount: minNights,
    title: note.nullIfEmpty(),
  );

  static Future<UResponse<String>> createRate(UHotelRateCreateParams p) async {
    // Prices by percent need a room to count from, so without one every room gets its own.
    final List<String?> rooms = p.roomId == null && p.percent != null
        ? <String?>[...?(await _listing(p.hotelId, media: false)).units?.where(_isRoom).map((UListingUnitResponse u) => u.id)]
        : <String?>[p.roomId];
    await _update(
      UListingUpdateParams(
        id: p.hotelId,
        days: <UListingDayRange>[
          for (final String? room in rooms) _range(p.startDate, p.endDate, room, p.tags, price: p.price, percent: p.percent, weekdays: p.weekdays, minNights: p.minNights, note: p.detail1),
        ],
      ),
    );
    return _of("${p.hotelId}|${p.roomId ?? ""}|${p.startDate.toIso8601String()}|${p.endDate.toIso8601String()}");
  }

  static Future<UEmptyResponse> updateRate(UHotelRateUpdateParams p) async {
    final List<String> id = p.id.split("|");
    await deleteRate(UIdParams(id: p.id));
    await createRate(
      UHotelRateCreateParams(
        hotelId: id[0],
        roomId: id[1].nullIfEmpty(),
        startDate: p.startDate ?? DateTime.parse(id[2]),
        endDate: p.endDate ?? DateTime.parse(id[3]),
        price: p.price,
        percent: p.percent,
        weekdays: p.weekdays,
        minNights: p.minNights,
        tags: p.tags ?? <int>[],
        detail1: p.detail1,
      ),
    );
    return _done;
  }

  static Future<UEmptyResponse> deleteRate(UIdParams p) {
    final List<String> id = p.id.split("|");
    return _update(UListingUpdateParams(id: id[0], days: <UListingDayRange>[_range(DateTime.parse(id[2]), DateTime.parse(id[3]), id[1], <int>[])]));
  }

  // ---------- Deals ----------

  static Future<UResponse<List<UDealResponse>>> _deals({
    required List<TagDeal> tags,
    List<TagDeal>? any,
    List<String> ids = const <String>[],
    String? listingId,
    String? organizationId,
    String? unitId,
    String? clientId,
    bool? mine,
    DateTime? from,
    DateTime? to,
    bool overlapping = false,
    String? groupCode,
    String? query,
    bool media = false,
    int? size,
    int? page,
    bool all = false,
  }) async {
    // The caller reads their own bookings as a guest, and the ones of a place as its desk.
    final bool guest = mine ?? (clientId != null && clientId == _me && listingId == null && unitId == null && organizationId == null);
    Future<UResponse<List<UDealResponse>>> read(bool providing, {int? at}) async => _ok(
      await UServices.deal.read(
        p: UDealReadParams(
          providing: providing,
          tags: tags,
          anyTags: any,
          ids: ids,
          listingId: listingId,
          organizationId: organizationId,
          unitId: unitId,
          clientId: providing ? clientId : null,
          from: from,
          to: to,
          overlapping: overlapping,
          groupCode: groupCode,
          query: query.nullIfEmpty(),
          pageSize: all ? 200 : size ?? 100,
          pageNumber: at ?? page ?? 1,
          selectorArgs: UDealSelectorArgs(
            steps: true,
            people: true,
            unit: true,
            listing: UListingSelectorArgs(property: true, units: !all, region: true, media: media ? const UMediaSelectorArgs() : null),
          ),
        ),
      ),
    );
    UResponse<List<UDealResponse>> r = await read(!guest);
    bool side = !guest;
    if (ids.isNotEmpty && r.result.isNullOrEmpty()) r = await read(side = guest);
    // A big place has more than one page of them.
    final int pages = all ? (r.totalCount / 200).ceil().clamp(1, 25) : 1;
    if (pages > 1) {
      for (final UResponse<List<UDealResponse>> next in await Future.wait(<Future<UResponse<List<UDealResponse>>>>[for (int at = 2; at <= pages; at++) read(side, at: at)])) {
        r.result!.addAll(next.result ?? <UDealResponse>[]);
      }
    }
    if (all) await _fillPlaces(r.result ?? <UDealResponse>[]);
    for (final UDealResponse d in r.result ?? <UDealResponse>[]) {
      if (d.unitId != null && d.listingId != null) _listingOf[d.unitId!] = d.listingId!;
      for (final UDealStepResponse s in d.steps ?? <UDealStepResponse>[]) {
        _dealOf[s.id] = d.id;
      }
    }
    return r;
  }

  /// Gives every deal its place with the units. The units of a place are long, so each place is read once and not once for every deal.
  static Future<void> _fillPlaces(List<UDealResponse> deals) async {
    final Set<String> ids = <String>{for (final UDealResponse d in deals) ?d.listingId};
    if (ids.isEmpty) return;
    final List<UListingResponse> managed = (await _listings(manage: true, ids: ids.toList(), size: 200)).result ?? <UListingResponse>[];
    final Map<String, UListingResponse> places = <String, UListingResponse>{for (final UListingResponse l in managed) l.id: l};
    final List<String> others = ids.where((String id) => !places.containsKey(id)).toList();
    if (others.isNotEmpty) {
      final List<UListingResponse> shown = (await _listings(manage: false, ids: others, size: 200)).result ?? <UListingResponse>[];
      for (final UListingResponse l in shown) {
        places[l.id] = l;
      }
    }
    for (final UDealResponse d in deals) {
      d.listing = places[d.listingId] ?? d.listing;
    }
  }

  static Future<UDealResponse> _deal(String id, TagDeal kind) async => (await _deals(tags: <TagDeal>[kind], ids: <String>[id])).result?.firstOrNull ?? _missing();

  static Future<UEmptyResponse> _change1(UDealUpdateParams p) async => _ok(await UServices.deal.update(p: p));

  static Future<String> _dealOfStep(String stepId, TagDeal kind) async {
    if (!_dealOf.containsKey(stepId)) {
      await _deals(tags: <TagDeal>[kind], mine: true, size: 200);
      await _deals(tags: <TagDeal>[kind], mine: false, size: 200);
    }
    return _dealOf[stepId] ?? _missing();
  }

  /// A review belongs to a stay or a tenancy of the caller there that has ended.
  static Future<UCommentCreateParams> review(UCommentCreateParams p) async {
    final String listingId = (p.hotelId ?? p.dormId)!;
    final List<UDealResponse> ended = <UDealResponse>[
      for (final TagDeal kind in <TagDeal>[TagDeal.stay, TagDeal.tenancy]) ...?(await _deals(tags: <TagDeal>[kind, TagDeal.completed], listingId: listingId, mine: true, size: 200)).result,
    ]..sort((UDealResponse a, UDealResponse b) => b.createdAt.compareTo(a.createdAt));
    if (ended.isEmpty) throw _Refused(UEmptyResponse(status: 400, message: U.s.youCanReviewAPlaceAfterYourStayEnds), null);
    return UCommentCreateParams(description: p.description, score: p.score, tags: p.tags, dealId: ended.first.id, scores: p.scores);
  }

  static bool _isPending(UDealStepResponse s) => s.tags.contains(TagDealStep.pending) || s.tags.contains(TagDealStep.submitted);

  static bool _isBill(UDealStepResponse s) => (s.tags.contains(TagDealStep.payment) || s.tags.contains(TagDealStep.deposit)) && (s.amountMinor ?? 0) > 0 && !s.tags.contains(TagDealStep.skipped);

  static TagDeal _statusOf(UDealResponse d) => d.tags.where(TagDeal.statuses.contains).firstOrNull ?? TagDeal.requested;

  static bool _isOpen(UDealResponse d) => _statusOf(d) == TagDeal.active || _statusOf(d) == TagDeal.requested;

  static UUserResponse? _client(UDealResponse d) {
    final UUserResponse? client = d.client;
    if (client != null && client.displayName.trim().isNotEmpty && client.phoneNumber != null) return client;
    final UDealGuest? guest = d.jsonData.guests.firstOrNull;
    if (guest == null) return client;
    final List<String> parts = guest.fullName.trim().split(" ");
    return UUserResponse.fromMap(<String, dynamic>{
      ...?client?.toMap(),
      "id": d.clientId,
      "createdAt": d.createdAt.toIso8601String(),
      "tags": client?.tags ?? <int>[],
      "jsonData": client?.jsonData.toMap() ?? <String, dynamic>{},
      "userName": client?.userName ?? "",
      "firstName": client?.firstName ?? parts.first,
      "lastName": client?.lastName ?? parts.skip(1).join(" "),
      "phoneNumber": client?.phoneNumber ?? guest.phoneNumber,
    });
  }

  // ---------- Reservations ----------

  static UHotelReservationResponse _reservation(UDealResponse d, {bool invoices = true}) {
    final TagDeal status = _statusOf(d);
    final int tag = switch (status) {
      TagDeal.requested => TagHotelReservation.pending.number,
      TagDeal.active => d.tags.contains(TagDeal.checkedIn) ? TagHotelReservation.checkedIn.number : TagHotelReservation.confirmed.number,
      TagDeal.completed => TagHotelReservation.checkedOut.number,
      TagDeal.noShow => TagHotelReservation.noShow.number,
      _ => TagHotelReservation.cancelled.number,
    };
    final UHotelResponse? hotel = d.listing == null ? null : _hotel(d.listing!);
    final UDealGuest? first = d.jsonData.guests.firstOrNull;
    final DateTime checkIn = _day(d.startAt ?? d.createdAt);
    final DateTime checkOut = _day(d.endAt ?? d.startAt ?? d.createdAt);
    return UHotelReservationResponse(
      id: d.id,
      createdAt: d.createdAt,
      tags: <int>[tag],
      checkInDate: checkIn,
      checkOutDate: checkOut,
      guestCount: (d.jsonData.adults ?? 1) + (d.jsonData.children ?? 0),
      totalPrice: (d.amountMinor ?? 0).toDouble(),
      userId: d.clientId,
      user: _client(d),
      roomId: d.unitId ?? "",
      room: d.unit == null ? null : _hotelRoom(d.unit!, d.listingId ?? "", hotel),
      hotelId: d.listingId ?? "",
      hotel: hotel,
      isActive: status == TagDeal.active || status == TagDeal.requested,
      creatorId: d.creatorId,
      adminUserIds: d.adminUserIds,
      jsonData: UHotelReservationJson(
        detail1: d.jsonData.detail1,
        detail2: d.jsonData.detail2,
        guestName: first?.fullName ?? d.client?.displayName,
        guestPhone: first?.phoneNumber ?? d.client?.phoneNumber,
        notes: d.jsonData.message,
        nightCount: checkOut.difference(checkIn).inHours ~/ 23,
        reservationCode: d.code,
        guests: <UReservationGuestJson>[
          for (final UDealGuest g in d.jsonData.guests)
            UReservationGuestJson(
              fullName: g.fullName,
              nationalCode: g.nationalCode,
              phoneNumber: g.phoneNumber,
              nationality: g.nationality,
              passportNumber: g.passportNumber,
              birthDate: g.birthDate,
              fatherName: g.fatherName,
              gender: g.gender == null ? null : <TagUser>[TagUser.male, TagUser.female].where((TagUser x) => x.name == g.gender!.name).firstOrNull,
            ),
        ],
        cancelledAt: tag == TagHotelReservation.cancelled.number ? d.completedAt : null,
        cancelReason: d.jsonData.reason,
        refundAmount: d.jsonData.refundMinor?.toDouble(),
        cancellationPenalty: d.jsonData.refundMinor == null || d.jsonData.payment == null ? null : (d.amountMinor ?? 0) - d.jsonData.refundMinor!.toDouble(),
        roomNumber: d.jsonData.room,
        groupCode: d.jsonData.groupCode,
        groupName: d.jsonData.groupName,
      ),
      invoices: invoices ? _hotelInvoices(d, _reservation(d, invoices: false)) : null,
    );
  }

  static List<UHotelInvoiceResponse> _hotelInvoices(UDealResponse d, UHotelReservationResponse r) {
    final UWalletPayment? paid = d.jsonData.payment;
    return <UHotelInvoiceResponse>[
      // The price paid when booking is not a step of the deal.
      if (paid != null)
        UHotelInvoiceResponse(
          id: d.id,
          createdAt: paid.paidAt,
          tags: <int>[
            TagHotelInvoice.full.number,
            if (d.jsonData.refundMinor != null) TagHotelInvoice.refunded.number else ...<int>[TagHotelInvoice.paid.number, TagHotelInvoice.paidOnline.number],
          ],
          debtAmount: paid.amount,
          creditorAmount: 0,
          paidAmount: paid.amount,
          penaltyAmount: 0,
          dueDate: paid.paidAt,
          reservationId: d.id,
          reservation: r,
          adminUserIds: d.adminUserIds,
          jsonData: UHotelInvoiceJson(),
        ),
      for (final UDealStepResponse s in (d.steps ?? <UDealStepResponse>[]).where(_isBill))
        if (_isOpen(d) || !_isPending(s))
          UHotelInvoiceResponse(
            id: s.id,
            createdAt: s.createdAt,
            tags: <int>[
              if (s.tags.contains(TagDealStep.stayPrice)) TagHotelInvoice.full.number else TagHotelInvoice.extra.number,
              if (_isPending(s))
                TagHotelInvoice.notPaid.number
              else if (s.tags.contains(TagDealStep.refunded))
                TagHotelInvoice.refunded.number
              else ...<int>[TagHotelInvoice.paid.number, if (s.jsonData.payment == null) TagHotelInvoice.paidManual.number else TagHotelInvoice.paidOnline.number],
            ],
            debtAmount: s.amountMinor!.toDouble(),
            creditorAmount: 0,
            paidAmount: _isPending(s) ? 0 : (s.amountMinor! + (s.jsonData.lateFeeMinor ?? 0)).toDouble(),
            penaltyAmount: (s.jsonData.lateFeeMinor ?? 0).toDouble(),
            dueDate: s.dueAt ?? s.createdAt,
            reservationId: d.id,
            reservation: r,
            adminUserIds: d.adminUserIds,
            jsonData: UHotelInvoiceJson(detail1: s.jsonData.title ?? s.jsonData.note, detail2: s.jsonData.note),
          ),
    ];
  }

  static List<UDealGuest>? _guests(List<UReservationGuestParams>? guests, String? name, String? phone) {
    final List<UDealGuest> list = <UDealGuest>[
      for (final UReservationGuestParams g in guests ?? <UReservationGuestParams>[])
        UDealGuest(
          fullName: g.fullName,
          nationalCode: g.nationalCode.nullIfEmpty(),
          phoneNumber: g.phoneNumber.nullIfEmpty(),
          nationality: g.nationality.nullIfEmpty(),
          passportNumber: g.passportNumber.nullIfEmpty(),
          birthDate: g.birthDate,
          fatherName: g.fatherName.nullIfEmpty(),
          gender: g.gender == null ? null : TagUser.values.where((TagUser x) => x.name == g.gender!.name).firstOrNull,
        ),
    ];
    if (list.isEmpty && name.isNotNullOrEmpty()) list.add(UDealGuest(fullName: name!, phoneNumber: phone.nullIfEmpty()));
    return list.isEmpty ? null : list;
  }

  static Future<String> _book(
    String roomId,
    DateTime from,
    DateTime to,
    int guestCount, {
    String? clientId,
    List<UDealGuest>? guests,
    String? notes,
    String? groupCode,
    String? groupName,
    bool cash = false,
  }) async => _ok(
    await UServices.deal.create(
      p: UDealCreateParams(
        tags: <TagDeal>[TagDeal.stay, if (cash) TagDeal.cash],
        listingId: await _listingOfUnit(roomId),
        unitId: roomId,
        clientId: clientId == _me ? null : clientId,
        startAt: _utc(from),
        endAt: _utc(to),
        adults: guestCount,
        guests: guests,
        message: notes.nullIfEmpty(),
        groupCode: groupCode,
        groupName: groupName,
      ),
    ),
  ).result!;

  static Future<UResponse<String>> createHotelReservation(UHotelReservationCreateParams p) async {
    final String id = await _book(
      p.roomId,
      p.checkInDate,
      p.checkOutDate,
      p.guestCount,
      clientId: p.userId,
      guests: _guests(p.guests, p.guestName, p.guestPhone),
      notes: p.notes,
      groupCode: p.groupCode,
      groupName: p.groupName,
    );
    if (p.roomNumber.isNotNullOrEmpty()) await _change1(UDealUpdateParams(id: id, room: p.roomNumber));
    return _of(id);
  }

  static Future<UResponse<UHotelReservationResponse>> bookHotelReservation(UHotelReservationBookParams p) async {
    final String id = await _book(p.roomId, p.checkInDate, p.checkOutDate, p.guestCount, guests: _guests(p.guests, p.guestName, p.guestPhone), notes: p.notes, cash: !p.payFromWallet);
    return readHotelReservationById(UIdParams(id: id));
  }

  static Future<UResponse<List<dynamic>>> createReservationGroup(UHotelReservationGroupParams p) async {
    final List<String> ids = <String>[];
    String? code;
    for (final UHotelGroupRoomParams room in p.rooms) {
      for (int i = 0; i < room.count; i++) {
        final String id = await _book(room.roomId, p.checkInDate, p.checkOutDate, room.guestCount, clientId: p.userId, notes: p.notes, groupName: p.groupName, groupCode: code);
        code ??= (await _deal(id, TagDeal.stay)).jsonData.groupCode;
        ids.add(id);
      }
    }
    return _of(ids);
  }

  static Future<UResponse<List<UHotelReservationResponse>>> readHotelReservations(UHotelReservationReadParams p) async {
    final DateTime today = _utc(DateTime.now());
    final List<int> tags = p.tags ?? <int>[];
    final List<TagDeal> any = <TagDeal>[
      if (p.pastOnly == true) ...<TagDeal>[TagDeal.completed, TagDeal.cancelled, TagDeal.declined, TagDeal.expired, TagDeal.noShow],
      if (p.upcomingOnly == true) ...<TagDeal>[TagDeal.requested, TagDeal.active],
      if (tags.contains(TagHotelReservation.pending.number)) TagDeal.requested,
      if (tags.contains(TagHotelReservation.confirmed.number)) TagDeal.active,
      if (tags.contains(TagHotelReservation.checkedOut.number)) TagDeal.completed,
      if (tags.contains(TagHotelReservation.noShow.number)) TagDeal.noShow,
      if (tags.contains(TagHotelReservation.cancelled.number)) ...<TagDeal>[TagDeal.cancelled, TagDeal.declined, TagDeal.expired],
    ];
    final UResponse<List<UDealResponse>> r = await _deals(
      tags: <TagDeal>[
        TagDeal.stay,
        if (p.activeOnly == true || tags.contains(TagHotelReservation.checkedIn.number)) ...<TagDeal>[TagDeal.active, TagDeal.checkedIn],
      ],
      any: any.isEmpty ? null : any,
      ids: p.ids ?? <String>[],
      listingId: p.hotelId,
      unitId: p.roomId,
      clientId: p.userId,
      from: p.upcomingOnly == true ? today : (p.checkInDate == null ? null : _utc(p.checkInDate!)),
      to: p.checkOutDate == null ? null : _utc(p.checkOutDate!),
      groupCode: p.groupCode,
      query: p.userName,
      media: true,
      size: p.pageSize,
      page: p.pageNumber,
    );
    final List<UHotelReservationResponse> list = <UHotelReservationResponse>[
      for (final UDealResponse d in r.result ?? <UDealResponse>[])
        if (d.currency == _currency && !(p.upcomingOnly == true && d.tags.contains(TagDeal.checkedIn))) _reservation(d),
    ];
    return UResponse<List<UHotelReservationResponse>>(result: list, status: r.status, message: r.message, pageSize: r.pageSize, pageCount: r.pageCount, totalCount: r.totalCount);
  }

  static Future<UResponse<UHotelReservationResponse>> readHotelReservationById(UIdParams p) async =>
      _of(_reservation((await _deals(tags: <TagDeal>[TagDeal.stay], ids: <String>[p.id], media: true)).result?.firstOrNull ?? _missing()));

  static Future<UEmptyResponse> updateHotelReservation(UHotelReservationUpdateParams p) => _change1(
    UDealUpdateParams(
      id: p.id,
      detail1: p.detail1,
      detail2: p.detail2,
      startAt: p.checkInDate == null ? null : _utc(p.checkInDate!),
      endAt: p.checkOutDate == null ? null : _utc(p.checkOutDate!),
      room: p.roomNumber,
      guests: _guests(p.guests, p.guestName, p.guestPhone),
    ),
  );

  static Future<UEmptyResponse> deleteHotelReservation(UIdParams p) async => _ok(await UServices.deal.delete(p: p));

  static Future<UEmptyResponse> confirmHotelReservation(UIdParams p) => _change1(UDealUpdateParams(id: p.id, status: TagDeal.active));

  static Future<UEmptyResponse> checkInHotelReservation(UIdParams p) async {
    if (_statusOf(await _deal(p.id, TagDeal.stay)) == TagDeal.requested) await confirmHotelReservation(p);
    return _change1(UDealUpdateParams(id: p.id, checkedIn: true));
  }

  static Future<UEmptyResponse> checkOutHotelReservation(UIdParams p) => _change1(UDealUpdateParams(id: p.id, status: TagDeal.completed));

  /// The desk turns a request down and cancels what it had accepted.
  static Future<UEmptyResponse> cancelHotelReservation(UIdParams p) async =>
      _change1(UDealUpdateParams(id: p.id, status: _statusOf(await _deal(p.id, TagDeal.stay)) == TagDeal.requested ? TagDeal.declined : TagDeal.cancelled, reason: U.s.cancelledByTheHotel));

  static Future<UEmptyResponse> cancelHotelReservationByUser(UHotelReservationCancelParams p) =>
      _change1(UDealUpdateParams(id: p.id, status: TagDeal.cancelled, reason: p.reason.nullIfEmpty() ?? U.s.cancelledByTheGuest));

  static Future<UEmptyResponse> extendReservation(UHotelReservationExtendParams p) => _change1(UDealUpdateParams(id: p.id, endAt: _utc(p.checkOutDate)));

  static Future<UEmptyResponse> changeReservationRoom(UHotelReservationChangeRoomParams p) async {
    final UDealResponse d = await _deal(p.id, TagDeal.stay);
    return _change1(UDealUpdateParams(id: p.id, unitId: d.unitId == p.roomId ? null : p.roomId, room: p.roomNumber));
  }

  static Future<UResponse<String>> printReservation(UIdParams p) async => _ok(await UServices.deal.print(p: p));

  // ---------- Bills ----------

  static Future<UResponse<String>> _addBill(String dealId, String title, TagDealStep stage, double amount, DateTime due, {String? note, int? lateFee}) async {
    await _change1(
      UDealUpdateParams(
        id: dealId,
        addSteps: <UDealStepAddParams>[
          UDealStepAddParams(title: title, kind: TagDealStep.payment, stage: stage, amountMinor: amount.round(), dueAt: _utc(due), note: note.nullIfEmpty(), latePercentPerDay: lateFee?.toDouble()),
        ],
      ),
    );
    return _of(dealId);
  }

  /// The guest or tenant pays from the wallet; the desk writes down that it was paid there.
  static Future<UEmptyResponse> _payBill(String stepId, TagDeal kind) async {
    final String dealId = await _dealOfStep(stepId, kind);
    final UDealResponse d = await _deal(dealId, kind);
    return _change1(
      UDealUpdateParams(
        id: dealId,
        step: UDealStepParams(id: stepId, pay: d.clientId == _me, done: d.clientId == _me ? null : true),
      ),
    );
  }

  static Future<UResponse<String>> createHotelInvoice(UHotelInvoiceCreateParams p) async {
    final UResponse<String> r = await _addBill(p.reservationId, p.detail1.nullIfEmpty() ?? U.s.extra, TagDealStep.charge, p.debtAmount, p.dueDate, note: p.detail2, lateFee: p.penaltyPrecentEveryDate);
    if (p.tags.contains(TagHotelInvoice.paid.number) || p.tags.contains(TagHotelInvoice.paidManual.number)) {
      final UDealResponse d = await _deal(p.reservationId, TagDeal.stay);
      final UDealStepResponse? added = d.steps?.where((UDealStepResponse s) => _isBill(s) && _isPending(s)).lastOrNull;
      if (added != null) await _payBill(added.id, TagDeal.stay);
    }
    return r;
  }

  static Future<UResponse<List<UHotelInvoiceResponse>>> readHotelInvoices(UHotelInvoiceReadParams p) async {
    final UResponse<List<UDealResponse>> r = await _deals(tags: <TagDeal>[TagDeal.stay], ids: <String>[?p.reservationId], listingId: p.hotelId, clientId: p.userId, size: 200);
    final List<UHotelInvoiceResponse> list =
        <UHotelInvoiceResponse>[
            for (final UDealResponse d in r.result ?? <UDealResponse>[])
              if (d.currency == _currency) ..._hotelInvoices(d, _reservation(d, invoices: false)),
          ].where((UHotelInvoiceResponse i) {
            final bool open = i.tags.contains(TagHotelInvoice.notPaid.number);
            return (p.isPaid == null || p.isPaid == !open) &&
                (p.isOverdue != true || (open && i.dueDate.isBefore(DateTime.now()))) &&
                (p.minDueDate == null || !i.dueDate.isBefore(p.minDueDate!)) &&
                (p.maxDueDate == null || !i.dueDate.isAfter(p.maxDueDate!)) &&
                i.debtAmount >= (p.minDebtAmount ?? 0) &&
                i.debtAmount <= (p.maxDebtAmount ?? double.infinity) &&
                (p.tags ?? <int>[]).every(i.tags.contains);
          }).toList()
          ..sort((UHotelInvoiceResponse a, UHotelInvoiceResponse b) => b.dueDate.compareTo(a.dueDate));
    return _page(list, p.pageSize, p.pageNumber);
  }

  static Future<UEmptyResponse> payHotelInvoice(UIdParams p) => _payBill(p.id, TagDeal.stay);

  // ---------- The desk's day ----------

  static Future<UResponse<UHotelDashboardResponse>> readHotelDashboard(UDashboardRangeParams p) async {
    final List<UListingResponse> hotels = (await _listings(manage: true, transaction: TagListing.shortStay, organizationId: p.organizationId, size: 200)).result ?? <UListingResponse>[];
    final UDealSummaryResponse s = _ok(
      await UServices.deal.summary(
        p: UDealSummaryParams(organizationId: p.organizationId, from: p.fromDate, to: p.toDate, automotive: false),
      ),
    ).result!;
    final List<UDealResponse> recent = (await _deals(tags: <TagDeal>[TagDeal.stay], organizationId: p.organizationId, mine: false, size: 100)).result ?? <UDealResponse>[];
    final DateTime now = DateTime.now();
    int rooms = 0;
    int occupied = 0;
    final Map<String, int> cities = <String, int>{};
    for (final UListingResponse l in hotels) {
      final String city = UCountries.cityFullName(_cityCodeOf(l)) ?? l.region?.title ?? "-";
      cities[city] = (cities[city] ?? 0) + 1;
      rooms += (l.units ?? <UListingUnitResponse>[])
          .where((UListingUnitResponse u) => _isRoom(u) && !u.tags.contains(TagListingUnit.outOfService))
          .fold(0, (int a, UListingUnitResponse u) => a + u.quantity);
    }
    for (final UDealResponse d
        in (await _deals(
              tags: <TagDeal>[TagDeal.stay, TagDeal.active],
              organizationId: p.organizationId,
              mine: false,
              from: _utc(now),
              to: _utc(now).add(const Duration(days: 1)),
              overlapping: true,
              all: true,
            )).result ??
            <UDealResponse>[]) {
      if (d.currency == _currency) occupied += d.quantity;
    }
    final Map<String, URecentUserItem> guests = <String, URecentUserItem>{
      for (final UDealResponse d in recent.where((UDealResponse d) => d.currency == _currency)) d.clientId: _recent(d),
    };
    return _of(
      UHotelDashboardResponse(
        generatedAt: now,
        guestsCount: s.clients,
        newGuestsCount: s.newClients,
        hotelsCount: hotels.length,
        hotelRoomsCount: rooms,
        hotelRoomsAvailableCount: (rooms - occupied).clamp(0, rooms),
        hotelRoomsOccupiedCount: occupied,
        hotelOccupancyRate: rooms == 0 ? 0 : (occupied * 1000 / rooms).round() / 10,
        reservationsCount: recent.length < 100 ? recent.length : s.clients,
        recentGuests: guests.values.take(8).toList(),
        hotelsByCity: <UHotelCityItem>[for (final MapEntry<String, int> e in cities.entries) UHotelCityItem(name: e.key, count: e.value)],
      ),
    );
  }

  static URecentUserItem _recent(UDealResponse d) {
    final UUserResponse? u = _client(d);
    return URecentUserItem(id: d.clientId, displayName: u?.displayName ?? d.jsonData.guests.firstOrNull?.fullName ?? "-", userName: u?.userName, phoneNumber: u?.phoneNumber, createdAt: d.createdAt);
  }

  static Future<UResponse<UHotelNightAuditResponse>> readNightAudit(UHotelNightAuditParams p) async {
    final DateTime day = _utc(p.date ?? DateTime.now());
    final DateTime next = day.add(const Duration(days: 1));
    final UListingResponse l = await _listing(p.hotelId, media: false);
    // From the day before, so the ones who leave today are in it too.
    final List<UDealResponse> deals =
        (await _deals(
          tags: <TagDeal>[TagDeal.stay],
          any: <TagDeal>[TagDeal.requested, TagDeal.active, TagDeal.completed, TagDeal.noShow],
          listingId: p.hotelId,
          from: day.subtract(const Duration(days: 1)),
          to: next,
          overlapping: true,
          all: true,
        )).result ??
        <UDealResponse>[];
    double balance(UDealResponse d) =>
        (d.steps ?? <UDealStepResponse>[]).where((UDealStepResponse s) => _isBill(s) && _isPending(s)).fold(0, (double a, UDealStepResponse s) => a + s.amountMinor! + (s.jsonData.lateFeeMinor ?? 0));
    DateTime start(UDealResponse d) => _utc(_day(d.startAt!));
    DateTime end(UDealResponse d) => _utc(_day(d.endAt!));
    UHotelAuditItem item(UDealResponse d) => UHotelAuditItem(
      reservationId: d.id,
      checkInDate: _day(d.startAt!),
      checkOutDate: _day(d.endAt!),
      reservationCode: d.code,
      guestName: d.jsonData.guests.firstOrNull?.fullName ?? d.client?.displayName,
      roomTitle: d.unit?.title,
      roomNumber: d.jsonData.room,
      balance: balance(d),
    );
    List<UHotelAuditItem> items(bool Function(UDealResponse d) test) => deals.where(test).map(item).toList();
    bool sold(UDealResponse d) => _statusOf(d) == TagDeal.active || _statusOf(d) == TagDeal.completed;
    bool tonight(UDealResponse d) => !start(d).isAfter(day) && end(d).isAfter(day);
    final List<UListingUnitResponse> units = (l.units ?? <UListingUnitResponse>[]).where((UListingUnitResponse u) => _isRoom(u) && !u.tags.contains(TagListingUnit.outOfService)).toList();
    final int total = units.fold(0, (int a, UListingUnitResponse u) => a + u.quantity);
    final int occupied = deals.where((UDealResponse d) => sold(d) && tonight(d)).fold(0, (int a, UDealResponse d) => a + d.quantity);
    return _of(
      UHotelNightAuditResponse(
        date: DateTime(day.year, day.month, day.day),
        lastAuditDate: l.jsonData.place?.lastAuditAt,
        totalRooms: total,
        occupiedRooms: occupied,
        occupancy: total == 0 ? 0 : (occupied * 1000 / total).round() / 10,
        roomRevenue: deals.where((UDealResponse d) => sold(d) && tonight(d)).fold(0, (double a, UDealResponse d) => a + (d.amountMinor ?? 0) / end(d).difference(start(d)).inDays.clamp(1, 1000)),
        openBalance: deals.where(sold).fold(0, (double a, UDealResponse d) => a + balance(d)),
        arrivals: items((UDealResponse d) => _isOpen(d) && start(d) == day && !d.tags.contains(TagDeal.checkedIn)),
        departures: items((UDealResponse d) => sold(d) && end(d) == day),
        inHouse: items((UDealResponse d) => _statusOf(d) == TagDeal.active && d.tags.contains(TagDeal.checkedIn) && end(d).isAfter(day)),
        noShows: items((UDealResponse d) => _statusOf(d) == TagDeal.noShow && start(d) == day),
        dirtyUnits: <UHotelRoomUnitItem>[
          for (final UListingUnitResponse u in units)
            for (final UUnitRoom x in u.jsonData.rooms.where((UUnitRoom x) => x.condition == TagListingUnit.roomDirty))
              UHotelRoomUnitItem(roomId: u.id, number: x.number, status: x.condition.number, roomTitle: u.title),
        ],
      ),
    );
  }

  /// Closes a day: accepted guests who did not come by its end become no-shows, and the place remembers the day.
  static Future<UResponse<UHotelNightAuditResponse>> closeNightAudit(UHotelNightAuditParams p) async {
    final DateTime day = _utc(p.date ?? DateTime.now());
    final List<UDealResponse> missing =
        (await _deals(tags: <TagDeal>[TagDeal.stay, TagDeal.active], listingId: p.hotelId, from: day, to: day.add(const Duration(days: 1)), all: true)).result ?? <UDealResponse>[];
    for (final UDealResponse d in missing.where((UDealResponse d) => !d.tags.contains(TagDeal.checkedIn) && d.startAt!.toUtc().isBefore(DateTime.now().toUtc()))) {
      await _change1(UDealUpdateParams(id: d.id, status: TagDeal.noShow));
    }
    final UPlaceInfo place = (await _listing(p.hotelId, media: false)).jsonData.place ?? UPlaceInfo();
    await _update(UListingUpdateParams(id: p.hotelId, place: UPlaceInfo.fromMap(<String, dynamic>{...place.toMap(), "lastAuditAt": day.toIso8601String()})));
    return readNightAudit(p);
  }

  static Future<UResponse<List<UHotelGuestExportItem>>> exportGuests(UHotelGuestExportParams p) async {
    final List<UDealResponse> deals =
        (await _deals(
          tags: <TagDeal>[TagDeal.stay],
          any: <TagDeal>[TagDeal.active, TagDeal.completed],
          listingId: p.hotelId,
          from: _utc(p.fromDate),
          to: _utc(p.toDate).add(const Duration(days: 1)),
          overlapping: true,
          all: true,
        )).result ??
        <UDealResponse>[];
    return _of(<UHotelGuestExportItem>[
      for (final UHotelReservationResponse r in deals.map((UDealResponse d) => _reservation(d, invoices: false)))
        for (final UReservationGuestJson g
            in r.jsonData.guests.isEmpty ? <UReservationGuestJson>[UReservationGuestJson(fullName: r.jsonData.guestName ?? "-", phoneNumber: r.jsonData.guestPhone)] : r.jsonData.guests)
          UHotelGuestExportItem(
            checkInDate: r.checkInDate,
            checkOutDate: r.checkOutDate,
            fullName: g.fullName,
            reservationCode: r.jsonData.reservationCode,
            roomTitle: r.room?.title,
            roomNumber: r.jsonData.roomNumber,
            nationalCode: g.nationalCode,
            nationality: g.nationality,
            passportNumber: g.passportNumber,
            birthDate: g.birthDate,
            fatherName: g.fatherName,
            gender: g.gender,
            phoneNumber: g.phoneNumber,
          ),
    ]);
  }
}

/// The dorm half of [_Lodging].
abstract final class _Dorms {
  static const Map<int, (String, String, int)> _meals = <int, (String, String, int)>{101: ("M-B", "breakfast", 7 * 60), 102: ("M-L", "lunch", 12 * 60 + 30), 103: ("M-D", "dinner", 19 * 60 + 30)};

  // ---------- Dorms ----------

  static UDormResponse _dorm(UListingResponse l, {bool rooms = true}) {
    final UPlaceInfo? place = l.jsonData.place;
    final List<UListingUnitResponse> units = l.units ?? <UListingUnitResponse>[];
    final List<UListingUnitResponse> beds = units.where(_Lodging._isBed).toList();
    final List<UListingUnitResponse> machines = units.where((UListingUnitResponse u) => u.tags.contains(TagListingUnit.machine)).toList();
    final List<TagProperty> kind = l.property?.tags ?? <TagProperty>[];
    return UDormResponse(
      id: l.id,
      createdAt: l.createdAt,
      title: l.title,
      cityCode: _Lodging._cityCodeOf(l),
      creatorId: l.creatorId,
      organizationId: l.organizationId,
      adminUserIds: l.adminUserIds,
      address: place?.address ?? l.jsonData.address ?? _Lodging._regionTitle(l),
      phoneNumber: place?.phoneNumber,
      averageScore: l.rating?.average ?? 0,
      commentCount: l.rating?.count ?? 0,
      minMonthlyRent: l.amountMinor?.toDouble(),
      bedCount: beds.length,
      availableBedCount: beds.where((UListingUnitResponse u) => u.tags.contains(TagListingUnit.available) && !_taken(l, u)).length,
      media: l.media,
      rooms: !rooms ? null : <UDormRoomResponse>[for (final UListingUnitResponse u in units.where(_Lodging._isRoom)) _room(l, u, dorm: _dorm(l, rooms: false))],
      beds: !rooms ? null : <UDormBedResponse>[for (final UListingUnitResponse u in beds) _bed(l, u)],
      tags: <int>[
        if (kind.contains(TagProperty.womenOnly)) TagDorm.girls.number,
        if (kind.contains(TagProperty.menOnly)) TagDorm.boys.number,
        // The states have the same numbers for hotels and dorms.
        ..._Lodging._state(l),
        ..._Lodging._named(TagProperty.features, (TagProperty t) => t.number, l.property?.features.numbers ?? <int>[], TagDorm.amenities).numbers,
        ...?place?.options,
      ],
      jsonData: UDormJson(
        detail1: l.jsonData.detail1,
        detail2: l.jsonData.detail2,
        description: l.jsonData.description,
        policies: place?.policies,
        highlights: place?.highlights ?? <String>[],
        rules: l.jsonData.rules,
        requiredDocuments: l.jsonData.requiredDocuments,
        nearbyUniversity: place?.nearbyUniversity,
        universityWalkMinutes: place?.universityWalkMinutes,
        visitingHours: place?.visitingHours,
        curfewTime: place?.curfewTime,
        minimumStayMonths: l.jsonData.minimumTermMonths,
        howToGetThere: place?.howToGetThere,
        nearby: l.property?.jsonData.nearby ?? <UPlaceNearby>[],
        faqs: l.jsonData.faqs,
        website: place?.website,
        whatsapp: place?.whatsapp,
        instagram: place?.instagram,
        telegram: place?.telegram,
        latitude: l.latitude,
        longitude: l.longitude,
        laundryMachines: machines.map((UListingUnitResponse u) => u.title ?? u.code).toList(),
        laundrySlotMinutes: machines.firstOrNull?.jsonData.booking?.slotMinutes,
      ),
    );
  }

  /// Whether someone lives in the bed today; known when the listing was read with its calendar.
  static bool _taken(UListingResponse l, UListingUnitResponse u) {
    final DateTime now = DateTime.now();
    return u.tags.contains(TagListingUnit.reserved) ||
        (l.calendar?.busy ?? <UBusyRange>[]).any((UBusyRange b) => b.unitId == u.id && b.startAt != null && b.endAt != null && !b.startAt!.isAfter(now) && b.endAt!.isAfter(now));
  }

  static UListingCalendarArgs get _today => UListingCalendarArgs(from: _Lodging._utc(DateTime.now()), days: 1);

  static UBookingRules _slots(int from, int to, int minutes) => UBookingRules(
    period: TagListing.perSlot,
    slotMinutes: minutes,
    hours: <UWeeklyHours>[for (int d = 0; d < 7; d++) UWeeklyHours(day: d, fromMinute: from, toMinute: to)],
  );

  static UListingUnitParams _machine(String title, int minutes) => UListingUnitParams(
    code: _Lodging._code("W"),
    title: title,
    quantity: 1,
    capacity: 1,
    amountMinor: 0,
    tags: const <TagListingUnit>[TagListingUnit.machine, TagListingUnit.residentsOnly, TagListingUnit.instantBook],
    booking: _slots(8 * 60, 22 * 60, minutes),
  );

  static Future<UResponse<String>> createDorm(UDormCreateParams p) async => _Lodging._ok(
    await UServices.listing.create(
      p: UListingCreateParams(
        tags: <TagListing>[TagListing.property, TagListing.rent, TagListing.byOwner, ..._Lodging._included(p.tags)],
        country: TagCountry.iran,
        currency: _Lodging._currency,
        id: p.id,
        detail1: p.detail1 ?? "",
        detail2: p.detail2 ?? "",
        adminUserIds: p.adminUserIds,
        organizationId: p.organizationId,
        title: p.title,
        description: p.description,
        regionId: await _Lodging._regionOf(p.cityCode),
        latitude: p.latitude,
        longitude: p.longitude,
        address: p.address,
        faqs: p.faqs,
        rules: p.rules,
        requiredDocuments: p.requiredDocuments,
        minimumTermMonths: p.minimumStayMonths ?? 1,
        depositMonths: 0,
        booking: const UBookingRules(period: TagListing.perMonth),
        property: UPropertyParams(tags: <TagProperty>[..._Lodging._dormTags(p.tags), ..._Lodging._dormFeaturesOf(p.tags)], nearby: p.nearby),
        units: <UListingUnitParams>[for (final String m in p.laundryMachines ?? <String>[]) _machine(m, p.laundrySlotMinutes ?? 60)],
        place: UPlaceInfo(
          address: p.address,
          cityCode: p.cityCode.nullIfEmpty(),
          phoneNumber: p.phoneNumber.nullIfEmpty(),
          website: p.website.nullIfEmpty(),
          whatsapp: p.whatsapp.nullIfEmpty(),
          instagram: p.instagram.nullIfEmpty(),
          telegram: p.telegram.nullIfEmpty(),
          policies: p.policies.nullIfEmpty(),
          howToGetThere: p.howToGetThere.nullIfEmpty(),
          highlights: p.highlights ?? <String>[],
          options: _Lodging._dormExtras(p.tags),
          visitingHours: p.visitingHours.nullIfEmpty(),
          curfewTime: p.curfewTime.nullIfEmpty(),
          nearbyUniversity: p.nearbyUniversity.nullIfEmpty(),
          universityWalkMinutes: p.universityWalkMinutes,
        ),
      ),
    ),
  );

  static Future<UEmptyResponse> updateDorm(UDormUpdateParams p) async {
    final UListingResponse l = await _Lodging._listing(p.id, media: false);
    final List<int> now = _dorm(l, rooms: false).tags;
    final List<int> tags = _Lodging._change(now, p.tags, p.addTags, p.removeTags);
    final TagListing? status = _Lodging._statusFor(now, tags);
    if (status != null && p.title == null && p.description == null) {
      return _Lodging._update(UListingUpdateParams(id: p.id, status: status, rejectionReason: status == TagListing.changesRequired ? p.detail1.nullIfEmpty() ?? U.s.rejected : null));
    }
    final bool facts = p.tags != null || p.addTags != null || p.removeTags != null;
    final UPlaceInfo? place = l.jsonData.place;
    final List<UListingUnitResponse> machines = (l.units ?? <UListingUnitResponse>[]).where((UListingUnitResponse u) => u.tags.contains(TagListingUnit.machine)).toList();
    final List<TagListing> want = _Lodging._included(tags);
    final int minutes = p.laundrySlotMinutes ?? machines.firstOrNull?.jsonData.booking?.slotMinutes ?? 60;
    final List<String>? named = p.laundryMachines;
    return _Lodging._update(
      UListingUpdateParams(
        id: p.id,
        status: status,
        detail1: p.detail1,
        detail2: p.detail2,
        adminUserIds: p.adminUserIds,
        addAdminUserIds: p.addAdminUserIds,
        removeAdminUserIds: p.removeAdminUserIds,
        title: p.title,
        description: p.description,
        regionId: p.cityCode == null ? null : await _Lodging._regionOf(p.cityCode),
        latitude: p.latitude,
        longitude: p.longitude,
        address: p.address,
        faqs: p.faqs,
        rules: p.rules,
        requiredDocuments: p.requiredDocuments,
        minimumTermMonths: p.minimumStayMonths,
        addTags: facts ? want.where((TagListing t) => !l.included.contains(t)).toList() : null,
        removeTags: facts ? l.included.where((TagListing t) => !want.contains(t)).toList() : null,
        property: UPropertyParams(tags: facts ? <TagProperty>[..._Lodging._dormTags(tags), ..._Lodging._dormFeaturesOf(tags)] : null, nearby: p.nearby),
        units: named == null
            ? null
            : <UListingUnitParams>[
                for (final String m in named.where((String m) => !machines.any((UListingUnitResponse u) => u.title == m))) _machine(m, minutes),
                for (final UListingUnitResponse u in machines.where((UListingUnitResponse u) => named.contains(u.title) && u.jsonData.booking?.slotMinutes != minutes))
                  UListingUnitParams(id: u.id, code: u.code, booking: _slots(8 * 60, 22 * 60, minutes)),
              ],
        removeUnitIds: named == null ? null : machines.where((UListingUnitResponse u) => !named.contains(u.title)).map((UListingUnitResponse u) => u.id).toList(),
        place: UPlaceInfo(
          address: p.address ?? place?.address,
          cityCode: p.cityCode.nullIfEmpty() ?? place?.cityCode,
          phoneNumber: p.phoneNumber ?? place?.phoneNumber,
          email: place?.email,
          website: p.website ?? place?.website,
          whatsapp: p.whatsapp ?? place?.whatsapp,
          instagram: p.instagram ?? place?.instagram,
          telegram: p.telegram ?? place?.telegram,
          policies: p.policies ?? place?.policies,
          howToGetThere: p.howToGetThere ?? place?.howToGetThere,
          highlights: p.highlights ?? place?.highlights ?? <String>[],
          options: facts ? _Lodging._dormExtras(tags) : place?.options ?? <int>[],
          visitingHours: p.visitingHours ?? place?.visitingHours,
          curfewTime: p.curfewTime ?? place?.curfewTime,
          nearbyUniversity: p.nearbyUniversity ?? place?.nearbyUniversity,
          universityWalkMinutes: p.universityWalkMinutes ?? place?.universityWalkMinutes,
          lastAuditAt: place?.lastAuditAt,
        ),
      ),
    );
  }

  static Future<UResponse<List<UDormResponse>>> readDorms(UDormReadParams p) async {
    final List<int> tags = p.tags ?? <int>[];
    final UResponse<List<UListingResponse>> r = await _Lodging._listings(
      manage: p.manage ?? false,
      ids: p.ids ?? <String>[],
      transaction: TagListing.rent,
      kinds: _Lodging._dormKind,
      features: _Lodging._dormFeaturesOf(tags),
      min: p.minRent,
      max: p.maxRent,
      organizationId: p.organizationId,
      query: p.title,
      regionId: await _Lodging._regionOf(p.cityCode),
      size: p.pageSize,
      page: p.pageNumber,
      media: p.selectorArgs?.media != null,
      calendar: _today,
    );
    bool fits(UDormResponse d) =>
        (p.availableOnly != true || d.availableBedCount > 0) && (p.cityCode.isNullOrEmpty() || d.cityCode == p.cityCode) && tags.where((int t) => !TagDorm.amenities.numbers.contains(t)).every(d.tags.contains);
    final List<UDormResponse> list = <UDormResponse>[for (final UListingResponse l in r.result ?? <UListingResponse>[]) _dorm(l)].where(fits).toList();
    return UResponse<List<UDormResponse>>(
      result: list,
      status: r.status,
      message: r.message,
      pageSize: r.pageSize,
      pageCount: r.pageCount,
      totalCount: list.length < (r.result?.length ?? 0) ? list.length : r.totalCount,
    );
  }

  static Future<UResponse<UDormResponse>> readDormById(UIdParams p) async => _Lodging._of(_dorm(await _Lodging._listing(p.id, calendar: _today)));

  static Future<UEmptyResponse> deleteDorm(UIdParams p) => _Lodging.deleteHotel(p);

  // ---------- Rooms and beds ----------

  static const Map<String, String> _names = <String, String>{"double_": "double", "dorm": "shared"};
  static const Map<String, String> _back = <String, String>{"double": "double_", "shared": "dorm"};

  /// The running contracts of each bed.
  static Future<Map<String, List<UDormBedContractResponse>>> _contractsOf(List<UListingResponse> places) async {
    final Map<String, List<UDormBedContractResponse>> all = <String, List<UDormBedContractResponse>>{};
    final List<UResponse<List<UDormBedContractResponse>>> read = await Future.wait(
      places.length > 1
          // One reading for all the dorms the caller works in.
          ? <Future<UResponse<List<UDormBedContractResponse>>>>[readDormBedContract(UDormBedContractReadParams(activeOnly: true, pageSize: 5000))]
          : <Future<UResponse<List<UDormBedContractResponse>>>>[for (final UListingResponse l in places) readDormBedContract(UDormBedContractReadParams(dormId: l.id, activeOnly: true, pageSize: 5000))],
    );
    for (final UResponse<List<UDormBedContractResponse>> r in read) {
      for (final UDormBedContractResponse c in r.result ?? <UDormBedContractResponse>[]) {
        all.putIfAbsent(c.bedId, () => <UDormBedContractResponse>[]).add(c);
      }
    }
    return all;
  }

  static UDormRoomResponse _room(UListingResponse l, UListingUnitResponse u, {UDormResponse? dorm, bool beds = true, Map<String, List<UDormBedContractResponse>>? contracts}) {
    _Lodging._listingOf[u.id] = l.id;
    return UDormRoomResponse(
      id: u.id,
      createdAt: u.createdAt,
      // Rooms of the same kind share a title, so the number on the door goes with it.
      title: RegExp(r"^\d+$").hasMatch(u.code) && !(u.title ?? "").toLatinNumber().contains(u.code) ? "${u.title ?? U.s.room} · ${UFormat.digits(u.code)}" : u.title ?? u.code,
      capacity: u.capacity ?? 1,
      dormId: l.id,
      dorm: dorm,
      media: u.media,
      creatorId: u.creatorId,
      adminUserIds: u.adminUserIds,
      tags: _Lodging._named(TagListingUnit.details, (TagListingUnit t) => t.number, u.tags.numbers, TagDormRoom.values, _back).numbers,
      beds: !beds
          ? null
          : <UDormBedResponse>[
              for (final UListingUnitResponse b in l.units ?? <UListingUnitResponse>[])
                if (b.parentId == u.id) _bed(l, b, room: false, contracts: contracts == null ? null : contracts[b.id] ?? <UDormBedContractResponse>[]),
            ],
      jsonData: UDormRoomJson(detail1: u.jsonData.detail1, detail2: u.jsonData.detail2, description: u.jsonData.description, floor: u.floor, sizeSquareMeters: u.areaM2),
    );
  }

  static UDormBedResponse _bed(UListingResponse l, UListingUnitResponse u, {bool room = true, List<UDormBedContractResponse>? contracts}) {
    _Lodging._listingOf[u.id] = l.id;
    final UListingUnitResponse? parent = l.units?.where((UListingUnitResponse x) => x.id == u.parentId).firstOrNull;
    return UDormBedResponse(
      id: u.id,
      createdAt: u.createdAt,
      title: u.title ?? u.code,
      deposit: (u.jsonData.depositMinor ?? 0).toDouble(),
      monthlyRent: (u.amountMinor ?? l.amountMinor ?? 0).toDouble(),
      roomId: u.parentId ?? "",
      room: room && parent != null ? _room(l, parent, dorm: _dorm(l, rooms: false), beds: false) : null,
      media: u.media,
      contracts: contracts,
      creatorId: u.creatorId,
      adminUserIds: u.adminUserIds,
      tags: _Lodging._named(TagListingUnit.details, (TagListingUnit t) => t.number, u.tags.numbers, TagDormBed.values, _back).numbers,
      jsonData: UDormBedJson(detail1: u.jsonData.detail1, detail2: u.jsonData.detail2, description: u.jsonData.description),
    );
  }

  static List<TagListingUnit> _roomTags(List<int> tags) => <TagListingUnit>[
    TagListingUnit.room,
    ..._Lodging._named(TagDormRoom.values, (TagDormRoom t) => t.number, tags, TagListingUnit.values, _names),
  ];

  static List<TagListingUnit> _bedTags(List<int> tags) => <TagListingUnit>[TagListingUnit.bed, ..._Lodging._named(TagDormBed.values, (TagDormBed t) => t.number, tags, TagListingUnit.values, _names)];

  static Future<UResponse<String>> createDormRoom(UDormRoomCreateParams p) => _Lodging._saveUnit(
    p.dormId,
    UListingUnitParams(
      code: _Lodging._code("R"),
      title: p.title,
      capacity: p.capacity,
      description: p.description,
      floor: p.floor,
      areaM2: p.sizeSquareMeters,
      tags: _roomTags(p.tags),
      status: TagListingUnit.available,
    ),
  );

  static Future<UEmptyResponse> updateDormRoom(UDormRoomUpdateParams p) async {
    final UListingUnitResponse u = await _Lodging._unit(p.id);
    final String listingId = _Lodging._listingOf[p.id]!;
    final List<int> now = _room(await _Lodging._listing(listingId, media: false), u).tags;
    await _Lodging._saveUnit(
      listingId,
      UListingUnitParams(
        id: u.id,
        code: u.code,
        title: p.title,
        capacity: p.capacity,
        description: p.description,
        floor: p.floor,
        areaM2: p.sizeSquareMeters,
        tags: p.tags == null && p.addTags == null && p.removeTags == null ? null : _roomTags(_Lodging._change(now, p.tags, p.addTags, p.removeTags)),
      ),
    );
    return _Lodging._done;
  }

  static Future<List<UListingResponse>> _places(String? dormId, String? unitId, bool? manage, {bool media = true}) async => dormId != null
      ? <UListingResponse>[await _Lodging._listing(dormId, calendar: _today, media: media)]
      : unitId != null
      ? <UListingResponse>[await _Lodging._listing(await _Lodging._listingOfUnit(unitId), calendar: _today, media: media)]
      : (await _Lodging._listings(manage: manage ?? false, transaction: TagListing.rent, kinds: _Lodging._dormKind, size: 200, media: media, calendar: _today)).result ?? <UListingResponse>[];

  static Future<UResponse<List<UDormRoomResponse>>> readDormRooms(UDormRoomReadParams p) async {
    final List<UListingResponse> places = await _places(p.dormId, p.ids?.firstOrNull, p.manage);
    final Map<String, List<UDormBedContractResponse>>? contracts = p.selectorArgs?.beds?.contract == null ? null : await _contractsOf(places);
    return _Lodging._page(
      <UDormRoomResponse>[
            for (final UListingResponse l in places)
              for (final UListingUnitResponse u in (l.units ?? <UListingUnitResponse>[]).where(_Lodging._isRoom)) _room(l, u, dorm: _dorm(l, rooms: false), contracts: contracts),
          ]
          .where((UDormRoomResponse r) => (p.ids.isNullOrEmpty() || p.ids!.contains(r.id)) && (p.title.isNullOrEmpty() || r.title.contains(p.title!)) && (p.tags ?? <int>[]).every(r.tags.contains))
          .toList(),
      p.pageSize,
      p.pageNumber,
    );
  }

  static Future<UResponse<UDormRoomResponse>> readDormRoomById(UIdParams p) async =>
      _Lodging._of((await readDormRooms(UDormRoomReadParams(ids: <String>[p.id], manage: true))).result?.firstOrNull ?? _Lodging._missing());

  /// A room goes with its beds.
  static Future<UEmptyResponse> deleteDormRoom(UIdParams p) async {
    final UListingResponse l = await _Lodging._listing(await _Lodging._listingOfUnit(p.id), media: false);
    final List<String> beds = (l.units ?? <UListingUnitResponse>[]).where((UListingUnitResponse u) => u.parentId == p.id).map((UListingUnitResponse u) => u.id).toList();
    if (beds.isNotEmpty) await _Lodging._removeUnits(beds);
    return _Lodging._removeUnits(<String>[p.id]);
  }

  static Future<UResponse<String>> createDormBed(UDormBedCreateParams p) async {
    final UListingUnitResponse room = await _Lodging._unit(p.roomId);
    return _Lodging._saveUnit(
      _Lodging._listingOf[p.roomId]!,
      UListingUnitParams(
        code: _Lodging._code("B"),
        parentCode: room.code,
        title: p.title,
        capacity: 1,
        amountMinor: p.monthlyRent.round(),
        depositMinor: p.deposit.round(),
        description: p.description,
        tags: _bedTags(p.tags),
        status: TagListingUnit.available,
      ),
    );
  }

  static Future<UEmptyResponse> updateDormBed(UDormBedUpdateParams p) async {
    final UListingUnitResponse u = await _Lodging._unit(p.id);
    final String listingId = _Lodging._listingOf[p.id]!;
    final UListingResponse l = await _Lodging._listing(listingId, media: false);
    await _Lodging._saveUnit(
      listingId,
      UListingUnitParams(
        id: u.id,
        code: u.code,
        parentCode: l.units?.where((UListingUnitResponse x) => x.id == (p.roomId ?? u.parentId)).firstOrNull?.code,
        title: p.title,
        amountMinor: p.monthlyRent?.round(),
        depositMinor: p.deposit?.round(),
        description: p.description,
        tags: p.tags == null && p.addTags == null && p.removeTags == null ? null : _bedTags(_Lodging._change(_bed(l, u).tags, p.tags, p.addTags, p.removeTags)),
      ),
    );
    return _Lodging._done;
  }

  static Future<UResponse<List<UDormBedResponse>>> readDormBeds(UDormBedReadParams p) async {
    final List<UListingResponse> places = await _places(p.dormId, p.roomId ?? p.ids?.firstOrNull, p.manage);
    final Map<String, List<UDormBedContractResponse>>? contracts = p.selectorArgs?.contract == null ? null : await _contractsOf(places);
    final List<UDormBedResponse> beds = <UDormBedResponse>[
      for (final UListingResponse l in places)
        for (final UListingUnitResponse u in (l.units ?? <UListingUnitResponse>[]).where(_Lodging._isBed))
          _bed(l, u, contracts: contracts == null ? null : contracts[u.id] ?? <UDormBedContractResponse>[]),
    ];
    return _Lodging._page(
      beds
          .where(
            (UDormBedResponse b) =>
                (p.ids.isNullOrEmpty() || p.ids!.contains(b.id)) &&
                (p.roomId == null || b.roomId == p.roomId) &&
                (p.title.isNullOrEmpty() || b.title.contains(p.title!)) &&
                b.monthlyRent >= (p.minMonthlyRent ?? 0) &&
                b.monthlyRent <= (p.maxMonthlyRent ?? double.infinity) &&
                b.deposit >= (p.minDeposit ?? 0) &&
                b.deposit <= (p.maxDeposit ?? double.infinity) &&
                (p.tags ?? <int>[]).every(b.tags.contains),
          )
          .toList(),
      p.pageSize,
      p.pageNumber,
    );
  }

  static Future<UResponse<UDormBedResponse>> readDormBedById(UIdParams p) async =>
      _Lodging._of((await readDormBeds(UDormBedReadParams(ids: <String>[p.id], manage: true))).result?.firstOrNull ?? _Lodging._missing());

  static Future<UEmptyResponse> deleteDormBed(UIdParams p) => _Lodging._removeUnits(<String>[p.id]);

  // ---------- Contracts ----------

  static const List<TagDeal> _tenancy = <TagDeal>[TagDeal.tenancy];

  static UDormBedContractResponse _contract(UDealResponse d, {bool invoices = true}) {
    final UListingResponse? l = d.listing;
    final Iterable<UDealStepResponse> steps = d.steps ?? <UDealStepResponse>[];
    final UDealStepResponse? deposit = steps.where((UDealStepResponse s) => s.tags.contains(TagDealStep.rentDeposit)).firstOrNull;
    final UDealContact? guardian = d.jsonData.contacts.where((UDealContact c) => c.kind == TagDeal.contactGuardian).firstOrNull;
    final UDealContact? emergency = d.jsonData.contacts.where((UDealContact c) => c.kind == TagDeal.contactEmergency).firstOrNull;
    final TagDeal status = _Lodging._statusOf(d);
    final DateTime start = _Lodging._day(d.startAt ?? d.createdAt);
    final DateTime end = _Lodging._day(d.endAt ?? d.startAt ?? d.createdAt);
    final bool settled = status == TagDeal.completed;
    final double kept = (deposit?.jsonData.deductedMinor ?? 0).toDouble();
    final double held = (deposit?.amountMinor ?? 0).toDouble();
    final UListingUnitResponse? unit = l?.units?.where((UListingUnitResponse u) => u.id == d.unitId).firstOrNull ?? d.unit;
    final int? relation = TagDormBedContract.relations.where((TagDormBedContract t) => t.titleFa == emergency?.relation || t.name == emergency?.relation).firstOrNull?.number;
    return UDormBedContractResponse(
      id: d.id,
      createdAt: d.createdAt,
      startDate: start,
      endDate: end,
      deposit: held,
      rent: (d.amountMinor ?? 0).toDouble(),
      userId: d.clientId,
      user: _Lodging._client(d),
      bedId: d.unitId ?? "",
      bed: l == null || unit == null ? null : _bed(l, unit),
      creatorId: d.creatorId,
      isActive: status == TagDeal.active && !start.isAfter(DateTime.now()) && end.isAfter(DateTime.now().subtract(const Duration(days: 1))),
      adminUserIds: d.adminUserIds,
      tags: <int>[TagDormBedContract.monthly.number, if (settled || status == TagDeal.cancelled) TagDormBedContract.settled.number, ?relation],
      invoices: invoices ? _bills(d) : null,
      jsonData: UDormBedContractJson(
        detail1: d.jsonData.detail1,
        detail2: d.jsonData.detail2,
        settledAt: settled ? d.completedAt : null,
        deductions: kept,
        deductionReason: deposit?.jsonData.note,
        depositRefund: settled ? held - kept : null,
        bedHistory: <UContractBedChange>[
          for (final (int i, UDealUnitChange c) in d.jsonData.unitHistory.indexed)
            if (c.unitId != null) UContractBedChange(bedId: c.unitId!, from: i == 0 ? start : _Lodging._day(d.jsonData.unitHistory[i - 1].until), to: _Lodging._day(c.until)),
        ],
        guardianName: guardian?.fullName,
        guardianPhone: guardian?.phoneNumber,
        emergencyName: emergency?.fullName,
        emergencyPhone: emergency?.phoneNumber,
        applicationId: d.tags.contains(TagDeal.byProvider) ? null : d.id,
        damageInvoiceId: steps.where((UDealStepResponse s) => s.tags.contains(TagDealStep.damage)).firstOrNull?.id,
        checkInChecklist: d.jsonData.checkInItems,
        checkOutChecklist: d.jsonData.checkOutItems,
      ),
    );
  }

  static List<UDealContact>? _contacts(String? guardian, String? guardianPhone, String? emergency, String? emergencyPhone, TagDormBedContract? relation) {
    final List<UDealContact> list = <UDealContact>[
      if (guardian.isNotNullOrEmpty() && guardianPhone.isNotNullOrEmpty()) UDealContact(kind: TagDeal.contactGuardian, fullName: guardian!, phoneNumber: guardianPhone!),
      if (emergency.isNotNullOrEmpty() && emergencyPhone.isNotNullOrEmpty()) UDealContact(fullName: emergency!, phoneNumber: emergencyPhone!, relation: relation?.name),
    ];
    return list.isEmpty ? null : list;
  }

  static int _months(DateTime from, DateTime to) => (to.difference(from).inDays / 30.4).ceil().clamp(1, 60);

  static Future<UResponse<String>> createDormBedContract(UDormBedContractCreateParams p) async {
    final DateTime start = _Lodging._utc(p.startDate);
    final DateTime end = _Lodging._utc(p.endDate);
    final List<UDealContact>? contacts = _contacts(p.guardianName, p.guardianPhone, p.emergencyName, p.emergencyPhone, p.emergencyRelation);
    final bool daily = p.tags.contains(TagDormBedContract.daily.number);
    final bool once = daily || p.tags.contains(TagDormBedContract.singleInvoice.number);
    // The rent of a contract by the day is for all its days together.
    final int? rent = p.rent == null ? null : (daily ? p.rent! * end.difference(start).inDays : p.rent!).round();
    if (p.applicationId != null) {
      await _Lodging._change1(UDealUpdateParams(id: p.applicationId!, unitId: p.bedId, amountMinor: rent, startAt: start, endAt: end, contacts: contacts));
      await _Lodging._change1(UDealUpdateParams(id: p.applicationId!, status: TagDeal.active));
      return _Lodging._of(p.applicationId!);
    }
    return _Lodging._ok(
      await UServices.deal.create(
        p: UDealCreateParams(
          tags: _tenancy,
          listingId: await _Lodging._listingOfUnit(p.bedId),
          unitId: p.bedId,
          clientId: p.userId,
          startAt: start,
          endAt: end,
          detail1: p.detail1 ?? "",
          detail2: p.detail2 ?? "",
          amountMinor: rent,
          depositMinor: p.deposit != null && p.deposit! > 0 ? p.deposit!.round() : null,
          latePercentPerDay: p.penaltyPrecentEveryDate?.toDouble(),
          singlePayment: once,
          contacts: contacts,
          application: UDealApplication(moveInAt: start, occupation: U.s.resident, months: _months(start, end)),
        ),
      ),
    );
  }

  static Future<UResponse<List<UDormBedContractResponse>>> readDormBedContract(UDormBedContractReadParams p) async {
    final DateTime now = DateTime.now();
    final DateTime today = _Lodging._utc(now);
    final bool settled = p.tags?.contains(TagDormBedContract.settled.number) ?? false;
    final UResponse<List<UDealResponse>> r = await _Lodging._deals(
      tags: _tenancy,
      any: settled
          ? <TagDeal>[TagDeal.completed]
          : p.activeOnly == true || p.upcomingOnly == true || p.expiringWithinDays != null
          ? <TagDeal>[TagDeal.active]
          : <TagDeal>[TagDeal.active, TagDeal.completed],
      ids: p.ids ?? <String>[],
      listingId: p.dormId,
      unitId: p.bedId,
      clientId: p.userId,
      from: p.upcomingOnly == true ? today.add(const Duration(days: 1)) : (p.startDate == null ? null : _Lodging._utc(p.startDate!)),
      to: p.activeOnly == true ? today.add(const Duration(days: 1)) : null,
      query: p.userName,
      all: true,
    );
    final List<UDormBedContractResponse> list =
        <UDormBedContractResponse>[
          for (final UDealResponse d in r.result ?? <UDealResponse>[])
            if (d.currency == _Lodging._currency && d.listing?.property?.tags.contains(TagProperty.dorm) != false) _contract(d),
        ].where((UDormBedContractResponse c) {
          final bool over = c.tags.contains(TagDormBedContract.settled.number) || c.endDate.isBefore(now);
          return (p.expiredOnly != true || over) &&
              (p.activeOnly != true || c.isActive) &&
              (p.expiringWithinDays == null || (!over && c.endDate.difference(now).inDays <= p.expiringWithinDays!)) &&
              (p.endDate == null || !c.endDate.isAfter(p.endDate!));
        }).toList();
    return _Lodging._page(list, p.pageSize, p.pageNumber);
  }

  static Future<UEmptyResponse> updateDormBedContract(UDormBedContractUpdateParams p) => _Lodging._change1(
    UDealUpdateParams(
      id: p.id,
      detail1: p.detail1,
      detail2: p.detail2,
      startAt: p.startDate == null ? null : _Lodging._utc(p.startDate!),
      endAt: p.endDate == null ? null : _Lodging._utc(p.endDate!),
      amountMinor: p.startDate == null && p.endDate == null ? null : p.rent?.round(),
      contacts: _contacts(p.guardianName, p.guardianPhone, p.emergencyName, p.emergencyPhone, p.emergencyRelation),
    ),
  );

  static Future<UResponse<dynamic>> deleteDormBedContract(UIdParams p) async {
    _Lodging._ok(await UServices.deal.delete(p: p));
    return _Lodging._of<dynamic>(null);
  }

  static Future<UEmptyResponse> renewDormBedContract(UDormBedContractRenewParams p) => _Lodging._change1(UDealUpdateParams(id: p.id, endAt: _Lodging._utc(p.endDate), amountMinor: p.rent?.round()));

  static Future<UEmptyResponse> transferDormBedContract(UDormBedContractTransferParams p) => _Lodging._change1(UDealUpdateParams(id: p.id, unitId: p.bedId, amountMinor: p.rent?.round()));

  /// Ends the contract on its last day, keeps the damage out of the deposit, and closes it.
  static Future<UEmptyResponse> settleDormBedContract(UDormBedContractSettleParams p) async {
    final UDealResponse d = await _Lodging._deal(p.id, TagDeal.tenancy);
    final DateTime? end = p.endDate == null ? null : _Lodging._utc(p.endDate!);
    if (end != null && d.endAt != null && d.startAt != null && end != _Lodging._utc(_Lodging._day(d.endAt!)) && end.isAfter(_Lodging._utc(_Lodging._day(d.startAt!)))) {
      await _Lodging._change1(UDealUpdateParams(id: p.id, endAt: end));
    }
    final UDealStepResponse? deposit = d.steps?.where((UDealStepResponse s) => s.tags.contains(TagDealStep.rentDeposit)).firstOrNull;
    if (deposit != null && (deposit.tags.contains(TagDealStep.held) || p.deductions > 0)) {
      await _Lodging._change1(
        UDealUpdateParams(
          id: p.id,
          step: UDealStepParams(
            id: deposit.id,
            deductMinor: deposit.tags.contains(TagDealStep.held) ? p.deductions.round() : null,
            note: p.deductions > 0 ? p.deductionReason.nullIfEmpty() ?? "${p.deductions.round()}" : null,
          ),
        ),
      );
    }
    return _Lodging._change1(UDealUpdateParams(id: p.id, status: TagDeal.completed));
  }

  static Future<UEmptyResponse> setContractChecklist(UDormBedContractChecklistParams p) =>
      _Lodging._change1(UDealUpdateParams(id: p.contractId, checkInItems: p.checkOut ? null : p.items, checkOutItems: p.checkOut ? p.items : null));

  static Future<UResponse<String>> printContract(UIdParams p) => _Lodging.printReservation(p);

  // ---------- Bills ----------

  static List<UDormBedInvoiceResponse> _bills(UDealResponse d) {
    final UDormBedContractResponse contract = _contract(d, invoices: false);
    return <UDormBedInvoiceResponse>[
      for (final UDealStepResponse s in (d.steps ?? <UDealStepResponse>[]).where(_Lodging._isBill))
        if (_Lodging._isOpen(d) || !_Lodging._isPending(s))
          UDormBedInvoiceResponse(
            id: s.id,
            createdAt: s.createdAt,
            debtAmount: s.amountMinor!.toDouble(),
            creditorAmount: 0,
            penaltyAmount: (s.jsonData.lateFeeMinor ?? 0).toDouble(),
            paidAmount: _Lodging._isPending(s) ? 0 : (s.amountMinor! + (s.jsonData.lateFeeMinor ?? 0)).toDouble(),
            dueDate: s.dueAt ?? s.createdAt,
            contract: contract,
            adminUserIds: d.adminUserIds,
            tags: <int>[
              if (s.tags.contains(TagDealStep.rentDeposit))
                TagDormBedInvoice.deposit.number
              else if (s.tags.contains(TagDealStep.monthlyRent))
                TagDormBedInvoice.rent.number
              else if (s.tags.contains(TagDealStep.damage))
                TagDormBedInvoice.damage.number
              else
                TagDormBedInvoice.service.number,
              if (_Lodging._isPending(s))
                TagDormBedInvoice.notPaid.number
              else ...<int>[TagDormBedInvoice.paid.number, if (s.jsonData.payment == null) TagDormBedInvoice.paidManual.number else TagDormBedInvoice.paidOnline.number],
            ],
            jsonData: UDormBedInvoiceJson(
              penaltyPrecentEveryDate: s.jsonData.latePercentPerDay?.round(),
              detail1: s.jsonData.title ?? s.jsonData.note,
              detail2: s.jsonData.note,
              dueReminded: s.tags.contains(TagDealStep.reminded),
              overdueReminded: s.tags.contains(TagDealStep.late),
            ),
          ),
    ];
  }

  static TagDealStep _stage(List<int> tags) =>
      tags.contains(TagDormBedInvoice.damage.number) ? TagDealStep.damage : (tags.contains(TagDormBedInvoice.rent.number) ? TagDealStep.monthlyRent : TagDealStep.charge);

  static Future<UResponse<String>> createDormBedInvoice(UDormBedInvoiceCreateParams p) async {
    final TagDormBedInvoice kind = TagDormBedInvoice.kinds.where((TagDormBedInvoice t) => p.tags.contains(t.number)).firstOrNull ?? TagDormBedInvoice.service;
    final UResponse<String> r = await _Lodging._addBill(
      p.contractId,
      p.detail1.nullIfEmpty() ?? kind.localizedTitle,
      _stage(p.tags),
      p.debtAmount,
      p.dueDate,
      note: p.detail2,
      lateFee: p.penaltyPrecentEveryDate,
    );
    if (!p.tags.contains(TagDormBedInvoice.notPaid.number) && TagDormBedInvoice.payments.numbers.any(p.tags.contains)) {
      final UDealStepResponse? added = (await _Lodging._deal(
        p.contractId,
        TagDeal.tenancy,
      )).steps?.where((UDealStepResponse s) => s.tags.contains(_stage(p.tags)) && _Lodging._isPending(s)).lastOrNull;
      if (added != null) await _Lodging._payBill(added.id, TagDeal.tenancy);
    }
    return r;
  }

  static Future<UResponse<List<UDormBedInvoiceResponse>>> readDormBedInvoice(UDormBedInvoiceReadParams p) async {
    final UResponse<List<UDealResponse>> r = await _Lodging._deals(
      tags: _tenancy,
      any: <TagDeal>[TagDeal.active, TagDeal.completed],
      ids: <String>[?p.contractId],
      listingId: p.dormId,
      clientId: p.userId,
      all: true,
    );
    final List<UDormBedInvoiceResponse> list =
        <UDormBedInvoiceResponse>[
            for (final UDealResponse d in r.result ?? <UDealResponse>[])
              if (d.currency == _Lodging._currency && d.listing?.property?.tags.contains(TagProperty.dorm) != false) ..._bills(d),
          ].where((UDormBedInvoiceResponse i) {
            final bool open = i.tags.contains(TagDormBedInvoice.notPaid.number);
            return (p.ids.isNullOrEmpty() || p.ids!.contains(i.id)) &&
                (p.isPaid == null || p.isPaid == !open) &&
                (p.isOverdue != true || (open && i.dueDate.isBefore(DateTime.now()))) &&
                (p.minDueDate == null || !i.dueDate.isBefore(p.minDueDate!)) &&
                (p.maxDueDate == null || !i.dueDate.isAfter(p.maxDueDate!)) &&
                i.debtAmount >= (p.minDebtAmount ?? 0) &&
                i.debtAmount <= (p.maxDebtAmount ?? double.infinity) &&
                (p.tags ?? <int>[]).every(i.tags.contains);
          }).toList()
          ..sort((UDormBedInvoiceResponse a, UDormBedInvoiceResponse b) => p.isPaid ?? false ? b.dueDate.compareTo(a.dueDate) : a.dueDate.compareTo(b.dueDate));
    return _Lodging._page(list, p.pageSize, p.pageNumber);
  }

  /// Marks a bill paid at the desk, or moves its date; what was agreed is not rewritten, so another amount is a new bill.
  static Future<UEmptyResponse> updateDormBedInvoice(UDormBedInvoiceUpdateParams p) async {
    final String id = p.id!;
    final String dealId = await _Lodging._dealOfStep(id, TagDeal.tenancy);
    final List<int> tags = <int>[...?p.tags, ...?p.addTags];
    final bool paid = tags.any((int t) => t == TagDormBedInvoice.paid.number || t == TagDormBedInvoice.paidManual.number || t == TagDormBedInvoice.paidOnline.number);
    return _Lodging._change1(
      UDealUpdateParams(
        id: dealId,
        step: UDealStepParams(
          id: id,
          done: paid ? true : (tags.contains(TagDormBedInvoice.notPaid.number) ? false : null),
          note: p.detail1,
          dueAt: p.dueDate == null ? null : _Lodging._utc(p.dueDate!),
        ),
      ),
    );
  }

  static Future<UResponse<dynamic>> deleteDormBedInvoice(UIdParams p) async {
    await _Lodging._change1(UDealUpdateParams(id: await _Lodging._dealOfStep(p.id, TagDeal.tenancy), removeStepId: p.id));
    return _Lodging._of<dynamic>(null);
  }

  static Future<UEmptyResponse> payDormBedInvoice(UIdParams p) => _Lodging._payBill(p.id, TagDeal.tenancy);

  static Future<UEmptyResponse> splitDormBedInvoice(UDormBedInvoiceSplitParams p) async => _Lodging._change1(
    UDealUpdateParams(
      id: await _Lodging._dealOfStep(p.id, TagDeal.tenancy),
      step: UDealStepParams(id: p.id, splitInto: p.count),
    ),
  );

  static Future<UResponse<String>> printInvoice(UIdParams p) => _Lodging.printReservation(p);

  // ---------- Applications: tenancies the dorm has not answered yet, or answered after they were asked for ----------

  static Future<UResponse<String>> createApplication(UDormApplicationCreateParams p) async => _Lodging._ok(
    await UServices.deal.create(
      p: UDealCreateParams(
        tags: _tenancy,
        listingId: p.dormId,
        clientId: p.userId == _Lodging._me ? null : p.userId,
        message: p.detail1.nullIfEmpty(),
        application: UDealApplication(
          moveInAt: _Lodging._utc(p.desiredStartDate),
          occupation: U.s.resident,
          months: p.desiredEndDate == null ? 6 : _months(p.desiredStartDate, p.desiredEndDate!),
        ),
      ),
    ),
  );

  static UDormApplicationResponse _application(UDealResponse d) {
    final TagDeal status = _Lodging._statusOf(d);
    final UUserResponse? client = _Lodging._client(d);
    return UDormApplicationResponse(
      id: d.id,
      createdAt: d.createdAt,
      desiredStartDate: _Lodging._day(d.startAt ?? d.createdAt),
      desiredEndDate: d.endAt == null ? null : _Lodging._day(d.endAt!),
      dormId: d.listingId ?? "",
      userId: d.clientId,
      dormTitle: d.listing?.title,
      userName: client?.displayName,
      phoneNumber: client?.phoneNumber,
      waitlistPosition: d.waitlistPosition,
      detail1: d.jsonData.message,
      reviewNote: d.jsonData.reason,
      bedId: d.unitId,
      contractId: status == TagDeal.active || status == TagDeal.completed ? d.id : null,
      creatorId: d.creatorId,
      documents: <UDormApplicationDocument>[
        for (final UDealDocument x in d.jsonData.documents)
          UDormApplicationDocument(title: x.title, url: d.media?.where((UMediaResponse m) => m.id == x.mediaId).firstOrNull?.url, approved: x.approved),
      ],
      tags: switch (status) {
        TagDeal.requested => <int>[if (d.tags.contains(TagDeal.waitlisted)) TagDormApplication.waitlisted.number else TagDormApplication.pending.number],
        TagDeal.active || TagDeal.completed => <int>[TagDormApplication.approved.number, TagDormApplication.converted.number],
        _ => <int>[TagDormApplication.rejected.number],
      },
    );
  }

  static Future<UResponse<List<UDormApplicationResponse>>> readApplications(UDormApplicationReadParams p) async {
    final List<int> tags = p.tags ?? <int>[];
    final List<TagDeal> any = <TagDeal>[
      if (tags.contains(TagDormApplication.pending.number) || tags.contains(TagDormApplication.waitlisted.number)) TagDeal.requested,
      if (tags.contains(TagDormApplication.approved.number) || tags.contains(TagDormApplication.converted.number)) ...<TagDeal>[TagDeal.active, TagDeal.completed],
      if (tags.contains(TagDormApplication.rejected.number)) ...<TagDeal>[TagDeal.declined, TagDeal.cancelled, TagDeal.expired],
    ];
    final UResponse<List<UDealResponse>> r = await _Lodging._deals(
      tags: _tenancy,
      any: any.isEmpty ? null : any,
      listingId: p.dormId,
      clientId: p.userId,
      mine: p.mine ? true : null,
      media: true,
      all: true,
    );
    return _Lodging._page(
      <UDormApplicationResponse>[
        for (final UDealResponse d in r.result ?? <UDealResponse>[])
          // A contract the desk made was never applied for.
          if (d.currency == _Lodging._currency && !d.tags.contains(TagDeal.byProvider) && d.listing?.property?.tags.contains(TagProperty.dorm) != false) _application(d),
      ].where((UDormApplicationResponse a) => tags.every(a.tags.contains)).toList(),
      p.pageSize,
      p.pageNumber,
    );
  }

  static Future<UEmptyResponse> reviewApplication(UDormApplicationReviewParams p) async {
    if (p.documentApprovals != null) {
      final UDealResponse d = await _Lodging._deal(p.id, TagDeal.tenancy);
      await _Lodging._change1(
        UDealUpdateParams(
          id: p.id,
          documents: <UDealDocument>[
            for (final (int i, UDealDocument x) in d.jsonData.documents.indexed)
              UDealDocument(title: x.title, mediaId: x.mediaId, note: x.note, approved: p.documentApprovals!.elementAtOrNull(i) ?? x.approved),
          ],
        ),
      );
    }
    if (p.status == TagDormApplication.waitlisted.number) return _Lodging._change1(UDealUpdateParams(id: p.id, waitlisted: true));
    if (p.status == TagDormApplication.pending.number) return _Lodging._change1(UDealUpdateParams(id: p.id, waitlisted: false));
    if (p.status == TagDormApplication.rejected.number) return _Lodging._change1(UDealUpdateParams(id: p.id, status: TagDeal.declined, reason: p.reviewNote.nullIfEmpty() ?? U.s.rejected));
    if (p.bedId != null) await _Lodging._change1(UDealUpdateParams(id: p.id, unitId: p.bedId));
    return _Lodging._change1(UDealUpdateParams(id: p.id, status: TagDeal.active));
  }

  static Future<UEmptyResponse> deleteApplication(UIdParams p) => _Lodging.deleteHotelReservation(p);

  // ---------- Records: the announcements of the listing and the notes of the tenancies ----------

  static const Map<TagDealStep, TagDormRecord> _records = <TagDealStep, TagDormRecord>{
    TagDealStep.leave: TagDormRecord.nightLeave,
    TagDealStep.visitor: TagDormRecord.visitor,
    TagDealStep.violation: TagDormRecord.violation,
    TagDealStep.warning: TagDormRecord.warning,
    TagDealStep.inspection: TagDormRecord.inspection,
  };

  static UDormRecordResponse _notice(UListingResponse l, UAnnouncement a) => UDormRecordResponse(
    id: "notice|${l.id}|${a.id}",
    tags: <int>[TagDormRecord.announcement.number],
    title: a.title,
    body: a.text,
    date: a.eventAt ?? a.createdAt,
    createdAt: a.createdAt,
    dormId: l.id,
    dormTitle: l.title,
    creatorId: a.creatorId,
  );

  static UDormRecordResponse? _record(UDealResponse d, UDealStepResponse s) {
    final TagDormRecord? kind = _records.entries.where((MapEntry<TagDealStep, TagDormRecord> e) => s.tags.contains(e.key)).firstOrNull?.value;
    if (kind == null) return null;
    final bool asked = kind == TagDormRecord.nightLeave || kind == TagDormRecord.visitor;
    // The visitor and the last day are written in the note, one on each line.
    final List<String> note = (s.jsonData.note ?? "").split("\n");
    String? line(String mark) => note.where((String x) => x.startsWith(mark)).firstOrNull?.substring(mark.length).trim().nullIfEmpty();
    return UDormRecordResponse(
      id: "step|${d.id}|${s.id}",
      tags: <int>[
        kind.number,
        if (asked && _Lodging._isPending(s)) TagDormRecord.pending.number,
        if (asked && s.tags.contains(TagDealStep.skipped)) TagDormRecord.rejected.number,
        if (asked && s.tags.contains(TagDealStep.done)) TagDormRecord.approved.number,
      ],
      title: s.jsonData.title ?? kind.localizedTitle,
      body: note.where((String x) => !x.startsWith("👤") && !x.startsWith("☎") && !x.startsWith("→")).join("\n").nullIfEmpty(),
      visitorName: line("👤"),
      visitorPhone: line("☎"),
      date: s.dueAt ?? s.createdAt,
      endDate: DateTime.tryParse(line("→") ?? ""),
      createdAt: s.createdAt,
      dormId: d.listingId ?? "",
      dormTitle: d.listing?.title,
      userId: d.clientId,
      userName: _Lodging._client(d)?.displayName,
    );
  }

  static Future<UResponse<String>> createRecord(UDormRecordCreateParams p) async {
    if (p.tags.contains(TagDormRecord.announcement.number)) {
      await _Lodging._update(
        UListingUpdateParams(
          id: p.dormId,
          announcement: UAnnouncementParams(title: p.title, text: p.body.nullIfEmpty() ?? p.title, eventAt: p.date == null || p.date!.isBefore(DateTime.now()) ? null : p.date),
        ),
      );
      return _Lodging._of(p.dormId);
    }
    final TagDealStep stage = _records.entries.where((MapEntry<TagDealStep, TagDormRecord> e) => p.tags.contains(e.value.number)).firstOrNull?.key ?? TagDealStep.inspection;
    final String? userId = p.userId ?? _Lodging._me;
    final UDealResponse? stay = (await _Lodging._deals(tags: <TagDeal>[TagDeal.tenancy, TagDeal.active], listingId: p.dormId, clientId: userId, mine: userId == _Lodging._me)).result?.firstOrNull;
    if (stay == null) throw _Refused(UEmptyResponse(status: 404, message: U.s.thisPersonDoesNotLiveInThisDorm), null);
    await _Lodging._change1(
      UDealUpdateParams(
        id: stay.id,
        addSteps: <UDealStepAddParams>[
          UDealStepAddParams(
            title: p.title,
            kind: TagDealStep.note,
            stage: stage,
            dueAt: p.date,
            note: <String>[
              if (p.body.isNotNullOrEmpty()) p.body!,
              if (p.visitorName.isNotNullOrEmpty()) "👤 ${p.visitorName}",
              if (p.visitorPhone.isNotNullOrEmpty()) "☎ ${p.visitorPhone}",
              if (p.endDate != null) "→ ${p.endDate!.toIso8601String().split("T").first}",
            ].join("\n").nullIfEmpty(),
          ),
          if ((p.penalty ?? 0) > 0)
            UDealStepAddParams(
              title: p.title,
              kind: TagDealStep.payment,
              stage: TagDealStep.damage,
              amountMinor: p.penalty!.round(),
              dueAt: _Lodging._utc(DateTime.now().add(const Duration(days: 7))),
            ),
        ],
      ),
    );
    return _Lodging._of(stay.id);
  }

  static Future<UResponse<List<UDormRecordResponse>>> readRecords(UDormRecordReadParams p) async {
    final List<int> tags = p.tags ?? <int>[];
    final List<UListingResponse> places = tags.isNotEmpty && !tags.contains(TagDormRecord.announcement.number) ? <UListingResponse>[] : await _places(p.dormId, null, !p.mine, media: false);
    final List<UDealResponse> deals = tags.contains(TagDormRecord.announcement.number)
        ? <UDealResponse>[]
        : (await _Lodging._deals(tags: _tenancy, any: <TagDeal>[TagDeal.active, TagDeal.completed], listingId: p.dormId, clientId: p.mine ? _Lodging._me : p.userId, mine: p.mine, all: true)).result ??
              <UDealResponse>[];
    final List<UDormRecordResponse> list =
        <UDormRecordResponse>[
            for (final UListingResponse l in places)
              for (final UAnnouncement a in l.jsonData.announcements) _notice(l, a),
            for (final UDealResponse d in deals)
              if (d.currency == _Lodging._currency)
                for (final UDealStepResponse s in d.steps ?? <UDealStepResponse>[]) ?_record(d, s),
          ].where((UDormRecordResponse r) => tags.every(r.tags.contains) && (p.fromDate == null || !r.date.isBefore(p.fromDate!)) && (p.toDate == null || !r.date.isAfter(p.toDate!))).toList()
          ..sort((UDormRecordResponse a, UDormRecordResponse b) => b.date.compareTo(a.date));
    return _Lodging._page(list, p.pageSize, p.pageNumber);
  }

  static Future<UEmptyResponse> updateRecord(UDormRecordUpdateParams p) async {
    final List<String> id = p.id.split("|");
    if (id.first == "notice") {
      final UAnnouncement a = (await _Lodging._listing(id[1], media: false)).jsonData.announcements.firstWhere((UAnnouncement x) => x.id == id[2]);
      return _Lodging._update(
        UListingUpdateParams(
          id: id[1],
          removeAnnouncementId: a.id,
          announcement: UAnnouncementParams(title: p.title ?? a.title, text: p.body ?? a.text, eventAt: p.date ?? a.eventAt, rsvp: a.rsvp),
        ),
      );
    }
    final List<int> tags = <int>[...?p.tags, ...?p.addTags];
    final bool? answer = tags.contains(TagDormRecord.approved.number) ? true : (tags.contains(TagDormRecord.rejected.number) ? false : null);
    return _Lodging._change1(
      UDealUpdateParams(
        id: id[1],
        step: UDealStepParams(id: id[2], approve: answer, note: answer == null ? p.body : null),
      ),
    );
  }

  static Future<UEmptyResponse> deleteRecord(UIdParams p) {
    final List<String> id = p.id.split("|");
    return id.first == "notice" ? _Lodging._update(UListingUpdateParams(id: id[1], removeAnnouncementId: id[2])) : _Lodging._change1(UDealUpdateParams(id: id[1], removeStepId: id[2]));
  }

  // ---------- Meals and laundry: units with their own hours; the dish of a day is a day of the calendar ----------

  static bool _isMeal(UListingUnitResponse u) => u.tags.contains(TagListingUnit.meal);

  static int _mealKind(UListingUnitResponse u) {
    final int? byCode = _meals.entries.where((MapEntry<int, (String, String, int)> e) => e.value.$1 == u.code).firstOrNull?.key;
    final int from = u.jsonData.booking?.hours.firstOrNull?.fromMinute ?? 12 * 60;
    return byCode ?? (from < 11 * 60 ? 101 : (from < 17 * 60 ? 102 : 103));
  }

  static String _mealId(String unitId, DateTime day) => "$unitId|${day.toIso8601String().split("T").first}";

  static Future<UResponse<List<UDormMealResponse>>> readMeals(UDormMealReadParams p) async {
    final DateTime today = _Lodging._utc(DateTime.now());
    final DateTime from = p.fromDate == null || _Lodging._utc(p.fromDate!).isBefore(today) ? today : _Lodging._utc(p.fromDate!);
    final int days = p.toDate == null ? 7 : _Lodging._utc(p.toDate!).difference(from).inDays.clamp(0, 30) + 1;
    final UListingResponse l = await _Lodging._listing(
      p.dormId!,
      media: false,
      calendar: UListingCalendarArgs(from: from, days: days),
    );
    final List<UDealResponse> mine = _Lodging._signedIn
        ? (await _Lodging._deals(
                tags: <TagDeal>[TagDeal.booking],
                any: <TagDeal>[TagDeal.active, TagDeal.requested],
                listingId: p.dormId,
                clientId: _Lodging._me,
                mine: true,
                from: from.subtract(const Duration(days: 1)),
                all: true,
              )).result ??
              <UDealResponse>[]
        : <UDealResponse>[];
    final List<UDormMealResponse> list = <UDormMealResponse>[];
    for (int i = 0; i < days; i++) {
      final DateTime day = from.add(Duration(days: i));
      for (final UListingUnitResponse u in (l.units ?? <UListingUnitResponse>[]).where((UListingUnitResponse u) => _isMeal(u) && !u.tags.contains(TagListingUnit.outOfService))) {
        final UListingDayResponse? dish = l.calendar?.days.where((UListingDayResponse d) => d.unitId == u.id && _Lodging._utc(_Lodging._day(d.day)) == day).firstOrNull;
        if (dish?.tags.contains(TagListingDay.blocked) ?? false) continue;
        // The meal is eaten in the local day, a few hours apart from the UTC one.
        bool on(DateTime? at) => at != null && _Lodging._utc(at.toLocal()) == day;
        list.add(
          UDormMealResponse(
            id: _mealId(u.id, day),
            createdAt: u.createdAt,
            tags: <int>[_mealKind(u)],
            title: dish?.title ?? u.title ?? u.code,
            date: DateTime(day.year, day.month, day.day),
            price: (dish?.amountMinor ?? u.amountMinor ?? 0).toDouble(),
            dormId: l.id,
            capacity: dish?.capacity ?? u.quantity,
            reservedCount: (l.calendar?.busy ?? <UBusyRange>[]).where((UBusyRange b) => b.unitId == u.id && on(b.startAt)).fold(0, (int a, UBusyRange b) => a + b.quantity),
            reservedByMe: mine.any((UDealResponse d) => d.unitId == u.id && on(d.startAt)),
            jsonData: UBaseJson(),
          ),
        );
      }
    }
    return _Lodging._page(list.where((UDormMealResponse m) => (p.tags ?? <int>[]).every(m.tags.contains)).toList(), p.pageSize, p.pageNumber);
  }

  static UListingDayRange _dish(String unitId, DateTime day, {String? title, double? price, int? capacity, bool closed = false}) => UListingDayRange(
    from: _Lodging._utc(day),
    to: _Lodging._utc(day).add(const Duration(days: 1)),
    unitId: unitId,
    reset: true,
    status: closed ? TagListingDay.blocked : null,
    title: title,
    amountMinor: price?.round(),
    capacity: capacity,
  );

  static Future<UResponse<String>> createMeal(UDormMealCreateParams p) async {
    final int kind = _meals.keys.where(p.tags.contains).firstOrNull ?? 102;
    final (String code, String name, int from) = _meals[kind]!;
    UListingResponse l = await _Lodging._listing(p.dormId, media: false);
    UListingUnitResponse? unit() => l.units?.where((UListingUnitResponse u) => _isMeal(u) && _mealKind(u) == kind).firstOrNull;
    if (unit() == null) {
      await _Lodging._update(
        UListingUpdateParams(
          id: p.dormId,
          units: <UListingUnitParams>[
            UListingUnitParams(
              code: code,
              title: TagDormMeal.values.firstWhere((TagDormMeal t) => t.name == name).titleFa,
              quantity: p.capacity ?? 100,
              capacity: 1,
              amountMinor: p.price.round(),
              tags: const <TagListingUnit>[TagListingUnit.meal, TagListingUnit.residentsOnly, TagListingUnit.instantBook],
              booking: _slots(from, from + 90, 90),
            ),
          ],
        ),
      );
      l = await _Lodging._listing(p.dormId, media: false);
    }
    final String unitId = unit()!.id;
    await _Lodging._update(
      UListingUpdateParams(
        id: p.dormId,
        days: <UListingDayRange>[_dish(unitId, p.date, title: p.title, price: p.price, capacity: p.capacity)],
      ),
    );
    return _Lodging._of(_mealId(unitId, _Lodging._utc(p.date)));
  }

  static Future<UEmptyResponse> updateMeal(UDormMealUpdateParams p) async {
    final List<String> id = p.id.split("|");
    final DateTime was = DateTime.parse(id[1]);
    final DateTime day = p.date ?? was;
    final String listingId = await _Lodging._listingOfUnit(id[0]);
    return _Lodging._update(
      UListingUpdateParams(
        id: listingId,
        days: <UListingDayRange>[
          if (_Lodging._utc(was) != _Lodging._utc(day)) _dish(id[0], was, closed: true),
          _dish(id[0], day, title: p.title, price: p.price, capacity: p.capacity),
        ],
      ),
    );
  }

  static Future<UEmptyResponse> deleteMeal(UIdParams p) async {
    final List<String> id = p.id.split("|");
    return _Lodging._update(UListingUpdateParams(id: await _Lodging._listingOfUnit(id[0]), days: <UListingDayRange>[_dish(id[0], DateTime.parse(id[1]), closed: true)]));
  }

  static Future<UResponse<String>> createBooking(UDormBookingCreateParams p) async {
    String? unitId;
    DateTime? at = p.startAt;
    if (p.mealId != null) {
      final List<String> id = p.mealId!.split("|");
      unitId = id[0];
      final DateTime day = _Lodging._utc(DateTime.parse(id[1]));
      // The server knows the hour of the meal in the dorm's own time zone.
      final UListingResponse l = await _Lodging._listing(
        p.dormId,
        media: false,
        calendar: UListingCalendarArgs(from: day, unitId: unitId, days: 1),
      );
      at = l.calendar?.slots?.where((UBookingSlot s) => s.free > 0).firstOrNull?.startAt;
      if (at == null) throw _Refused(UEmptyResponse(status: 409, message: U.s.thisTimeIsNoLongerFree), null);
    } else {
      final UListingResponse l = await _Lodging._listing(p.dormId, media: false);
      final Iterable<UListingUnitResponse> machines = (l.units ?? <UListingUnitResponse>[]).where((UListingUnitResponse u) => u.tags.contains(TagListingUnit.machine));
      unitId = (machines.where((UListingUnitResponse u) => u.title == p.resource).firstOrNull ?? machines.firstOrNull)?.id;
      if (unitId == null) throw _Refused(UEmptyResponse(status: 404, message: U.s.thereIsNoWashingMachineInThisDorm), null);
      // The nearest free slot of the machine to the time asked for.
      final UListingResponse day = await _Lodging._listing(
        p.dormId,
        media: false,
        calendar: UListingCalendarArgs(from: _Lodging._utc(at ?? DateTime.now()), unitId: unitId, days: 2),
      );
      final List<UBookingSlot> free = (day.calendar?.slots ?? <UBookingSlot>[]).where((UBookingSlot s) => s.free > 0).toList()
        ..sort((UBookingSlot a, UBookingSlot b) => a.startAt.difference(at ?? DateTime.now()).abs().compareTo(b.startAt.difference(at ?? DateTime.now()).abs()));
      if (free.isEmpty) throw _Refused(UEmptyResponse(status: 409, message: U.s.thisTimeIsNoLongerFree), null);
      at = free.first.startAt;
    }
    return _Lodging._ok(
      await UServices.deal.create(
        p: UDealCreateParams(tags: const <TagDeal>[TagDeal.booking], listingId: p.dormId, unitId: unitId, startAt: at.toUtc(), clientId: p.userId == _Lodging._me ? null : p.userId, adults: 1),
      ),
    );
  }

  static Future<UResponse<List<UDormBookingResponse>>> readBookings(UDormBookingReadParams p) async {
    final List<UDealResponse> deals =
        (await _Lodging._deals(
          tags: <TagDeal>[TagDeal.booking],
          listingId: p.dormId,
          clientId: p.mine ? _Lodging._me : p.userId,
          mine: p.mine,
          from: p.fromDate == null ? null : _Lodging._utc(p.fromDate!),
          to: p.toDate == null ? null : _Lodging._utc(p.toDate!).add(const Duration(days: 1)),
          all: true,
        )).result ??
        <UDealResponse>[];
    return _Lodging._page(
      <UDormBookingResponse>[
        for (final UDealResponse d in deals)
          if (d.currency == _Lodging._currency && d.unit != null) _booking(d, d.unit!),
      ].where((UDormBookingResponse b) => (p.tags ?? <int>[]).every(b.tags.contains) && (p.mealId == null || b.mealId == p.mealId)).toList(),
      p.pageSize,
      p.pageNumber,
    );
  }

  static UDormBookingResponse _booking(UDealResponse d, UListingUnitResponse unit) {
    final bool meal = _isMeal(unit);
    final TagDeal status = _Lodging._statusOf(d);
    final DateTime at = d.startAt ?? d.createdAt;
    return UDormBookingResponse(
      id: d.id,
      createdAt: d.createdAt,
      startAt: at,
      endAt: d.endAt,
      price: (d.amountMinor ?? 0).toDouble(),
      dormId: d.listingId ?? "",
      userId: d.clientId,
      userName: _Lodging._client(d)?.displayName,
      resource: meal ? null : unit.title,
      mealId: meal ? _mealId(unit.id, _Lodging._utc(at.toLocal())) : null,
      mealTitle: meal ? unit.title : null,
      creatorId: d.creatorId,
      tags: <int>[
        if (meal) TagDormBooking.meal.number else TagDormBooking.laundry.number,
        switch (status) {
          TagDeal.active || TagDeal.requested => TagDormBooking.reserved.number,
          TagDeal.completed => TagDormBooking.used.number,
          _ => TagDormBooking.cancelled.number,
        },
      ],
      jsonData: UDormBookingJson(),
    );
  }

  static Future<UEmptyResponse> cancelBooking(UIdParams p) => _Lodging._change1(UDealUpdateParams(id: p.id, status: TagDeal.cancelled, reason: U.s.cancelledByTheGuest));

  // ---------- Numbers ----------

  static Future<UResponse<UDormDashboardResponse>> readDormDashboard(UDashboardRangeParams p) async {
    final DateTime now = DateTime.now();
    final DateTime from = p.fromDate ?? DateTime(now.year, now.month - 11);
    final DateTime to = p.toDate ?? now;
    final List<UDormResponse> dorms = (await readDorms(UDormReadParams(manage: true, organizationId: p.organizationId, pageSize: 200))).result ?? <UDormResponse>[];
    final List<UDealResponse> deals =
        (await _Lodging._deals(tags: _tenancy, any: <TagDeal>[TagDeal.active, TagDeal.completed], organizationId: p.organizationId, mine: false, all: true)).result ?? <UDealResponse>[];
    final List<UDormBedContractResponse> contracts = <UDormBedContractResponse>[
      for (final UDealResponse d in deals)
        if (d.currency == _Lodging._currency && d.listing?.property?.tags.contains(TagProperty.dorm) != false) _contract(d),
    ];
    final List<UDormBedInvoiceResponse> bills = <UDormBedInvoiceResponse>[for (final UDormBedContractResponse c in contracts) ...?c.invoices];
    bool settled(UDormBedContractResponse c) => c.tags.contains(TagDormBedContract.settled.number);
    bool open(UDormBedInvoiceResponse i) => i.tags.contains(TagDormBedInvoice.notPaid.number);
    bool late(UDormBedInvoiceResponse i) => open(i) && i.dueDate.isBefore(now);
    final List<UDormBedContractResponse> active = contracts.where((UDormBedContractResponse c) => c.isActive).toList();
    final List<UDormBedContractResponse> ending = active.where((UDormBedContractResponse c) => c.endDate.difference(now).inDays <= 30).toList()
      ..sort((UDormBedContractResponse a, UDormBedContractResponse b) => a.endDate.compareTo(b.endDate));
    final int beds = dorms.fold(0, (int a, UDormResponse d) => a + d.bedCount);
    final int occupied = active.map((UDormBedContractResponse c) => c.bedId).toSet().length;
    final Map<String, int> cities = <String, int>{};
    for (final UDormResponse d in dorms) {
      final String city = UCountries.cityFullName(d.cityCode) ?? "-";
      cities[city] = (cities[city] ?? 0) + 1;
    }
    // Only the bills that are due count as money owed; the rents of the coming months do not.
    final List<UDormBedInvoiceResponse> due = bills.where((UDormBedInvoiceResponse i) => !i.dueDate.isAfter(to) && !i.dueDate.isBefore(from)).toList();
    double sum(Iterable<UDormBedInvoiceResponse> list, double Function(UDormBedInvoiceResponse i) of) => list.fold(0, (double a, UDormBedInvoiceResponse i) => a + of(i));
    return _Lodging._of(
      UDormDashboardResponse(
        generatedAt: now,
        residentsCount: active.map((UDormBedContractResponse c) => c.userId).toSet().length,
        newResidentsCount: active.where((UDormBedContractResponse c) => now.difference(c.startDate).inDays <= 30).length,
        dormsCount: dorms.length,
        dormRoomsCount: dorms.fold(0, (int a, UDormResponse d) => a + (d.rooms?.length ?? 0)),
        dormBedsCount: beds,
        dormBedsOccupiedCount: occupied,
        dormBedsAvailableCount: (beds - occupied).clamp(0, beds),
        dormOccupancyRate: beds == 0 ? 0 : (occupied * 1000 / beds).round() / 10,
        contractsCount: contracts.length,
        activeContractsCount: active.length,
        upcomingContractsCount: contracts.where((UDormBedContractResponse c) => !settled(c) && c.startDate.isAfter(now)).length,
        expiredContractsCount: contracts.where((UDormBedContractResponse c) => settled(c) || c.endDate.isBefore(now)).length,
        expiringSoonContractsCount: ending.length,
        invoicesCount: due.length,
        paidInvoicesCount: due.where((UDormBedInvoiceResponse i) => !open(i)).length,
        unpaidInvoicesCount: due.where(open).length,
        overdueInvoicesCount: bills.where(late).length,
        totalDebt: sum(due, (UDormBedInvoiceResponse i) => i.debtAmount),
        totalPaid: sum(due, (UDormBedInvoiceResponse i) => i.paidAmount),
        totalPenalty: sum(due, (UDormBedInvoiceResponse i) => i.penaltyAmount),
        totalOutstanding: sum(due.where(open), (UDormBedInvoiceResponse i) => i.debtAmount + i.penaltyAmount),
        monthlyRevenue: <UDormBedInvoiceChartResponse>[
          for (DateTime m = DateTime(from.year, from.month); !m.isAfter(to); m = DateTime(m.year, m.month + 1))
            _month(m, due.where((UDormBedInvoiceResponse i) => i.dueDate.year == m.year && i.dueDate.month == m.month).toList()),
        ],
        expiringContracts: <UExpiringContractItem>[
          for (final UDormBedContractResponse c in ending.take(10))
            UExpiringContractItem(id: c.id, userName: c.user?.displayName, bedTitle: c.bed?.title ?? "-", dormTitle: c.bed?.room?.dorm?.title ?? "-", endDate: c.endDate, rent: c.rent),
        ],
        overdueInvoices: <UOverdueInvoiceItem>[
          for (final UDormBedInvoiceResponse i in (bills.where(late).toList()..sort((UDormBedInvoiceResponse a, UDormBedInvoiceResponse b) => a.dueDate.compareTo(b.dueDate))).take(10))
            UOverdueInvoiceItem(
              id: i.id,
              userName: i.contract?.user?.displayName,
              debtAmount: i.debtAmount,
              paidAmount: i.paidAmount,
              penaltyAmount: i.penaltyAmount,
              dueDate: i.dueDate,
              daysOverdue: now.difference(i.dueDate).inDays,
            ),
        ],
        recentContracts: <URecentContractItem>[
          for (final UDormBedContractResponse c in (<UDormBedContractResponse>[
            ...contracts,
          ]..sort((UDormBedContractResponse a, UDormBedContractResponse b) => b.createdAt.compareTo(a.createdAt))).take(8))
            URecentContractItem(
              id: c.id,
              userName: c.user?.displayName,
              bedTitle: c.bed?.title ?? "-",
              dormTitle: c.bed?.room?.dorm?.title ?? "-",
              startDate: c.startDate,
              endDate: c.endDate,
              rent: c.rent,
              createdAt: c.createdAt,
            ),
        ],
        recentResidents: <String, URecentUserItem>{for (final UDealResponse d in deals.take(30)) d.clientId: _Lodging._recent(d)}.values.take(8).toList(),
        dormsByCity: <UDormCityItem>[for (final MapEntry<String, int> e in cities.entries) UDormCityItem(name: e.key, count: e.value)],
      ),
    );
  }

  static UDormBedInvoiceChartResponse _month(DateTime m, List<UDormBedInvoiceResponse> bills) {
    double sum(double Function(UDormBedInvoiceResponse i) of) => bills.fold(0, (double a, UDormBedInvoiceResponse i) => a + of(i));
    return UDormBedInvoiceChartResponse(
      month: "${m.year}-${m.month.toString().padLeft(2, "0")}",
      totalDebt: sum((UDormBedInvoiceResponse i) => i.debtAmount),
      totalPaid: sum((UDormBedInvoiceResponse i) => i.paidAmount),
      totalPenalty: sum((UDormBedInvoiceResponse i) => i.penaltyAmount),
      totalRemaining: sum((UDormBedInvoiceResponse i) => i.debtAmount + i.penaltyAmount - i.paidAmount),
      invoiceCount: bills.length,
    );
  }
}
