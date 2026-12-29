import "package:u/utilities.dart";

/// Text field with label, validator, clear button, password eye, formatters and u's layout options. `UTextField(labelText: "Email", validator: UValidators.email(), keyboardType: TextInputType.emailAddress)`
class UTextField extends StatefulWidget {
  const UTextField({
    super.key,
    this.text,
    this.labelText,
    this.hintText,
    this.contentPadding,
    this.fontSize,
    this.controller,
    this.onTap,
    this.validator,
    this.prefix,
    this.suffix,
    this.onSave,
    this.initialValue,
    this.textHeight,
    this.onChanged,
    this.onFieldSubmitted,
    this.textInputAction,
    this.maxLength,
    this.formatters,
    this.autoFillHints,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.lines = 1,
    this.maxLines,
    this.hasClearButton = false,
    this.required = false,
    this.isDense = false,
    this.textAlign = TextAlign.start,
    this.textColor,
    this.focusNode,
    this.margin,
    this.visible = true,
    this.opacity,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
    this.borderRadius,
    this.floatingLabelBehavior,
  });

  /// Hides the text (passwords) and shows an eye button to reveal it.
  final bool obscureText;

  /// Shows an × button that clears the text.
  final bool hasClearButton;

  /// Marks the field as required.
  final bool required;

  /// Smaller vertical padding.
  final bool isDense;

  /// Shows the value without allowing edits.
  final bool readOnly;

  /// Text to show.
  final String? text;

  /// Floating label text.
  final String? labelText;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Starting value.
  final String? initialValue;

  /// Form validator; return an error text or null (see UValidators).
  final String? Function(String?)? validator;

  /// Font size.
  final double? fontSize;

  /// Line height of the text.
  final double? textHeight;

  /// Controller to read or change it from code.
  final TextEditingController? controller;

  /// Keyboard to show (number, email, phone, multiline…).
  final TextInputType keyboardType;

  /// Number of text lines.
  final int lines;

  /// The most lines it grows to while typing; null = one line for [lines] 1, else 20.
  final int? maxLines;

  /// Maximum characters (shows a counter).
  final int? maxLength;

  /// Padding inside the field.
  final EdgeInsetsGeometry? contentPadding;

  /// Called when tapped.
  final VoidCallback? onTap;

  /// Widget before the text.
  final Widget? prefix;

  /// Widget after the text.
  final Widget? suffix;

  /// Called when saved.
  final Function(String? value)? onSave;

  /// Text alignment.
  final TextAlign textAlign;

  /// Called with the new value when the user changes it.
  final ValueChanged<String>? onChanged;

  /// Called when the user presses the keyboard's done/enter.
  final ValueChanged<String>? onFieldSubmitted;

  /// The keyboard's action key. Defaults to done (and Enter submits) inside a [USubmitScope].
  final TextInputAction? textInputAction;

  /// Input formatters, e.g. UTextFieldFormatter / digits only.
  final List<TextInputFormatter>? formatters;

  /// Autofill hints (email, password, oneTimeCode…) for password managers and SMS codes.
  final List<String>? autoFillHints;

  /// Text color.
  final Color? textColor;

  /// Focus node to control keyboard focus.
  final FocusNode? focusNode;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// False hides it completely (takes no space).
  final bool visible;

  /// See-through amount, 0 (invisible) to 1 (solid).
  final double? opacity;

  /// How the content fits its box (BoxFit).
  final BoxFit? fit;

  /// Alignment inside the box when it does not fill it.
  final AlignmentGeometry fitAlignment;

  /// Scales the painted widget (1 = normal size).
  final double? scale;

  /// Rotation in radians.
  final double? rotate;

  /// Moves the painted widget by this offset (layout unchanged).
  final Offset? translate;

  /// Centers it in the available space.
  final bool center;

  /// Keeps it out of the notch and system bars.
  final bool safeArea;

  /// Flex value to fill the remaining space in a Row/Column (null = off).
  final int? expanded;

  /// Flex value to shrink in a Row/Column when space is tight (null = off).
  final int? flexible;

  /// Wraps it in a Positioned (use inside a Stack) with top/left/right/bottom.
  final bool positioned;

  /// Distance from the left when [positioned] in a Stack.
  final double? left;

  /// Distance from the top when [positioned] in a Stack.
  final double? top;

  /// Distance from the right when [positioned] in a Stack.
  final double? right;

  /// Distance from the bottom when [positioned] in a Stack.
  final double? bottom;

  /// Width when [positioned].
  final double? positionedWidth;

  /// Height when [positioned].
  final double? positionedHeight;

  /// Corner radius.
  final double? borderRadius;

  /// When the label floats above the field.
  final FloatingLabelBehavior? floatingLabelBehavior;

  @override
  State<UTextField> createState() => _UTextFieldState();
}

class _UTextFieldState extends State<UTextField> {
  bool obscure = false;

  @override
  void initState() {
    obscure = widget.obscureText;
    super.initState();
  }

  InputBorder? _rounded(InputBorder? border) {
    if (widget.borderRadius == null || border == null) return null;
    final BorderRadius radius = BorderRadius.circular(widget.borderRadius!);
    if (border is OutlineInputBorder) return border.copyWith(borderRadius: radius);
    return OutlineInputBorder(borderRadius: radius, borderSide: border.borderSide);
  }

