part of "../data.dart";

/// An item as an app sees it: only what is published.
class UCatalogNode {
  UCatalogNode({required this.id, required this.type, required this.code, required this.order, required this.body, this.parentCode, this.revision, this.isOpen});

  factory UCatalogNode.fromMap(Map<String, dynamic> json) => UCatalogNode(
    id: json["id"],
    type: json["type"],
    code: json["code"],
    parentCode: json["parentCode"],
    order: json["order"],
    body: json["body"],
    revision: json["revision"],
    isOpen: json["open"],
  );

  final String id;
  final String type;
  final String code;
  final String? parentCode;
  final int order;

  /// The fields of its type, by their keys. A field that the app does not know is simply not used.
  final Map<String, dynamic> body;

  /// Of a branch: goes up when anything in it changes.
  final int? revision;

  /// Of a branch: free, or bought by this user.
  final bool? isOpen;

  bool get isBranch => revision != null;

  /// A text that is written in several languages: in [language], else in English, else in any.
  String text(String key, [String? language]) {
    final dynamic value = body[key];
    if (value is String) return value;
    if (value is! Map<String, dynamic> || value.isEmpty) return "";
    return value[language ?? UApp.locale()] ?? value["en"] ?? value.values.first;
  }

  Map<String, dynamic> toMap() => <String, dynamic>{"id": id, "type": type, "code": code, "parentCode": parentCode, "order": order, "body": body, "revision": revision, "open": isOpen};
}

class UCatalogOutlineResponse {
  UCatalogOutlineResponse({required this.version, this.items});

  factory UCatalogOutlineResponse.fromMap(Map<String, dynamic> json) => UCatalogOutlineResponse(
    version: json["version"],
    items: json["items"] == null ? null : <UCatalogNode>[for (final dynamic i in json["items"]) UCatalogNode.fromMap(i)],
  );

  final String version;

  /// Null when the version that was sent is still the latest.
  final List<UCatalogNode>? items;

  Map<String, dynamic> toMap() => <String, dynamic>{"version": version, "items": items?.map((UCatalogNode n) => n.toMap()).toList()};
}

class UCatalogBranchResponse {
  UCatalogBranchResponse({required this.revision, required this.items});

  factory UCatalogBranchResponse.fromMap(Map<String, dynamic> json) =>
      UCatalogBranchResponse(revision: json["revision"], items: <UCatalogNode>[for (final dynamic i in json["items"]) UCatalogNode.fromMap(i)]);

  final int revision;
  final List<UCatalogNode> items;

  Map<String, dynamic> toMap() => <String, dynamic>{"revision": revision, "items": items.map((UCatalogNode n) => n.toMap()).toList()};
}

/// One field of a type of content; the panel makes its form out of these.
class UCatalogField {
  UCatalogField({required this.key, required this.title, required this.kind, this.isRequired = false, this.hint, this.options = const <String>[], this.type, this.fields = const <UCatalogField>[]});

  factory UCatalogField.fromMap(Map<String, dynamic> json) => UCatalogField(
    key: json["key"],
    title: json["title"],
    kind: TagCatalogField.values.fromNumericIdOrThrow(json["kind"]),
    isRequired: json["required"] ?? false,
    hint: json["hint"],
    options: List<String>.from(json["options"] ?? const <String>[]),
    type: json["type"],
    fields: <UCatalogField>[for (final dynamic f in json["fields"] ?? const <dynamic>[]) UCatalogField.fromMap(f)],
  );

  final String key;
  final String title;
  final TagCatalogField kind;
  final bool isRequired;
  final String? hint;
  final List<String> options;

  /// The type that an item field points at.
  final String? type;

  /// The fields of each row of a rows field.
  final List<UCatalogField> fields;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "key": key,
    "title": title,
    "kind": kind.number,
    "required": isRequired,
    "hint": hint,
    if (options.isNotEmpty) "options": options,
    "type": type,
    if (fields.isNotEmpty) "fields": fields.map((UCatalogField f) => f.toMap()).toList(),
  };
}

class UCatalogTypeResponse {
  UCatalogTypeResponse({required this.id, required this.app, required this.key, required this.title, required this.order, required this.isBranch, required this.parents, required this.fields, required this.itemCount});

  factory UCatalogTypeResponse.fromMap(Map<String, dynamic> json) => UCatalogTypeResponse(
    id: json["id"],
    app: TagApp.values.fromNumericIdOrThrow(json["app"]),
    key: json["key"],
    title: json["title"],
    order: json["order"],
    isBranch: List<int>.from(json["tags"]).contains(TagCatalogType.branch.number),
    parents: List<String>.from(json["jsonData"]["parents"]),
    fields: <UCatalogField>[for (final dynamic f in json["fields"]) UCatalogField.fromMap(f)],
    itemCount: json["itemCount"],
  );

  final String id;
  final TagApp app;
  final String key;
  final String title;
  final int order;
  final bool isBranch;
  final List<String> parents;
  final List<UCatalogField> fields;
  final int itemCount;
}

/// An item as the panel sees it, with the change that is not published yet.
class UCatalogItemResponse {
  UCatalogItemResponse({
    required this.id,
    required this.app,
    required this.type,
    required this.code,
    required this.title,
    required this.order,
    required this.tags,
    required this.childCount,
    required this.updatedAt,
    this.parentId,
    this.branchId,
    this.body,
    this.draft,
  });

  factory UCatalogItemResponse.fromMap(Map<String, dynamic> json) => UCatalogItemResponse(
    id: json["id"],
    app: TagApp.values.fromNumericIdOrThrow(json["app"]),
    type: json["type"],
    code: json["code"],
    title: json["title"],
    order: json["order"],
    tags: List<int>.from(json["tags"]),
    parentId: json["parentId"],
    branchId: json["branchId"],
    body: json["body"],
    draft: json["draft"],
    childCount: json["childCount"],
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  final String id;
  final TagApp app;
  final String type;
  final String code;
  final String title;
  final int order;
  final List<int> tags;
  final String? parentId;
  final String? branchId;
  final Map<String, dynamic>? body;
  final Map<String, dynamic>? draft;
  final int childCount;
  final DateTime updatedAt;

  bool get isPublished => tags.contains(TagCatalogItem.published.number);

  bool get isFree => tags.contains(TagCatalogItem.free.number);

  bool get isBranch => branchId == id;

  bool get hasDraft => draft != null;

  /// What the editor opens: the waiting change, else what users see.
  Map<String, dynamic> get latest => draft ?? body ?? <String, dynamic>{};
}

class UCatalogImportResponse {
  UCatalogImportResponse({required this.created, required this.updated, required this.deleted});

  factory UCatalogImportResponse.fromMap(Map<String, dynamic> json) => UCatalogImportResponse(created: json["created"], updated: json["updated"], deleted: json["deleted"]);

  final int created;
  final int updated;
  final int deleted;
}
