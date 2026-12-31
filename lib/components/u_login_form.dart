import "package:u/utilities.dart";

/// The form of [ULoginController]: email, password, Google, and a forgotten password in the same place. Its look comes from the app's theme.
/// `ULoginForm(c: c, button: (String title, bool loading, VoidCallback onTap) => AppBigButton(title: title, onTap: onTap), footer: terms)`
class ULoginForm extends StatefulWidget {
  const ULoginForm({required this.c, super.key, this.button, this.footer, this.textAlign, this.changePasswordOf});

  final ULoginController c;

  /// The main button of the app; a full-width [UButton] without it.
  final Widget Function(String title, bool loading, VoidCallback onTap)? button;

  /// Below the buttons of signing in, for the terms.
  final Widget? footer;
  final TextAlign? textAlign;

  /// The email of a signed-in user who wants a new password: the form then only asks for the code and the password, and signs in again with it.
  final String? changePasswordOf;

  @override
  State<ULoginForm> createState() => _ULoginFormState();
}

class _ULoginFormState extends UState<ULoginForm> {
  final UForgotPasswordController forgot = UForgotPasswordController();
  bool forgotten = false;

  @override
  void initState() {
    super.initState();
    forgot.onDone = _signInWithNewPassword;
    if (widget.changePasswordOf != null) {
      forgotten = true;
      forgot.init(email: widget.changePasswordOf!);
    }
  }

  @override
  void dispose() {
    forgot.dispose();
    super.dispose();
  }

  void _signInWithNewPassword() {
    widget.c.emailController.text = forgot.emailController.text;
    widget.c.passwordController.text = forgot.passwordController.text;
    _show(forgotten: false);
    unawaited(widget.c.signIn());
  }

  void _show({required bool forgotten}) {
    if (forgotten) forgot.init(email: widget.c.emailController.text.trim());
    forgot.changeEmail();
    setState(() => this.forgotten = forgotten);
  }

  @override
  Widget build(BuildContext context) => UObx(() {
    if (widget.c.devices.isNotEmpty) return _devices();
    if (!forgotten) return _signIn();
    if (!forgot.sent.value) return _askCode();
    return _reset();
  });

  Widget _form({required GlobalKey<FormState> formKey, required String error, required String title, required String text, required VoidCallback onSubmit, required List<Widget> children}) =>
      USubmitScope(
        onSubmit: onSubmit,
        child: Form(
          key: formKey,
          child: AutofillGroup(
            child: UColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: <Widget>[
                UTextHeadlineSmall(title, textAlign: widget.textAlign, maxLines: 2),
                UTextBodyMedium(text, color: scheme.onSurfaceVariant, textAlign: widget.textAlign, maxLines: 5),
                if (error.isNotEmpty) UTextBodyMedium(error, color: scheme.error, textAlign: widget.textAlign, maxLines: 5),
                ...children,
              ],
            ),
          ),
        ),
      );

  Widget _button(String title, bool loading, VoidCallback onTap) => widget.button?.call(title, loading, onTap) ?? UButton(title: title, fullWidth: true, isLoading: loading, onTap: onTap);

  Widget _link(String title, VoidCallback onTap) => UButton(type: UButtonType.text, title: title, onTap: onTap);

  Widget _email(TextEditingController controller, TextInputAction action) => UTextField(
    labelText: U.s.email,
    controller: controller,
    keyboardType: TextInputType.emailAddress,
    textInputAction: action,
    autoFillHints: const <String>[AutofillHints.email],
    validator: UValidators.email(requiredMessage: U.s.enterYourEmail, invalidMessage: U.s.thisEmailIsNotValid),
  );

  Widget _signIn() => _form(
    formKey: widget.c.formKey,
    error: widget.c.error.value,
    title: U.s.signInOrSignUp,
    text: U.s.ifYouHaveAnAccountWithThisEmailYouSignInIfNotWeMakeANewOneHere,
    onSubmit: widget.c.submit,
    children: <Widget>[
      _email(widget.c.emailController, TextInputAction.next),
      UTextField(
        labelText: U.s.password,
        controller: widget.c.passwordController,
        obscureText: true,
        textInputAction: TextInputAction.done,
        autoFillHints: const <String>[AutofillHints.password],
        validator: UValidators.required(message: U.s.passwordIsRequired),
      ),
      _button(U.s.continue_, widget.c.working.value, widget.c.submit),
      UGoogleSignInButton(onToken: widget.c.google, onError: widget.c.error.call),
      _link(U.s.forgotYourPassword, () => _show(forgotten: true)),
      ?widget.footer,
    ],
  );

  /// The account is open on as many devices as it may be: one of them has to be signed out.
  Widget _devices() => UColumn(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    spacing: 12,
    children: <Widget>[
      UTextHeadlineSmall(U.s.signOutOneDevice, textAlign: widget.textAlign, maxLines: 2),
      UTextBodyMedium(widget.c.error.value, color: scheme.onSurfaceVariant, textAlign: widget.textAlign, maxLines: 5),
      for (final UUserSessionResponse device in widget.c.devices)
        Row(
          children: <Widget>[
            Icon((device.device ?? "").startsWith("Mozilla") ? Icons.language_rounded : Icons.smartphone_rounded, color: scheme.onSurfaceVariant),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  UTextBodyLarge(device.title, maxLines: 2),
                  UTextBodySmall(U.s.lastUsedTime(UFormat.timeAgo(device.lastUsedAt)), color: scheme.onSurfaceVariant),
                ],
              ),
            ),
            _link(U.s.signOut, () => widget.c.working.value ? null : unawaited(widget.c.replace(device))),
          ],
        ),
      _link(U.s.backToSignIn, widget.c.keepDevices),
    ],
  );

  Widget _askCode() => _form(
    formKey: forgot.formKey,
    error: forgot.error.value,
    title: U.s.resetYourPassword,
    text: U.s.enterYourAccountEmailAndWeWillSendYouACodeToSetANewPassword,
    onSubmit: forgot.sendCode,
    children: <Widget>[
      _email(forgot.emailController, TextInputAction.done),
      _button(U.s.sendTheCode, forgot.working.value, forgot.sendCode),
      if (widget.changePasswordOf == null) _link(U.s.backToSignIn, () => _show(forgotten: false)),
    ],
  );

  Widget _reset() => _form(
    formKey: forgot.resetFormKey,
    error: forgot.error.value,
    title: U.s.checkYourEmail,
    text: U.s.ifAnAccountExistsForTheCodeArrivesInAFewMinutesCheckYourSpamFolderToo("\u2066${forgot.emailController.text.trim()}\u2069"),
    onSubmit: forgot.reset,
    children: <Widget>[
      UTextField(
        labelText: U.s.verificationCode,
        controller: forgot.codeController,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        autoFillHints: const <String>[AutofillHints.oneTimeCode],
        validator: UValidators.required(message: U.s.enterTheCodeSentToYourEmail),
      ),
      UTextField(
        labelText: U.s.newPassword,
        controller: forgot.passwordController,
        obscureText: true,
        textInputAction: TextInputAction.done,
        autoFillHints: const <String>[AutofillHints.newPassword],
        validator: (String? value) => UForgotPasswordController.passwordRule.hasMatch(value ?? "") ? null : U.s.atLeastEightCharactersWithALetterADigitAndASymbol,
      ),
      _button(U.s.setTheNewPassword, forgot.working.value, forgot.reset),
      _link(U.s.sendAgainOrChangeTheEmail, forgot.changeEmail),
      if (widget.changePasswordOf == null) _link(U.s.backToSignIn, () => _show(forgotten: false)),
    ],
  );
}