  @override
  Widget build(BuildContext context) {
    final InputDecorationThemeData inputTheme = Theme.of(context).inputDecorationTheme;
    final VoidCallback? submit = widget.onFieldSubmitted == null && widget.lines == 1 && !widget.readOnly ? USubmitScope.maybeOf(context) : null;
    return uWrap(
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (widget.text != null)
            UIconTextHorizontal(
              leading: Text(widget.text!, style: Theme.of(context).textTheme.titleSmall),
              trailing: widget.required ? UTextBodyMedium("*", color: Theme.of(context).colorScheme.error) : const SizedBox(),
            ).pSymmetric(vertical: 8),
          TextFormField(
            focusNode: widget.focusNode,
            autofillHints: widget.autoFillHints,
            textDirection: widget.keyboardType == TextInputType.number || widget.keyboardType == TextInputType.phone ? TextDirection.ltr : null,
            inputFormatters: widget.formatters ?? (widget.keyboardType == TextInputType.number || widget.keyboardType == TextInputType.phone ? <TextInputFormatter>[UNumberInputFormatter()] : null),
            style: TextStyle(fontSize: widget.fontSize, color: widget.textColor, height: widget.textHeight),
            maxLength: widget.maxLength,
            onChanged: widget.onChanged,
            readOnly: widget.readOnly,
            initialValue: widget.initialValue,
            textAlign: widget.textAlign,
            onSaved: widget.onSave,
            onTap: widget.onTap,
            controller: widget.controller,
            keyboardType: widget.keyboardType,
            obscureText: obscure,
            validator: widget.required ? UValidators.combineValidators<String>(<FormFieldValidator<String>>[UValidators.required<String>(), ?widget.validator]) : widget.validator,
            minLines: widget.lines,
            onFieldSubmitted: widget.onFieldSubmitted ?? (submit == null ? null : (_) => submit()),
            textInputAction: widget.textInputAction ?? (submit == null ? null : TextInputAction.done),
            maxLines: widget.maxLines ?? (widget.lines == 1 ? 1 : max(widget.lines, 20)),
            decoration: InputDecoration(
              labelText: widget.labelText,
              floatingLabelBehavior: widget.floatingLabelBehavior,
              border: _rounded(inputTheme.border),
              enabledBorder: _rounded(inputTheme.enabledBorder),
              focusedBorder: _rounded(inputTheme.focusedBorder),
              errorBorder: _rounded(inputTheme.errorBorder),
              focusedErrorBorder: _rounded(inputTheme.focusedErrorBorder),
              disabledBorder: _rounded(inputTheme.disabledBorder),
              isDense: widget.isDense,
              helperStyle: const TextStyle(fontSize: 0),
              hintText: widget.hintText,
              contentPadding: widget.contentPadding ?? (widget.lines > 1 ? const EdgeInsets.symmetric(vertical: 20, horizontal: 12) : const EdgeInsets.symmetric(vertical: 2, horizontal: 12)),
              suffixIcon: widget.obscureText
                  ? IconButton(
                      splashRadius: 1,
                      onPressed: () => setState(() => obscure = !obscure),
                      icon: obscure ? const Icon(Icons.visibility) : const Icon(Icons.visibility_off),
                    )
                  : widget.hasClearButton && widget.controller != null && !widget.readOnly
                  ? ListenableBuilder(
                      listenable: widget.controller!,
                      builder: (BuildContext context, Widget? child) => widget.controller!.text.isEmpty
                          ? (widget.suffix ?? const SizedBox.shrink())
                          : IconButton(
                              splashRadius: 1,
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                widget.controller!.clear();
                                widget.onChanged?.call("");
                              },
                            ),
                    )
                  : widget.suffix,
              prefixIcon: widget.prefix,
            ),
          ),
        ],
      ),
      margin: widget.margin,
      visible: widget.visible,
      opacity: widget.opacity,
      fit: widget.fit,
      fitAlignment: widget.fitAlignment,
      scale: widget.scale,
      rotate: widget.rotate,
      translate: widget.translate,
      center: widget.center,
      safeArea: widget.safeArea,
      expanded: widget.expanded,
      flexible: widget.flexible,
      positioned: widget.positioned,
      left: widget.left,
      top: widget.top,
      right: widget.right,
      bottom: widget.bottom,
      positionedWidth: widget.positionedWidth,
      positionedHeight: widget.positionedHeight,
    );
  }
}

/// Drop-down in text-field style, with validator. `UDropDownField<int>(initialValue: 1, items: const [DropdownMenuItem(value: 1, child: Text("One"))], onChanged: (v) {})`
class UDropDownField<T> extends StatefulWidget {
  const UDropDownField({
    required this.initialValue,
    required this.items,
    required this.onChanged,
    super.key,
    this.text,
    this.labelText,
    this.hintText,
    this.contentPadding,
    this.fontSize,
    this.onTap,
    this.validator,
    this.prefix,
    this.suffix,
    this.onSave,
    this.textHeight,
    this.required = false,
    this.isDense = true,
    this.margin,
    this.visible = true,
    this.opacity,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
  });

  /// The items to show.
  final List<DropdownMenuItem<T>> items;

  /// Called with the new value when the user changes it.
  final ValueChanged<T> onChanged;

  /// Starting value.
  final T initialValue;

  /// Marks the field as required.
  final bool required;

  /// Smaller vertical padding.
  final bool isDense;

  /// Text to show.
  final String? text;

  /// Floating label text.
  final String? labelText;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Form validator; return an error text or null (see UValidators).
  final String? Function(T?)? validator;

  /// Font size.
  final double? fontSize;

  /// Line height of the text.
  final double? textHeight;

  /// Padding inside the field.
  final EdgeInsetsGeometry? contentPadding;

  /// Called when tapped.
  final VoidCallback? onTap;

  /// Widget before the text.
  final Widget? prefix;

  /// Widget after the text.
  final Widget? suffix;

  /// Called when saved.
  final Function(T? value)? onSave;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// False hides it completely (takes no space).
  final bool visible;

  /// See-through amount, 0 (invisible) to 1 (solid).
  final double? opacity;

  /// How the content fits its box (BoxFit).
  final BoxFit? fit;

  /// Alignment inside the box when it does not fill it.
  final AlignmentGeometry fitAlignment;

  /// Scales the painted widget (1 = normal size).
  final double? scale;

  /// Rotation in radians.
  final double? rotate;

  /// Moves the painted widget by this offset (layout unchanged).
  final Offset? translate;

  /// Centers it in the available space.
  final bool center;

  /// Keeps it out of the notch and system bars.
  final bool safeArea;

  /// Flex value to fill the remaining space in a Row/Column (null = off).
  final int? expanded;

  /// Flex value to shrink in a Row/Column when space is tight (null = off).
  final int? flexible;

  /// Wraps it in a Positioned (use inside a Stack) with top/left/right/bottom.
  final bool positioned;

  /// Distance from the left when [positioned] in a Stack.
  final double? left;

  /// Distance from the top when [positioned] in a Stack.
  final double? top;

  /// Distance from the right when [positioned] in a Stack.
  final double? right;

  /// Distance from the bottom when [positioned] in a Stack.
  final double? bottom;

