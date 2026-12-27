import "package:u/utilities.dart";

/// Numbers, prices, distances and dates in the interface language: Persian digits and separators in Persian, Latin ones elsewhere.
/// `UFormat.money(3250000, CurrencyCode.euro)` → "€32,500"
abstract class UFormat {
  static bool get _persian => UApp.locale() == "fa";

  static String digits(String s) => _persian ? s.toPersianNumber() : s;

  /// The browser and the system of a user-agent text, like «Chrome · macOS»; an app without them gives only its system, or nothing.
  static String device(String? agent) {
    final String a = agent ?? "";
    String? of(Map<String, String> names) => names.entries.where((MapEntry<String, String> e) => a.contains(e.key)).firstOrNull?.value;
    return <String?>[
      of(const <String, String>{"Edg": "Edge", "OPR/": "Opera", "SamsungBrowser": "Samsung Internet", "Firefox": "Firefox", "FxiOS": "Firefox", "CriOS": "Chrome", "Chrome": "Chrome", "Safari": "Safari"}),
      of(const <String, String>{"iPhone": "iPhone", "iPad": "iPad", "iOS": "iOS", "Android": "Android", "Windows": "Windows", "Mac": "macOS", "CrOS": "ChromeOS", "Linux": "Linux"}),
    ].whereType<String>().join(" · ");
  }

  /// Keeps a code, a number plate or a phone number in its own order inside right-to-left text.
  static String ltr(String s) => s.isEmpty ? s : "\u2066$s\u2069";

  static String number(num value, {int decimals = 0}) {
    final List<String> parts = value.abs().toStringAsFixed(decimals).split(".");
    final String whole = parts.first.replaceAllMapped(RegExp(r"\B(?=(\d{3})+(?!\d))"), (Match _) => _persian ? "٬" : ",");
    final String text = parts.length > 1 && int.parse(parts[1]) != 0 ? "$whole${_persian ? "٫" : "."}${parts[1]}" : whole;
    return value < 0 ? "\u2066-${digits(text)}\u2069" : digits(text);
  }

  static String symbol(CurrencyCode c) => switch (c) {
    CurrencyCode.euro => "€",
    CurrencyCode.usDollar => r"$",
    CurrencyCode.britishPound => "£",
    CurrencyCode.turkishLira => _worded ? U.s.lira : "₺",
    CurrencyCode.iranianRial => U.s.rial,
    CurrencyCode.uaeDirham => U.s.dirham,
    CurrencyCode.armenianDram => U.s.dram,
    CurrencyCode.azerbaijaniManat => U.s.manat,
  };

  static bool get _worded => _persian || UApp.locale() == "ar";

  static String get _comma => _worded ? "،" : ",";

  /// Words one after the other with the comma of the language; empty ones are left out.
  static String list(Iterable<String?> items) => items.where((String? x) => (x ?? "").isNotEmpty).join("$_comma ");

  /// How many minor units one major unit has: 100 cents in a euro, none in a rial.
  static int minorUnits(CurrencyCode c) => c == CurrencyCode.iranianRial ? 1 : 100;

  /// A price kept in minor units, e.g. 38500000 cents → "€385,000". A sign joins the number; a word stands after it.
  static String money(int? amountMinor, CurrencyCode currency) => amountMinor == null ? "—" : _price(number(toMajor(amountMinor, currency), decimals: minorUnits(currency) == 1 ? 0 : 2), currency);

  /// A short price for map pins and chips: €385K, €1.2M.
  static String moneyShort(int? amountMinor, CurrencyCode currency) {
    if (amountMinor == null) return "—";
    final double major = toMajor(amountMinor, currency);
    final String gap = _persian ? " " : "";
    return _price(
      major >= 1000000
          ? "${number(major / 1000000, decimals: 1)}$gap${U.s.millionShort}"
          : major >= 100000
          ? "${number(major / 1000)}$gap${U.s.thousandShort}"
          : number(major),
      currency,
    );
  }

  static String _price(String n, CurrencyCode c) {
    final String s = symbol(c);
    return _worded || s.length > 1 ? "$n $s" : (n.startsWith("\u2066-") ? "\u2066-$s${n.substring(2)}" : "$s$n");
  }

