import "package:u/utilities.dart";

/// Signing in and signing up, the same in every app: an email with a password, or a Google account. A new email becomes an account at once.
/// `class LoginController extends ULoginController { @override Future<void> onSignedIn(UUserResponse user) async => UNavigator.back(); }`
abstract class ULoginController extends UBaseController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Why the last try failed; the form shows it, because a toast stays hidden behind a sheet.
  final URxString error = "".obs;

  /// The devices the account is already open on, when it may not be opened on one more; the form then asks which one to sign out.
  final URxList<UUserSessionResponse> devices = URxList<UUserSessionResponse>();
  ULoginParams? _last;
  bool _disposed = false;

  /// What the app does with the user who has just signed in; [working] stays on until it ends.
  Future<void> onSignedIn(UUserResponse user);

  void submit() => UValidators.validateForm(key: formKey, action: signIn);

  /// Signs in with what is written in the two fields.
  Future<void> signIn() => _signIn(ULoginParams(email: emailController.text.trim().toLowerCase(), password: passwordController.text));

  /// Signs in with the token of a [UGoogleSignInButton].
  void google(String idToken) => _signIn(ULoginParams(idToken: idToken));

  /// Signs in here again after signing out [device].
  Future<void> replace(UUserSessionResponse device) async {
    final ULoginParams? p = _last;
    if (p != null) await _signIn(ULoginParams(email: p.email, password: p.password, idToken: p.idToken, endSessionId: device.id));
  }

  /// Back from the list of devices to the form.
  void keepDevices() {
    error("");
    devices.clear();
  }

  Future<void> _signIn(ULoginParams p) async {
    if (working.value) return;
    working(true);
    error("");
    final (UResponse<ULoginResponse>? ok, UEmptyResponse? refused, String? exception) = await UServices.auth.login(p: p);
    final UUserResponse? user = ok?.result?.user;
    if (user == null) {
      _last = p;
      if (!_disposed) devices.assignAll(refused is ULoginRefusal ? refused.devices : const <UUserSessionResponse>[]);
      if (!_disposed) error((refused?.message).nullIfEmpty() ?? exception.nullIfEmpty() ?? U.s.error);
    } else {
      _last = null;
      await onSignedIn(user);
      if (!_disposed) devices.clear();
    }
    if (!_disposed) working(false);
  }

  @override
  void dispose() {
    _disposed = true;
    emailController.dispose();
    passwordController.dispose();
    error.dispose();
    devices.dispose();
    super.dispose();
  }
}

/// A new password for someone who forgot theirs: the email, the code sent to it, and the new password.
class UForgotPasswordController extends UBaseController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> resetFormKey = GlobalKey<FormState>();

  /// The server's rule for a new password: 8 to 100 characters with a letter, a digit and a symbol.
  static final RegExp passwordRule = RegExp(r"^(?=.*\p{L})(?=.*\d)(?=.*[^\p{L}\d\s]).{8,100}$", unicode: true);

  /// True once the code was asked for; the page then shows the reset form.
  final URxBool sent = false.obs;

  /// Why the last try failed.
  final URxString error = "".obs;

  /// Runs after the password was changed.
  VoidCallback onDone = UNavigator.back;

  void init({required String email}) => emailController.text = email;

  /// The server answers the same whether or not the email has an account.
  void sendCode() => UValidators.validateForm(
    key: formKey,
    action: () async {
      if (await _ask() != null) sent(true);
    },
  );

  Future<void> again() async {
    final UEmptyResponse? ok = await _ask();
    if (ok != null) UToast.snackBar(message: ok.message);
  }

  void changeEmail() {
    error("");
    sent(false);
  }

  Future<UEmptyResponse?> _ask() => _send(() => UServices.auth.forgotPassword(p: UForgotPasswordParams(email: emailController.text.trim())));

  Future<UEmptyResponse?> _send(Future<(UEmptyResponse?, UEmptyResponse?, String?)> Function() call) async {
    if (working.value) return null;
    working(true);
    error("");
    final (UEmptyResponse? ok, UEmptyResponse? refused, String? exception) = await call();
    working(false);
    if (ok == null) error((refused?.message).nullIfEmpty() ?? exception.nullIfEmpty() ?? U.s.error);
    return ok;
  }

  void reset() => UValidators.validateForm(
    key: resetFormKey,
    action: () async {
      final UEmptyResponse? ok = await _send(
        () => UServices.auth.resetPassword(
          p: UResetPasswordParams(email: emailController.text.trim(), code: codeController.text.trim().toLatinNumber(), newPassword: passwordController.text),
        ),
      );
      if (ok == null) return;
      UToast.success(message: ok.message);
      onDone();
    },
  );

  @override
  void dispose() {
    emailController.dispose();
    codeController.dispose();
    passwordController.dispose();
    sent.dispose();
    error.dispose();
    super.dispose();
  }
}

/// Proves that the signed-in user's email is theirs.
abstract final class UEmailVerification {
  static bool get isVerified => U.user.tags.contains(TagUser.emailVerified.number);

  /// Emails a code, asks for it, and returns true once the email is verified. A verified email returns true at once.
  static Future<bool> verify() async {
    if (isVerified) return true;
    final (UEmptyResponse? sent, UEmptyResponse? notSent, String? failed) = await UServices.auth.verifyEmail(p: const UVerifyEmailParams());
    // A code sent less than a minute ago still works, so it can be typed.
    final bool sentBefore = notSent?.status == 429;
    if (sent == null && !sentBefore) {
      UToast.error(message: notSent?.message ?? failed ?? U.s.error);
      return false;
    }

    final String? code = await UNavigator.inputDialog(
      title: U.s.enterTheCodeSentToYourEmail,
      hint: U.s.verificationCode,
      lines: 1,
      keyboardType: TextInputType.number,
      validator: UValidators.required(message: U.s.thisFieldIsRequired),
    );
    if (code.isNullOrEmpty()) return false;

    final (UEmptyResponse? ok, UEmptyResponse? error, String? exception) = await UServices.auth.verifyEmail(p: UVerifyEmailParams(code: code!.trim().toLatinNumber()));
    if (ok == null) {
      UToast.error(message: error?.message ?? exception ?? U.s.error);
      return false;
    }
    if (!isVerified) U.user.tags.add(TagUser.emailVerified.number);
    return true;
  }
}

/// The invitation to the team of a business, which reaches a person by their email and a notification.
abstract final class UTeamInvite {
  /// Asks first, verifies the email the invitation went to, and joins. Returns true for a new member.
  static Future<bool> join(String organizationId) async {
    final bool sure = await UNavigator.confirmAsync(title: U.s.joinThisTeam, message: U.s.youCanUseItsPanelAfterYouJoin, confirmText: U.s.join, cancelText: U.s.notNow);
    if (!sure) return false;
    if (!await UEmailVerification.verify()) return false;
    final (UEmptyResponse? ok, UEmptyResponse? error, String? exception) = await UServices.organization.updateOrganization(
      p: UOrganizationUpdateParams(
        id: organizationId,
        member: UOrganizationMemberParams(userId: U.user.id),
      ),
    );
    if (ok == null) UToast.error(message: error?.message ?? exception ?? U.s.error);
    return ok != null;
  }
}