  /// Width when [positioned].
  final double? positionedWidth;

  /// Height when [positioned].
  final double? positionedHeight;

  @override
  State<UDropDownField<T>> createState() => _UDropDownFieldState<T>();
}

class _UDropDownFieldState<T> extends State<UDropDownField<T>> {
  @override
  Widget build(BuildContext context) => uWrap(
    Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (widget.text != null)
          UIconTextHorizontal(
            leading: Text(widget.text!, style: Theme.of(context).textTheme.titleSmall),
            trailing: widget.required ? UTextBodyMedium("*", color: Theme.of(context).colorScheme.error) : const SizedBox(),
          ).pSymmetric(vertical: 8),
        DropdownButtonFormField<T>(
          initialValue: widget.initialValue,
          items: widget.items,
          onChanged: (T? i) => widget.onChanged(i as T),
          isExpanded: true,
          onSaved: widget.onSave,
          onTap: widget.onTap,
          validator: widget.required ? UValidators.combineValidators<T>(<FormFieldValidator<T>>[UValidators.required<T>(), ?widget.validator]) : widget.validator,
          decoration: InputDecoration(
            filled: true,
            labelText: widget.labelText,
            isDense: widget.isDense,
            hintText: widget.hintText,
            contentPadding: widget.contentPadding ?? const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            suffixIcon: widget.suffix,
            prefixIcon: widget.prefix,
          ),
        ),
      ],
    ),
    margin: widget.margin,
    visible: widget.visible,
    opacity: widget.opacity,
    fit: widget.fit,
    fitAlignment: widget.fitAlignment,
    scale: widget.scale,
    rotate: widget.rotate,
    translate: widget.translate,
    center: widget.center,
    safeArea: widget.safeArea,
    expanded: widget.expanded,
    flexible: widget.flexible,
    positioned: widget.positioned,
    left: widget.left,
    top: widget.top,
    right: widget.right,
    bottom: widget.bottom,
    positionedWidth: widget.positionedWidth,
    positionedHeight: widget.positionedHeight,
  );
}

/// Read-only field that opens a Gregorian or Jalali date (and time) picker on tap. `UTextFieldDatePicker(jalali: true, labelText: "Birth date", onChange: (d) => birth = d)`
class UTextFieldDatePicker extends StatefulWidget {
  const UTextFieldDatePicker({
    required this.onChange,
    super.key,
    this.text,
    this.fontSize,
    this.hintText,
    this.labelText,
    this.prefix,
    this.suffix,
    this.textHeight,
    this.controller,
    this.initialDate,
    this.startYear,
    this.endYear,
    this.validator,
    this.readOnly = false,
    this.date = true,
    this.time = false,
    this.textAlign = TextAlign.start,
    this.jalali = false,
    this.jalaliType = UJalaliDatePickerType.material,
    this.spinnerAsDialog = false,
    this.helpText,
    this.margin,
    this.visible = true,
    this.opacity,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
  });

  /// Called with the picked DateTime.
  final Function(DateTime, UJalali) onChange;

  /// Text to show.
  final String? text;

  /// Font size.
  final double? fontSize;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Floating label text.
  final String? labelText;

  /// Widget before the text.
  final Widget? prefix;

  /// Shows the value without allowing edits.
  final bool readOnly;

  /// Widget after the text.
  final Widget? suffix;

  /// Text alignment.
  final TextAlign textAlign;

  /// Line height of the text.
  final double? textHeight;

  /// Controller to read or change it from code.
  final TextEditingController? controller;

  /// Date selected at start.
  final DateTime? initialDate;

  /// First selectable year.
  final int? startYear;

  /// Last selectable year.
  final int? endYear;

  /// Form validator; return an error text or null (see UValidators).
  final String? Function(String?)? validator;

  /// Asks for a date.
  final bool date;

  /// Also asks for a time.
  final bool time;

  /// Uses the Jalali (Persian) calendar.
  final bool jalali;

  /// Jalali picker look: classic, material or spinner.
  final UJalaliDatePickerType jalaliType;

  /// Shows the spinner picker in a dialog instead of a bottom sheet.
  final bool spinnerAsDialog;

  /// Header text of the picker.
  final String? helpText;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// False hides it completely (takes no space).
  final bool visible;

  /// See-through amount, 0 (invisible) to 1 (solid).
  final double? opacity;

  /// How the content fits its box (BoxFit).
  final BoxFit? fit;

  /// Alignment inside the box when it does not fill it.
  final AlignmentGeometry fitAlignment;

  /// Scales the painted widget (1 = normal size).
  final double? scale;

  /// Rotation in radians.
  final double? rotate;

  /// Moves the painted widget by this offset (layout unchanged).
  final Offset? translate;

  /// Centers it in the available space.
  final bool center;

  /// Keeps it out of the notch and system bars.
  final bool safeArea;

  /// Flex value to fill the remaining space in a Row/Column (null = off).
  final int? expanded;

  /// Flex value to shrink in a Row/Column when space is tight (null = off).
  final int? flexible;

  /// Wraps it in a Positioned (use inside a Stack) with top/left/right/bottom.
  final bool positioned;

  /// Distance from the left when [positioned] in a Stack.
  final double? left;

  /// Distance from the top when [positioned] in a Stack.
  final double? top;

  /// Distance from the right when [positioned] in a Stack.
  final double? right;

  /// Distance from the bottom when [positioned] in a Stack.
  final double? bottom;

  /// Width when [positioned].
  final double? positionedWidth;

  /// Height when [positioned].
  final double? positionedHeight;

  @override
  State<UTextFieldDatePicker> createState() => _UTextFieldDatePickerState();
}

class _UTextFieldDatePickerState extends State<UTextFieldDatePicker> {
  late DateTime selectedDateTime;

  /// Shows the day when the caller has no controller for it.
  TextEditingController? _own;

  TextEditingController? get _shown => widget.controller ?? _own;

  @override
  void initState() {
    selectedDateTime = widget.initialDate ?? DateTime.now();
    if (widget.controller == null && widget.text == null) _own = TextEditingController(text: widget.initialDate == null ? "" : _dayText(widget.initialDate!.toJalali()));
    super.initState();
  }

