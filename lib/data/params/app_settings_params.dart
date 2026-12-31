part of "../data.dart";

class UAppVersionUpdateParams {
  UAppVersionUpdateParams({
    required this.platform,
    required this.latestBuildNumber,
    required this.minBuildNumber,
    this.latestVersionName,
    this.description,
    this.links = const <UAppVersionLink>[],
    this.app,
  });

  factory UAppVersionUpdateParams.fromMap(Map<String, dynamic> json) => UAppVersionUpdateParams(
    platform: TagAppVersion.values.fromNumericIdOrThrow(json["platform"]),
    latestBuildNumber: json["latestBuildNumber"],
    minBuildNumber: json["minBuildNumber"],
    latestVersionName: json["latestVersionName"],
    description: json["description"],
    links: json["links"] == null ? <UAppVersionLink>[] : List<UAppVersionLink>.from(json["links"].map((dynamic x) => UAppVersionLink.fromMap(x))),
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
  );

  final TagAppVersion platform;

  /// The version of every app without its own when null.
  final TagApp? app;
  final int latestBuildNumber;
  final int minBuildNumber;
  final String? latestVersionName;
  final String? description;
  final List<UAppVersionLink> links;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "platform": platform.number,
    if (app != null) "app": app!.number,
    "latestBuildNumber": latestBuildNumber,
    "minBuildNumber": minBuildNumber,
    "latestVersionName": latestVersionName,
    "description": description,
    "links": List<dynamic>.from(links.map((UAppVersionLink x) => x.toMap())),
  };
}
