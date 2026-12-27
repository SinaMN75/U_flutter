import "package:u/utilities.dart";

abstract class UBaseController {
  static final RegExp _listSeparator = RegExp("[،,]");

  final URxState state = URxState();
  final GlobalKey<FormState> formKey = GlobalKey();

  int totalCount = 0;
  final URxInt pageNumber = 1.obs;
  final URxInt totalPages = 1.obs;
  int pageSize = 20;
  final URx<TagOrderBy> tagOrderBy = TagOrderBy.createdAt.obs;

  /// True while [perform] waits for the server; bind it to the button that started the work.
  final URxBool working = false.obs;

  /// The list filter's date range, shown in [startDateController] / [endDateController].
  DateTime? startDate;
  DateTime? endDate;
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  void setTotalPages(int count) {
    totalCount = count;
    totalPages((count / pageSize).ceil().clamp(1, 1 << 30));
  }

  void setError([String? message]) {
    state.error();
    if (message != null) UToast.error(message: message);
  }

  void clearDates() {
    startDate = null;
    endDate = null;
    startDateController.clear();
    endDateController.clear();
  }

  /// Awaits a service call's `(ok, error, exception)` result: on success toasts and runs [reload], otherwise toasts the error.
  /// Returns the ok response (on create its `result` is the new id), or null when it failed.
  Future<T?> send<T>(Future<(T?, Object?, String?)> call, VoidCallback? reload) async {
    final (T? ok, Object? error, String? exception) = await call;
    if (ok == null) {
      _showError(error, exception);
      return null;
    }
    final String? okMessage = switch (ok) {
      final UEmptyResponse r => r.message,
      final UResponse<dynamic> r => r.message,
      _ => null,
    };
    UToast.snackBar(message: okMessage.nullIfEmpty() ?? U.s.submitted);
    reload?.call();
    return ok;
  }

  void _showError(Object? error, String? exception) {
    final String? message = switch (error) {
      final UEmptyResponse e => e.message,
      final UResponse<dynamic> e => e.message,
      _ => null,
    };
    UToast.error(message: message.nullIfEmpty() ?? exception.nullIfEmpty() ?? U.s.errorSubmittingForm);
  }

  /// The result of a read call, or null when it failed; the page decides what to show. `final List<X>? list = await fetch(UServices.x.read(p: p));`
  Future<T?> fetch<T>(Future<(UResponse<T>?, UEmptyResponse?, String?)> call) async => (await call).$1?.result;

  /// Runs one action of the user with [working] on: a second tap meanwhile is ignored, and an error is shown. Success shows nothing, or [done].
  Future<T?> perform<T>(Future<(T?, Object?, String?)> Function() call, {String? done}) async {
    if (working.value) return null;
    working(true);
    final (T? ok, Object? error, String? exception) = await call();
    working(false);
    if (ok == null) {
      _showError(error, exception);
    } else if (done != null) {
      UToast.snackBar(message: done);
    }
    return ok;
  }

  /// Users matching [query], for user pickers.
  Future<List<UUserResponse>> searchUsers(String query) async => (await UServices.user.read(p: UUserReadParams(query: query.nullIfEmpty(), pageSize: 20))).$1?.result ?? <UUserResponse>[];

  /// The users with [ids]; the ones that fail to load are skipped.
  Future<List<UUserResponse>> readUsersById(List<String> ids) async => <UUserResponse>[
    for (final (UResponse<UUserResponse>?, UEmptyResponse?, String?) r in await Future.wait(ids.map((String id) => UServices.user.readById(p: UIdParams(id: id))))) ?r.$1?.result,
  ];

  /// The number typed in [c] (Persian digits and separators allowed); null when empty.
  double? numOf(TextEditingController c) => c.text.trim().isEmpty ? null : c.numDouble();

  int? intOf(TextEditingController c) => c.text.trim().isEmpty ? null : c.numInt();

  /// "a, b، c" → ["a", "b", "c"] (Latin and Persian commas).
  List<String> splitList(String text) => text.split(_listSeparator).map((String i) => i.trim()).where((String i) => i.isNotEmpty).toList();

  /// Asks for confirmation (the dialog closes itself), then runs [call] through [send]. Defaults to a delete prompt.
  void confirmAction(Future<(dynamic, dynamic, String?)> Function() call, void Function() reload, {String? title, String? message}) => UNavigator.confirm(
    title: title ?? U.s.delete,
    message: message ?? U.s.areYouSureYouWantToDelete,
    destructive: title == null,
    onConfirm: () => send(call(), reload),
  );

  /// Releases everything this controller owns. The page that created the controller calls this from its own
  /// `State.dispose()`; a subclass that adds its own notifiers overrides this and ends with `super.dispose()`.
  @mustCallSuper
  void dispose() {
    working.dispose();
    state.dispose();
    pageNumber.dispose();
    totalPages.dispose();
    tagOrderBy.dispose();
    startDateController.dispose();
    endDateController.dispose();
  }
}