  @override
  void didUpdateWidget(UTextFieldDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialDate == oldWidget.initialDate || widget.initialDate == null) return;
    selectedDateTime = widget.initialDate!;
    _own?.text = _dayText(selectedDateTime.toJalali());
  }

  @override
  void dispose() {
    _own?.dispose();
    super.dispose();
  }

  String _dayText(UJalali jalali) {
    String two(int v) => v.toString().padLeft(2, "0");
    final String day = widget.jalali ? "${jalali.year}/${two(jalali.month)}/${two(jalali.day)}" : "${selectedDateTime.year}/${two(selectedDateTime.month)}/${two(selectedDateTime.day)}";
    return widget.time ? (widget.date || widget.controller != null ? "$day ${two(selectedDateTime.hour)}:${two(selectedDateTime.minute)}" : "${two(selectedDateTime.hour)}:${two(selectedDateTime.minute)}") : day;
  }

  void _notify(UJalali jalali) {
    final String? before = _shown?.text;
    widget.onChange(selectedDateTime, jalali);
    if (_shown == null || _shown!.text != before) return;
    _shown!.text = _dayText(jalali);
  }

  @override
  Widget build(BuildContext context) => UTextField(
    controller: _shown,
    text: widget.text,
    prefix: widget.prefix,
    suffix: widget.suffix,
    labelText: widget.labelText,
    fontSize: widget.fontSize,
    hintText: widget.hintText,
    textAlign: widget.textAlign,
    readOnly: true,
    textHeight: widget.textHeight,
    validator: widget.validator,
    margin: widget.margin,
    visible: widget.visible,
    opacity: widget.opacity,
    fit: widget.fit,
    fitAlignment: widget.fitAlignment,
    scale: widget.scale,
    rotate: widget.rotate,
    translate: widget.translate,
    center: widget.center,
    safeArea: widget.safeArea,
    expanded: widget.expanded,
    flexible: widget.flexible,
    positioned: widget.positioned,
    left: widget.left,
    top: widget.top,
    right: widget.right,
    bottom: widget.bottom,
    positionedWidth: widget.positionedWidth,
    positionedHeight: widget.positionedHeight,
    onTap: () async {
      if (widget.readOnly) return;
      if (widget.date) {
        if (widget.jalali) {
          final int startYear = widget.startYear ?? 1350;
          final int endYear = widget.endYear ?? 1420;
          final UJalali? picked = await UJalaliDatePicker.show(
            type: widget.jalaliType,
            initialDate: UJalali.fromDateTime(selectedDateTime),
            firstDate: UJalali(startYear),
            lastDate: UJalali(endYear, 12, UJalali(endYear, 12).monthLength),
            helpText: widget.helpText,
            asDialog: widget.spinnerAsDialog,
          );

          if (!mounted || picked == null) return;
          final DateTime gregorian = picked.toDateTime();
          selectedDateTime = DateTime(gregorian.year, gregorian.month, gregorian.day, selectedDateTime.hour, selectedDateTime.minute);
          setState(() {});
          _notify(picked);
        } else {
          final DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: selectedDateTime,
            firstDate: DateTime(widget.startYear ?? 1950),
            lastDate: DateTime(widget.endYear ?? 2040),
          );

          if (!mounted || pickedDate == null) return;
          selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            selectedDateTime.hour,
            selectedDateTime.minute,
          );
          setState(() {});
          _notify(UJalali.fromDateTime(selectedDateTime));
        }
      }

      if (widget.time) {
        final TimeOfDay? timeOfDay = await showTimePicker(
          context: navigatorKey.currentContext!,
          initialTime: TimeOfDay.fromDateTime(selectedDateTime),
        );

        if (!mounted || timeOfDay == null) return;
        selectedDateTime = DateTime(
          selectedDateTime.year,
          selectedDateTime.month,
          selectedDateTime.day,
          timeOfDay.hour,
          timeOfDay.minute,
        );
        setState(() {});
        _notify(UJalali.fromDateTime(selectedDateTime));
      }
    },
  );
}

/// Field that suggests from a local list as you type. `UTextFieldAutoComplete<City>(items: cities, labelBuilder: (c) => c.name, selectedItem: city, onChanged: (c) => city = c)`
class UTextFieldAutoComplete<T> extends StatefulWidget {
  const UTextFieldAutoComplete({
    required this.items,
    required this.labelBuilder,
    required this.onChanged,
    required this.selectedItem,
    super.key,
    this.hintText,
    this.title,
    this.margin,
    this.visible = true,
    this.opacity,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
  });

  /// The items to show.
  final List<T> items;

  /// Text shown for an item.
  final String Function(T) labelBuilder;

  /// Called with the new value when the user changes it.
  final void Function(T) onChanged;

  /// Item shown as selected.
  final T selectedItem;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Title text.
  final String? title;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// False hides it completely (takes no space).
  final bool visible;

  /// See-through amount, 0 (invisible) to 1 (solid).
  final double? opacity;

  /// How the content fits its box (BoxFit).
  final BoxFit? fit;

  /// Alignment inside the box when it does not fill it.
  final AlignmentGeometry fitAlignment;

  /// Scales the painted widget (1 = normal size).
  final double? scale;

  /// Rotation in radians.
  final double? rotate;

  /// Moves the painted widget by this offset (layout unchanged).
  final Offset? translate;

  /// Centers it in the available space.
  final bool center;

  /// Keeps it out of the notch and system bars.
  final bool safeArea;

  /// Flex value to fill the remaining space in a Row/Column (null = off).
  final int? expanded;

  /// Flex value to shrink in a Row/Column when space is tight (null = off).
  final int? flexible;

  /// Wraps it in a Positioned (use inside a Stack) with top/left/right/bottom.
  final bool positioned;

  /// Distance from the left when [positioned] in a Stack.
  final double? left;

  /// Distance from the top when [positioned] in a Stack.
  final double? top;

  /// Distance from the right when [positioned] in a Stack.
  final double? right;

  /// Distance from the bottom when [positioned] in a Stack.
  final double? bottom;

  /// Width when [positioned].
  final double? positionedWidth;

  /// Height when [positioned].
  final double? positionedHeight;

  @override
  State<UTextFieldAutoComplete<T>> createState() => _UTextFieldAutoCompleteState<T>();
}