  static double toMajor(int amountMinor, CurrencyCode currency) => amountMinor / minorUnits(currency);

  static int toMinor(double amount, CurrencyCode currency) => (amount * minorUnits(currency)).round();

  /// A percentage: 62 → "62%" ("٪۶۲" in Persian).
  static String percent(num value, {int decimals = 0}) => _persian ? "٪${number(value, decimals: decimals)}" : "${number(value, decimals: decimals)}%";

  /// How long ago, in the user's language: «just now», «10 minutes ago», «yesterday», «3 days ago», then the date.
  static String timeAgo(DateTime at) {
    final Duration d = DateTime.now().difference(at.toLocal());
    if (d.inMinutes < 1) return U.s.justNow;
    if (d.inHours < 1) return U.s.minutesAgo(d.inMinutes);
    if (d.inDays < 1) return U.s.hoursAgo(d.inHours);
    if (d.inDays == 1) return U.s.yesterday;
    if (d.inDays < 7) return U.s.daysAgo(d.inDays);
    return date(at);
  }

  static String month(int m) => <String>[
    U.s.january,
    U.s.february,
    U.s.march,
    U.s.april,
    U.s.may,
    U.s.june,
    U.s.july,
    U.s.august,
    U.s.september,
    U.s.october,
    U.s.november,
    U.s.december,
  ][m - 1];

  static String weekday(DateTime d) => <String>[U.s.monday, U.s.tuesday, U.s.wednesday, U.s.thursday, U.s.friday, U.s.saturday, U.s.sunday][d.toLocal().weekday - 1];

  /// «13 December».
  static String dayMonth(DateTime d) => digits("${d.toLocal().day} ${month(d.toLocal().month)}");

  /// «13 December 2026».
  static String date(DateTime d) => digits("${d.toLocal().day} ${month(d.toLocal().month)} ${d.toLocal().year}");

  /// «December 2026».
  static String monthYear(DateTime d) => digits("${month(d.toLocal().month)} ${d.toLocal().year}");

  /// «17:00».
  static String time(DateTime d) => minuteOfDay(d.toLocal().hour * 60 + d.toLocal().minute);

  /// 1050 → «17:30».
  static String minuteOfDay(int m) => digits("${(m ~/ 60).toString().padLeft(2, "0")}:${(m % 60).toString().padLeft(2, "0")}");

  /// «Today 17:00», «Tomorrow 10:00», or «Sunday 13 December, 17:00».
  static String dateTime(DateTime d) {
    final DateTime l = d.toLocal();
    final DateTime now = DateTime.now();
    final int days = DateTime.utc(l.year, l.month, l.day).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    return switch (days) {
      0 => "${U.s.today} ${time(d)}",
      1 => "${U.s.tomorrow} ${time(d)}",
      -1 => "${U.s.yesterday} ${time(d)}",
      _ => "${weekday(d)} ${dayMonth(d)}$_comma ${time(d)}",
    };
  }

  /// «28 to 31 December», «30 December to 2 January».
  static String dateRange(DateTime a, DateTime b) =>
      U.s.fromTo(a.toLocal().month == b.toLocal().month && a.toLocal().year == b.toLocal().year ? digits("${a.toLocal().day}") : dayMonth(a), dayMonth(b));

  /// A length of time from minutes: «45 min», «3 hours», «2 days».
  static String duration(int minutes) => minutes < 60 ? U.s.minutesCount(number(minutes)) : (minutes < 1440 ? U.s.hoursCount((minutes / 60).round()) : U.s.daysCount((minutes / 1440).round()));

  /// A running clock: «24:10», «1:02:45».
  static String clock(Duration d) {
    String two(int n) => n.toString().padLeft(2, "0");
    return digits("${d.inHours > 0 ? "${d.inHours}:" : ""}${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}");
  }

  /// A distance in metres: «600 m», «1.2 km», or in miles.
  static String distance(num meters, {DistanceUnit unit = DistanceUnit.kilometer}) {
    if (unit == DistanceUnit.mile) return U.s.milesCount(number(meters / 1609.344, decimals: meters < 160934 ? 1 : 0));
    return meters < 1000 ? U.s.metersCount(number(meters)) : U.s.kilometersCount(number(meters / 1000, decimals: meters < 100000 ? 1 : 0));
  }
}
