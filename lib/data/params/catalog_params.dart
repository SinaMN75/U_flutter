part of "../data.dart";

class UCatalogOutlineParams {
  UCatalogOutlineParams({required this.app, this.version});

  final TagApp app;

  /// Of the outline that is already here; the answer has no items when it is still the latest.
  final String? version;

  Map<String, dynamic> toMap() => <String, dynamic>{"app": app.number, "version": version};
}

class UCatalogTypeSaveParams {
  UCatalogTypeSaveParams({required this.app, required this.key, required this.title, required this.fields, this.id, this.order = 0, this.isBranch = false, this.parents = const <String>[]});

  /// A new type when empty.
  final String? id;
  final TagApp app;
  final String key;
  final String title;
  final int order;
  final bool isBranch;
  final List<String> parents;
  final List<UCatalogField> fields;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "app": app.number,
    "key": key,
    "title": title,
    "order": order,
    "branch": isBranch,
    "parents": parents,
    "fields": fields.map((UCatalogField f) => f.toMap()).toList(),
  };
}

class UCatalogReadParams {
  UCatalogReadParams({required this.app, this.type, this.parentId, this.atTop = false, this.query, this.isWaiting = false, this.ids, this.pageSize, this.pageNumber});

  final TagApp app;
  final String? type;
  final String? parentId;

  /// Only those without a parent.
  final bool atTop;

  /// In the title, the code, or the content.
  final String? query;

  /// Only those with a change that is not published.
  final bool isWaiting;
  final List<String>? ids;
  final int? pageSize;
  final int? pageNumber;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "app": app.number,
    "type": type,
    "parentId": parentId,
    "atTop": atTop,
    "query": query,
    "waiting": isWaiting,
    if (ids != null) "ids": ids,
    if (pageSize != null) "pageSize": pageSize,
    if (pageNumber != null) "pageNumber": pageNumber,
  };
}

class UCatalogItemCreateParams {
  UCatalogItemCreateParams({required this.app, required this.type, required this.title, required this.body, this.code, this.parentId, this.isFree = false, this.isPublished = false});

  final TagApp app;
  final String type;
  final String title;
  final Map<String, dynamic> body;

  /// Never changes later: what users did with the item is kept under it. The server makes one when empty.
  final String? code;
  final String? parentId;
  final bool isFree;
  final bool isPublished;

  Map<String, dynamic> toMap() => <String, dynamic>{"app": app.number, "type": type, "title": title, "body": body, "code": code, "parentId": parentId, "free": isFree, "publish": isPublished};
}

class UCatalogItemUpdateParams {
  UCatalogItemUpdateParams({required this.id, this.title, this.body, this.isFree, this.isPublished = false});

  final String id;
  final String? title;

  /// The whole body; it waits as a draft unless [isPublished].
  final Map<String, dynamic>? body;
  final bool? isFree;
  final bool isPublished;

  Map<String, dynamic> toMap() => <String, dynamic>{"id": id, "title": title, "body": body, "free": isFree, "publish": isPublished};
}

class UCatalogImportParams {
  UCatalogImportParams({required this.app, required this.items, this.isPublished = false, this.deleteMissing = false});

  final TagApp app;
  final bool isPublished;

  /// What is under the sent branches and is not in the list goes away.
  final bool deleteMissing;

  /// Parents before children: type, code, title, parentType, parentCode, order, free and body.
  final List<Map<String, dynamic>> items;

  Map<String, dynamic> toMap() => <String, dynamic>{"app": app.number, "publish": isPublished, "deleteMissing": deleteMissing, "items": items};
}