class _UTextFieldAutoCompleteState<T> extends State<UTextFieldAutoComplete<T>> {
  late URxList<T> filteredItems = widget.items.obs;

  Future<void> _openSearchDialog() async {
    await showDialog<T>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: UTextBodySmall(U.s.searchAndSelect),
        content: SizedBox(
          width: 200,
          height: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              UTextField(
                hintText: U.s.search,
                onChanged: (String? i) => filteredItems(
                  widget.items.where((T item) => widget.labelBuilder(item).toLowerCase().contains(i!.toLowerCase())).toList(),
                ),
              ),
              const SizedBox(height: 12),
              UObx(
                () => ListView.separated(
                  shrinkWrap: true,
                  itemCount: filteredItems.length,
                  separatorBuilder: (BuildContext context, int index) => const Divider(height: 0),
                  itemBuilder: (BuildContext context, int index) {
                    final T item = filteredItems[index];
                    return ListTile(
                      title: Text(widget.labelBuilder(item)),
                      onTap: () {
                        widget.onChanged(item);
                        Navigator.of(context).pop(item);
                      },
                    );
                  },
                ),
              ).expanded(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => uWrap(
    widget.title == null
        ? _input()
        : UIconTextVertical(
            crossAxisAlignment: CrossAxisAlignment.start,
            leading: UTextBodySmall(widget.title ?? ""),
            trailing: _input(),
          ),
    margin: widget.margin,
    visible: widget.visible,
    opacity: widget.opacity,
    fit: widget.fit,
    fitAlignment: widget.fitAlignment,
    scale: widget.scale,
    rotate: widget.rotate,
    translate: widget.translate,
    center: widget.center,
    safeArea: widget.safeArea,
    expanded: widget.expanded,
    flexible: widget.flexible,
    positioned: widget.positioned,
    left: widget.left,
    top: widget.top,
    right: widget.right,
    bottom: widget.bottom,
    positionedWidth: widget.positionedWidth,
    positionedHeight: widget.positionedHeight,
  );

  Widget _input() => InkWell(
    onTap: _openSearchDialog,
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: widget.hintText,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      ),
      child: Text(widget.labelBuilder(widget.selectedItem)),
    ),
  );
}

/// Field that searches your API as you type (debounced). `UTextFieldAutoCompleteAsync<User>(fetchData: api.searchUsers, labelBuilder: (u) => u.name, selectedItem: null, onChanged: (u) {})`
class UTextFieldAutoCompleteAsync<T> extends StatefulWidget {
  const UTextFieldAutoCompleteAsync({
    required this.labelBuilder,
    required this.onChanged,
    required this.selectedItem,
    required this.fetchData,
    super.key,
    this.hintText,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.margin,
    this.visible = true,
    this.opacity,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
  });

  /// Text shown for an item.
  final String Function(T) labelBuilder;

  /// Called with the new value when the user changes it.
  final void Function(T?) onChanged;

  /// Item shown as selected.
  final T? selectedItem;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Wait after typing stops before searching.
  final Duration debounceDuration;

  /// Returns results for the typed query.
  final Future<List<T>> Function(String query) fetchData;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// False hides it completely (takes no space).
  final bool visible;

  /// See-through amount, 0 (invisible) to 1 (solid).
  final double? opacity;

  /// How the content fits its box (BoxFit).
  final BoxFit? fit;

  /// Alignment inside the box when it does not fill it.
  final AlignmentGeometry fitAlignment;

  /// Scales the painted widget (1 = normal size).
  final double? scale;

  /// Rotation in radians.
  final double? rotate;

  /// Moves the painted widget by this offset (layout unchanged).
  final Offset? translate;

  /// Centers it in the available space.
  final bool center;

  /// Keeps it out of the notch and system bars.
  final bool safeArea;

  /// Flex value to fill the remaining space in a Row/Column (null = off).
  final int? expanded;

  /// Flex value to shrink in a Row/Column when space is tight (null = off).
  final int? flexible;

  /// Wraps it in a Positioned (use inside a Stack) with top/left/right/bottom.
  final bool positioned;

  /// Distance from the left when [positioned] in a Stack.
  final double? left;

  /// Distance from the top when [positioned] in a Stack.
  final double? top;

  /// Distance from the right when [positioned] in a Stack.
  final double? right;

  /// Distance from the bottom when [positioned] in a Stack.
  final double? bottom;

  /// Width when [positioned].
  final double? positionedWidth;

  /// Height when [positioned].
  final double? positionedHeight;

  @override
  State<UTextFieldAutoCompleteAsync<T>> createState() => _UTextFieldAutoCompleteAsyncState<T>();
}

class _UTextFieldAutoCompleteAsyncState<T> extends State<UTextFieldAutoCompleteAsync<T>> {
  final List<T> _list = <T>[];
  T? _selectedItem;
  Timer? _debounceTimer;
  bool _isLoading = false;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.selectedItem;
    _search("");
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  Future<void> _search(String query) async {
    _list.clear();
    _isLoading = false;

    _debounceTimer?.cancel();
    _debounceTimer = Timer(widget.debounceDuration, () async {
      if (!mounted) return;
      final int request = ++_request;
      setState(() => _isLoading = true);

      try {
        final List<T> results = await widget.fetchData(query);
        if (!mounted || request != _request) return;
        setState(() {
          _list.clear();
          _list.addAll(results);
          _isLoading = false;
        });
      } catch (e) {
        if (!mounted || request != _request) return;
        setState(() {
          _list.clear();
          _isLoading = false;
        });
      }
    });
  }

