import "package:u/utilities.dart";

/// Closing the signed-in user's own account from inside an app, which the app stores ask of every app that makes accounts.
/// The server deletes the account after the days of grace, unless the user takes it back.
/// `ListTile(title: UTextBodyMedium(UAccountDeletion.title), onTap: () async { if (await UAccountDeletion.toggle()) setState(() {}); })`
abstract final class UAccountDeletion {
  /// True while the account waits to be deleted.
  static bool get pending => U.user.tags.contains(TagUser.pendingDeletion.number);

  /// What the button does now.
  static String get title => pending ? U.s.keepMyAccount : U.s.deleteMyAccount;

  /// Asks first and starts the deletion, or takes back one that has started. Returns true when something changed.
  static Future<bool> toggle() async {
    final bool delete = !pending;
    if (delete) {
      final bool sure = await UNavigator.confirmAsync(
        title: U.s.deleteMyAccount,
        message: U.s.youHave30DaysToTakeItBack,
        destructive: true,
        confirmText: U.s.deleteMyAccount,
        cancelText: U.s.keepMyAccount,
      );
      if (!sure) return false;
    }

    final (UEmptyResponse? ok, UEmptyResponse? error, String? exception) = await UServices.user.update(p: UUserUpdateParams(id: U.user.id, deleteAccount: delete));
    if (ok == null) {
      UToast.error(message: error?.message ?? exception ?? U.s.error);
      return false;
    }

    if (delete) {
      U.user.tags.add(TagUser.pendingDeletion.number);
      UToast.success(message: U.s.yourAccountIsWaitingToBeDeleted);
    } else {
      U.user.tags.remove(TagUser.pendingDeletion.number);
      UToast.success(message: U.s.yourAccountStays);
    }
    return true;
  }
}