  Future<void> _openSearchDialog() async {
    final T? result = await showDialog<T?>(
      context: context,
      builder: (BuildContext context) => StatefulBuilder(
        builder: (BuildContext context, StateSetter setDialogState) {
          Future<void> doSearch(String query) async {
            _debounceTimer?.cancel();
            setDialogState(() => _isLoading = true);
            _debounceTimer = Timer(widget.debounceDuration, () async {
              final int request = ++_request;
              try {
                final List<T> results = await widget.fetchData(query);
                if (!mounted || !context.mounted || request != _request) return;
                setDialogState(() {
                  _list
                    ..clear()
                    ..addAll(results);
                  _isLoading = false;
                });
              } catch (e) {
                if (!mounted || !context.mounted || request != _request) return;
                setDialogState(() {
                  _list.clear();
                  _isLoading = false;
                });
              }
            });
          }

          return AlertDialog(
            title: Text(U.s.search),
            content: SizedBox(
              width: 200,
              height: 400,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TextField(
                    decoration: InputDecoration(
                      hintText: U.s.search,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: doSearch,
                  ),
                  const SizedBox(height: 12),
                  Expanded(child: _buildResultsList()),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (result != null && mounted) {
      setState(() => _selectedItem = result);
      widget.onChanged(result);
    }
  }

  Widget _buildResultsList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_list.isEmpty) {
      return const Center(child: Text("---"));
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: _list.length,
      itemBuilder: (BuildContext context, int index) {
        final T item = _list[index];
        return ListTile(
          title: Text(widget.labelBuilder(item)),
          onTap: () => Navigator.of(context).pop(item),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => uWrap(
    InkWell(
      onTap: _openSearchDialog,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: widget.hintText,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        ),
        child: _selectedItem == null ? const Text("___") : Text(widget.labelBuilder(_selectedItem as T)),
      ),
    ),
    margin: widget.margin,
    visible: widget.visible,
    opacity: widget.opacity,
    fit: widget.fit,
    fitAlignment: widget.fitAlignment,
    scale: widget.scale,
    rotate: widget.rotate,
    translate: widget.translate,
    center: widget.center,
    safeArea: widget.safeArea,
    expanded: widget.expanded,
    flexible: widget.flexible,
    positioned: widget.positioned,
    left: widget.left,
    top: widget.top,
    right: widget.right,
    bottom: widget.bottom,
    positionedWidth: widget.positionedWidth,
    positionedHeight: widget.positionedHeight,
  );
}

/// Phone field with country picker, flag, per-country validation and formatting. `UTextFieldPhoneNumber(onChanged: (p) => phone = p.phoneNumber)`
class UTextFieldPhoneNumber extends StatefulWidget {
  const UTextFieldPhoneNumber({
    super.key,
    this.pickerMode = UCountryPickerMode.bottomSheet,
    this.onChanged,
    this.controller,
    this.initialValue,
    this.initialCountryCode,
    this.countryPicker = true,
    this.text,
    this.labelText,
    this.hintText,
    this.validator,
    this.required = false,
    this.readOnly = false,
    this.contentPadding,
    this.focusNode,
    this.margin,
    this.visible = true,
    this.opacity,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
    this.landline = false,
  });

  /// How the country picker opens: dropdown, dialog or bottom sheet.
  final UCountryPickerMode pickerMode;

  /// Called with the new value when the user changes it.
  final Function(UPhoneNumberData)? onChanged;

  /// Controller to read or change it from code.
  final TextEditingController? controller;

  /// Starting value.
  final String? initialValue;

  /// Starting country (ISO or dial code); defaults to U.defaultPhoneCountryCode.
  final String? initialCountryCode;

  /// False keeps the starting country fixed: no picker, typed "+" numbers stay in that country.
  final bool countryPicker;

  /// Text to show.
  final String? text;

  /// Floating label text.
  final String? labelText;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Form validator; return an error text or null (see UValidators).
  final String? Function(String?)? validator;

  /// Marks the field as required.
  final bool required;

  /// True checks and shows a landline. An Iran landline does not start with 9.
  final bool landline;

  /// Shows the value without allowing edits.
  final bool readOnly;

  /// Padding inside the field.
  final EdgeInsetsGeometry? contentPadding;

  /// Focus node to control keyboard focus.
  final FocusNode? focusNode;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// False hides it completely (takes no space).
  final bool visible;

  /// See-through amount, 0 (invisible) to 1 (solid).
  final double? opacity;

  /// How the content fits its box (BoxFit).
  final BoxFit? fit;

  /// Alignment inside the box when it does not fill it.
  final AlignmentGeometry fitAlignment;

  /// Scales the painted widget (1 = normal size).
  final double? scale;

  /// Rotation in radians.
  final double? rotate;

  /// Moves the painted widget by this offset (layout unchanged).
  final Offset? translate;

  /// Centers it in the available space.
  final bool center;

  /// Keeps it out of the notch and system bars.
  final bool safeArea;

  /// Flex value to fill the remaining space in a Row/Column (null = off).
  final int? expanded;

  /// Flex value to shrink in a Row/Column when space is tight (null = off).
  final int? flexible;

  /// Wraps it in a Positioned (use inside a Stack) with top/left/right/bottom.
  final bool positioned;

  /// Distance from the left when [positioned] in a Stack.
  final double? left;

  /// Distance from the top when [positioned] in a Stack.
  final double? top;

  /// Distance from the right when [positioned] in a Stack.
  final double? right;

  /// Distance from the bottom when [positioned] in a Stack.
  final double? bottom;

  /// Width when [positioned].
  final double? positionedWidth;

  /// Height when [positioned].
  final double? positionedHeight;

  @override
  State<UTextFieldPhoneNumber> createState() => _UTextFieldPhoneNumberState();
}

class _UTextFieldPhoneNumberState extends State<UTextFieldPhoneNumber> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  late UCountry _selectedCountry;
  String _lastText = "";

  @override
  void initState() {
    super.initState();
    final String initial = widget.initialValue ?? widget.controller?.text ?? "";
    _selectedCountry = UPhoneNumberUtils.countryOf(initial) ?? UPhoneNumberUtils.resolveCountry(widget.initialCountryCode);
    _setNational(UPhoneNumberUtils.nationalNumber(initial, countryCode: _selectedCountry.dialCode), _selectedCountry, notify: false);
    _phoneController.addListener(_onPhoneChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncController();
    });
    widget.controller?.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant UTextFieldPhoneNumber oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.controller, widget.controller)) {
      oldWidget.controller?.removeListener(_onControllerChanged);
      widget.controller?.addListener(_onControllerChanged);
      _syncController();
    }
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onControllerChanged);
    _phoneController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  String get _national => UPhoneNumberUtils.sanitize(_phoneController.text).replaceAll("+", "");

  String get _e164 => _national.isEmpty ? "" : "${_selectedCountry.dialCode}$_national";

  bool get _isComplete => _national.isNotEmpty && UPhoneNumberUtils.isValid(_e164, countryCode: _selectedCountry.dialCode, landline: widget.landline);

  void _syncController() {
    final TextEditingController? controller = widget.controller;
    if (controller != null && controller.text != _e164) controller.text = _e164;
  }

  void _emit() {
    _syncController();
    widget.onChanged?.call(
      UPhoneNumberData(
        countryCode: _selectedCountry.dialCode,
        phoneNumber: _e164,
        phoneWithoutCode: _national,
        countryName: _selectedCountry.nameEn,
        capital: _selectedCountry.capitalEn,
        continent: _selectedCountry.continentEn,
        primaryReligion: _selectedCountry.primaryReligionEn,
        currency: _selectedCountry.currency,
        primaryLanguage: _selectedCountry.primaryLanguageEn,
      ),
    );
  }

  void _setNational(String digits, UCountry country, {bool notify = true}) {
    final String limited = UPhoneNumberUtils.inputDigits(digits, countryCode: country.dialCode);
    final String formatted = UPhoneNumberUtils.formatNational(limited, countryCode: country.dialCode, landline: widget.landline);
    _lastText = formatted;
    if (country.dialCode != _selectedCountry.dialCode) _selectedCountry = country;
    _phoneController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
    if (notify && mounted) setState(() {});
  }

  void _onPhoneChanged() {
    final String raw = _phoneController.text;
    if (raw == _lastText) return;
    if (raw.startsWith("+") || raw.startsWith("00")) {
      final UCountry country = widget.countryPicker ? UPhoneNumberUtils.countryOf(raw) ?? _selectedCountry : _selectedCountry;
      _setNational(UPhoneNumberUtils.nationalNumber(raw, countryCode: country.dialCode), country);
      _emit();
      return;
    }
    _lastText = raw;
    if (mounted) setState(() {});
    _emit();
  }

  void _onControllerChanged() {
    final String external = widget.controller!.text;
    if (external == _e164) return;
    final UCountry country = UPhoneNumberUtils.countryOf(external) ?? _selectedCountry;
    _setNational(UPhoneNumberUtils.nationalNumber(external, countryCode: country.dialCode), country);
    _emit();
  }

  void _selectCountry(UCountry country) {
    _setNational(_national, country);
    _emit();
  }

  String? _validate(String? value) {
    if (widget.validator != null) return widget.validator!(value);
    if (_national.isEmpty) return widget.required ? U.s.required : null;
    return _isComplete ? null : U.s.invalidPhoneNumber;
  }

  Future<void> _openPicker() async {
    if (widget.readOnly || !widget.countryPicker) return;
    _searchController.clear();
    final Widget picker = _UCountryPicker(selected: _selectedCountry, searchController: _searchController);
    final UCountry? picked = widget.pickerMode == UCountryPickerMode.bottomSheet
        ? await UNavigator.bottomSheet<UCountry>(
            picker,
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          )
        : await UNavigator.dialog<UCountry>(
            Dialog(
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: picker,
            ),
          );
    if (picked != null) _selectCountry(picked);
  }

  @override
  Widget build(BuildContext context) => UTextField(
    controller: _phoneController,
    focusNode: widget.focusNode,
    text: widget.text,
    labelText: widget.labelText,
    hintText: widget.hintText ?? UPhoneNumberUtils.placeholder(_selectedCountry.dialCode, landline: widget.landline),
    required: widget.required,
    readOnly: widget.readOnly,
    validator: _validate,
    keyboardType: TextInputType.phone,
    formatters: <TextInputFormatter>[UPhoneInputFormatter(countryCode: _selectedCountry.dialCode, landline: widget.landline)],
    autoFillHints: const <String>[AutofillHints.telephoneNumber],
    contentPadding: widget.contentPadding ?? const EdgeInsets.only(left: 4, right: 12, top: 14, bottom: 14),
    margin: widget.margin,
    visible: widget.visible,
    opacity: widget.opacity,
    fit: widget.fit,
    fitAlignment: widget.fitAlignment,
    scale: widget.scale,
    rotate: widget.rotate,
    translate: widget.translate,
    center: widget.center,
    safeArea: widget.safeArea,
    expanded: widget.expanded,
    flexible: widget.flexible,
    positioned: widget.positioned,
    left: widget.left,
    top: widget.top,
    right: widget.right,
    bottom: widget.bottom,
    positionedWidth: widget.positionedWidth,
    positionedHeight: widget.positionedHeight,
    suffix: AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      transitionBuilder: (Widget child, Animation<double> animation) => ScaleTransition(scale: animation, child: child),
      child: _isComplete
          ? Icon(Icons.check_circle_rounded, key: const ValueKey<String>("valid"), size: 20, color: Theme.of(context).colorScheme.primary)
          : const SizedBox.shrink(key: ValueKey<String>("empty")),
    ),
    prefix: _CountrySelector(
      country: _selectedCountry,
      enabled: !widget.readOnly && widget.countryPicker,
      onTap: _openPicker,
    ),
  ).ltr();
}

class _CountrySelector extends StatelessWidget {
  const _CountrySelector({required this.country, required this.enabled, required this.onTap});

  final UCountry country;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => UContainer(
    onTap: enabled ? onTap : null,
    splash: true,
    radius: 10,
    padding: const EdgeInsets.only(left: 10, right: 6, top: 6, bottom: 6),
    margin: const EdgeInsets.only(left: 4),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        UCountryFlag(country: country),
        const SizedBox(width: 6),
        UTextBodyMedium(country.dialCode, fontWeight: FontWeight.w600, textDirection: TextDirection.ltr),
        if (enabled) Icon(Icons.expand_more_rounded, size: 18, color: Theme.of(context).colorScheme.onSurfaceVariant),
        const SizedBox(width: 8),
        SizedBox(
          height: 24,
          child: VerticalDivider(width: 1, thickness: 1, color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ],
    ),
  );
}

/// Flag image of a country (bundled with u). `UCountryFlag(country: UCountries.iran())`
class UCountryFlag extends StatelessWidget {
  const UCountryFlag({required this.country, super.key, this.width = 26});

  /// The country.
  final UCountry country;

  /// Width in logical pixels (null = size to content).
  final double width;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(4),
    child: Image.asset(
      "packages/u/lib/assets/flags/${country.flag}",
      width: width,
      height: width * 0.72,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Icon(Icons.flag_outlined, size: width, color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  );
}

class _UCountryPicker extends StatefulWidget {
  const _UCountryPicker({required this.selected, required this.searchController});

  final UCountry selected;
  final TextEditingController searchController;

  @override
  State<_UCountryPicker> createState() => _UCountryPickerState();
}

class _UCountryPickerState extends UState<_UCountryPicker> {
  List<UCountry> _countries = UCountries.countries;

  void _filter(String query) {
    final String q = query.trim().toLowerCase();
    setState(
      () => _countries = q.isEmpty
          ? UCountries.countries
          : UCountries.countries
                .where(
                  (UCountry i) =>
                      i.nameEn.toLowerCase().contains(q) || i.nameFa.contains(query.trim()) || i.dialCode.contains(q) || i.isoCode.toLowerCase().contains(q) || i.capitalEn.toLowerCase().contains(q),
                )
                .toList(),
    );
  }

  @override
  Widget build(BuildContext context) => UContainer(
    constraints: const BoxConstraints(maxHeight: 620, maxWidth: 460),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        UTextTitleMedium(U.s.selectItem(U.s.country), fontWeight: FontWeight.w600).pOnly(top: 16),
        UTextField(
          controller: widget.searchController,
          hintText: U.s.searchCountryCodeOrDialCode,
          prefix: const Icon(Icons.search_rounded, size: 20),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          margin: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          onChanged: _filter,
        ),
        if (_countries.isEmpty)
          UTextBodyMedium(U.s.noItemsFound(U.s.country), color: scheme.onSurfaceVariant).pAll(32).expanded()
        else
          ListView.separated(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            itemCount: _countries.length,
            separatorBuilder: (_, _) => const SizedBox(height: 2),
            itemBuilder: (BuildContext context, int index) {
              final UCountry country = _countries[index];
              final bool selected = country.dialCode == widget.selected.dialCode && country.isoCode == widget.selected.isoCode;
              return UContainer(
                onTap: () => Navigator.pop(context, country),
                splash: true,
                radius: 12,
                color: selected ? scheme.primaryContainer : null,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: <Widget>[
                    UCountryFlag(country: country, width: 30),
                    const SizedBox(width: 12),
                    UColumn(
                      expanded: 1,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        UTextBodyMedium(
                          isFa ? country.nameFa : country.nameEn,
                          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        UTextBodySmall(isFa ? country.capitalFa : country.capitalEn, color: scheme.onSurfaceVariant, maxLines: 1),
                      ],
                    ),
                    const SizedBox(width: 8),
                    UTextBodyMedium(country.dialCode, color: scheme.onSurfaceVariant, textDirection: TextDirection.ltr),
                    if (selected) Icon(Icons.check_rounded, size: 18, color: scheme.primary).pOnly(left: 8, right: 8),
                  ],
                ),
              );
            },
          ).expanded(),
      ],
    ),
  );
}

/// How UTextFieldPhoneNumber opens its country list.
enum UCountryPickerMode { dropdown, dialog, bottomSheet }

/// What UTextFieldPhoneNumber reports: full number, number without code and the country's details.
class UPhoneNumberData {
  /// Dial code, e.g. "+98".
  final String countryCode;

  /// Full international number, e.g. "+989121234567".
  final String phoneNumber;

  /// National number without dial code.
  final String phoneWithoutCode;

  /// Country name.
  final String countryName;

  /// Capital city.
  final String capital;

  /// Continent.
  final String continent;

  /// Main religion.
  final String primaryReligion;

  /// Currency.
  final String currency;

  /// Main language.
  final String primaryLanguage;

  /// Phone number with country details.
  UPhoneNumberData({
    required this.countryCode,
    required this.phoneNumber,
    required this.phoneWithoutCode,
    required this.countryName,
    required this.capital,
    required this.continent,
    required this.primaryReligion,
    required this.currency,
    required this.primaryLanguage,
  });
}

/// Async search field that collects several picks as removable chips. `UTextFieldAutoCompleteAsyncMulti<Tag>(selected: tags, fetchData: api.searchTags, labelBuilder: (t) => t.title)`
class UTextFieldAutoCompleteAsyncMulti<T> extends StatefulWidget {
  const UTextFieldAutoCompleteAsyncMulti({required this.selected, required this.fetchData, required this.labelBuilder, this.hintText, this.margin, this.onChanged, super.key});

  /// The picked items; this list is updated in place.
  final List<T> selected;

  /// Returns results for the typed query.
  final Future<List<T>> Function(String query) fetchData;

  /// Text shown for an item (also used to spot duplicates).
  final String Function(T) labelBuilder;

  /// Grey hint shown while empty.
  final String? hintText;

  /// Space outside, around the widget.
  final EdgeInsetsGeometry? margin;

  /// Called with the list after an item is added or removed.
  final void Function(List<T> selected)? onChanged;

  @override
  State<UTextFieldAutoCompleteAsyncMulti<T>> createState() => _UTextFieldAutoCompleteAsyncMultiState<T>();
}

class _UTextFieldAutoCompleteAsyncMultiState<T> extends State<UTextFieldAutoCompleteAsyncMulti<T>> {
  bool _has(T item) => widget.selected.any((T x) => widget.labelBuilder(x) == widget.labelBuilder(item));

  @override
  Widget build(BuildContext context) => UColumn(
    crossAxisAlignment: CrossAxisAlignment.start,
    margin: widget.margin,
    spacing: 6,
    children: <Widget>[
      UTextFieldAutoCompleteAsync<T>(
        hintText: widget.hintText,
        selectedItem: null,
        labelBuilder: widget.labelBuilder,
        fetchData: widget.fetchData,
        onChanged: (T? i) {
          if (i != null && !_has(i)) {
            setState(() => widget.selected.add(i));
            widget.onChanged?.call(widget.selected);
          }
        },
      ),
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children: widget.selected
            .map(
              (T i) => Chip(
                label: Text(widget.labelBuilder(i)),
                onDeleted: () {
                  setState(() => widget.selected.remove(i));
                  widget.onChanged?.call(widget.selected);
                },
              ),
            )
            .toList(),
      ),
    ],
  );
}
