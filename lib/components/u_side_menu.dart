import "dart:math" as math;

import "package:u/utilities.dart";

/// How the selected item is highlighted: bar, pill, filled, gradient or none.
enum USideMenuIndicatorStyle { bar, pill, filled, gradient, none }

/// Side menu state: expanded, rail (icons only) or hidden (drawer).
enum USideMenuMode { expanded, rail, hidden }

/// Base of side-menu rows: UMenuItem, UMenuGroup, UMenuHeader.
abstract class UMenuEntry {
  const UMenuEntry();
}

/// Section title in the side menu. `const UMenuHeader("Reports")`
class UMenuHeader extends UMenuEntry {
  /// Label text.
  final String label;

  const UMenuHeader(this.label);
}

/// One side-menu row. `UMenuItem(id: "users", title: "Users", icon: Icons.people)`
class UMenuItem extends UMenuEntry {
  /// Unique id.
  final String id;

  /// Title text.
  final String title;

  /// Icon shown with it.
  final IconData icon;

  /// Icon when selected.
  final IconData? selectedIcon;

  /// Called when tapped.
  final VoidCallback? onTap;

  /// Small badge text, e.g. "3".
  final String? badge;

  /// Badge color.
  final Color? badgeColor;

  /// Widget at the end.
  final Widget? trailing;

  /// Can be pinned to the top.
  final bool pinnable;

  /// Text shown on long press / mouse hover.
  final String? tooltip;

  const UMenuItem({
    required this.id,
    required this.title,
    required this.icon,
    this.selectedIcon,
    this.onTap,
    this.badge,
    this.badgeColor,
    this.trailing,
    this.pinnable = true,
    this.tooltip,
  });
}

/// Collapsible group of items. `UMenuGroup(id: "settings", title: "Settings", icon: Icons.settings, children: [UMenuItem(id: "profile", title: "Profile", icon: Icons.person)])`
class UMenuGroup extends UMenuEntry {
  /// Unique id.
  final String id;

  /// Title text.
  final String title;

  /// Icon shown with it.
  final IconData icon;

  /// Child widgets.
  final List<UMenuEntry> children;

  /// Starts open.
  final bool initiallyExpanded;

  const UMenuGroup({
    required this.id,
    required this.title,
    required this.icon,
    required this.children,
    this.initiallyExpanded = false,
  });
}

/// Controls a USideMenu: selection, expanded/rail/drawer mode, search, pinned items, open/close. `final USideMenuController menu = USideMenuController(selectedId: "home");`
class USideMenuController extends ChangeNotifier {
  USideMenuController({
    this._selectedId,
    this._mode,
    Set<String>? expandedGroups,
    Set<String>? pinnedIds,
  }) : _expandedGroups = expandedGroups ?? <String>{},
       _pinnedIds = pinnedIds ?? <String>{};

  String? _selectedId;
  USideMenuMode? _mode;
  USideMenuMode _resolvedMode = USideMenuMode.expanded;
  bool _drawerOpen = false;
  bool _disposed = false;
  String _search = "";
  final Set<String> _expandedGroups;
  final Set<String> _pinnedIds;

  /// Id of the selected item.
  String? get selectedId => _selectedId;

  /// Id of the selected item.
  set selectedId(String? value) {
    if (_selectedId != value) {
      _selectedId = value;
      notifyListeners();
    }
  }

  /// Selects an item (and closes the drawer on phones).
  void select(String id) => selectedId = id;

  /// Forced mode, or null to follow screen width.
  USideMenuMode? get mode => _mode;

  /// Forced mode, or null to follow screen width.
  set mode(USideMenuMode? value) {
    if (_mode != value) {
      _mode = value;
      notifyListeners();
    }
  }

  /// Mode actually shown now.
  USideMenuMode get resolvedMode => _resolvedMode;

  /// True when shown as a drawer (phones).
  bool get isDrawerMode => _resolvedMode == USideMenuMode.hidden;

  /// True while the drawer is open.
  bool get isDrawerOpen => _drawerOpen;

  /// True when collapsed to a rail.
  bool get collapsed => _resolvedMode == USideMenuMode.rail;

  /// True when collapsed to a rail.
  set collapsed(bool value) => mode = value ? USideMenuMode.rail : USideMenuMode.expanded;

  /// Expands/collapses the menu.
  void toggleCollapsed() => collapsed = !collapsed;

  /// Switches the wide menu and the icon rail. Phones stay a drawer.
  void cycleMode() => mode = _resolvedMode == USideMenuMode.expanded ? USideMenuMode.rail : USideMenuMode.expanded;

  /// Current search text.
  String get search => _search;

  /// Current search text.
  set search(String value) {
    if (_search != value) {
      _search = value;
      notifyListeners();
    }
  }

  /// True when a group is open.
  bool isGroupExpanded(String id) => _expandedGroups.contains(id);

  /// Opens/closes a group.
  void toggleGroup(String id) {
    if (!_expandedGroups.remove(id)) _expandedGroups.add(id);
    notifyListeners();
  }

  /// Opens or closes a group.
  void setGroupExpanded(String id, bool expanded) {
    final bool changed = expanded ? _expandedGroups.add(id) : _expandedGroups.remove(id);
    if (changed) notifyListeners();
  }

  /// True when an item is pinned.
  bool isPinned(String id) => _pinnedIds.contains(id);

  /// Ids of pinned items.
  Set<String> get pinnedIds => Set<String>.unmodifiable(_pinnedIds);

  /// Pins/unpins an item.
  void togglePin(String id) {
    if (!_pinnedIds.remove(id)) _pinnedIds.add(id);
    notifyListeners();
  }

  VoidCallback? _openDrawerCb;
  VoidCallback? _closeDrawerCb;

  /// Used by USideMenu to connect its drawer.
  void attachDrawer(VoidCallback open, VoidCallback close) {
    _openDrawerCb = open;
    _closeDrawerCb = close;
  }

  /// Used by USideMenu to disconnect its drawer.
  void detachDrawer() {
    _openDrawerCb = null;
    _closeDrawerCb = null;
  }

  /// Opens the drawer (phones).
  void openDrawer() => _openDrawerCb?.call();

  /// Closes the drawer.
  void closeDrawer() => _closeDrawerCb?.call();

  /// Opens/closes the drawer.
  void toggleDrawer() {
    if (_drawerOpen) {
      closeDrawer();
    } else {
      openDrawer();
    }
  }

  void _notifyAfterFrame() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!_disposed) notifyListeners();
  });

  void _setResolvedMode(USideMenuMode value) {
    if (_resolvedMode == value) return;
    _resolvedMode = value;
    _notifyAfterFrame();
  }

  void _setDrawerOpen(bool value) {
    if (_drawerOpen == value) return;
    _drawerOpen = value;
    _notifyAfterFrame();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Colors, sizes and animation of USideMenu; USideMenuTheme.from(context) follows the app theme.
class USideMenuTheme {
  /// Width when expanded.
  final double expandedWidth;

  /// Width as a rail.
  final double railWidth;

  /// Background color.
  final Color backgroundColor;

  /// Background gradient.
  final Gradient? backgroundGradient;

  /// Selected row background.
  final Color selectedItemColor;

  /// Color while a mouse hovers (desktop, web).
  final Color hoverColor;

  /// Indicator color.
  final Color indicatorColor;

  /// Selected row text color.
  final Color selectedTextColor;

  /// Row text color.
  final Color unselectedTextColor;

  /// Selected row icon color.
  final Color selectedIconColor;

  /// Row icon color.
  final Color unselectedIconColor;

  /// Row text style.
  final TextStyle? itemTextStyle;

  /// Section header style.
  final TextStyle? headerTextStyle;

  /// Icon size.
  final double iconSize;

  /// Gap between rows.
  final double itemSpacing;

  /// Padding of each item.
  final EdgeInsetsGeometry itemPadding;

  /// Row corner radius.
  final BorderRadius itemRadius;

  /// Selected highlight style.
  final USideMenuIndicatorStyle indicatorStyle;

  /// Length of the animation.
  final Duration animationDuration;

  /// Expand/collapse curve.
  final Curve animationCurve;

  /// Lifts rows on mouse hover.
  final bool enableHoverElevation;

  /// Menu shadow.
  final List<BoxShadow>? shadow;

  /// Dim color behind the drawer.
  final Color scrimColor;

  /// Divider color.
  final Color dividerColor;

  const USideMenuTheme({
    required this.backgroundColor,
    required this.selectedItemColor,
    required this.hoverColor,
    required this.indicatorColor,
    required this.selectedTextColor,
    required this.unselectedTextColor,
    required this.selectedIconColor,
    required this.unselectedIconColor,
    required this.scrimColor,
    required this.dividerColor,
    this.expandedWidth = 280,
    this.railWidth = 84,
    this.backgroundGradient,
    this.itemTextStyle,
    this.headerTextStyle,
    this.iconSize = 22,
    this.itemSpacing = 4,
    this.itemPadding = const EdgeInsets.symmetric(horizontal: 12),
    this.itemRadius = const BorderRadius.all(Radius.circular(14)),
    this.indicatorStyle = USideMenuIndicatorStyle.bar,
    this.animationDuration = const Duration(milliseconds: 600),
    this.animationCurve = Curves.easeOutCubic,
    this.enableHoverElevation = true,
    this.shadow,
  });

  /// Theme built from the app's colors.
  factory USideMenuTheme.from(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final Color bg = cs.primary;
    final Color on = cs.onPrimary;
    return USideMenuTheme(
      backgroundColor: bg,
      backgroundGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          Color.alphaBlend(Colors.white.withValues(alpha: 0.04), bg),
          Color.alphaBlend(Colors.black.withValues(alpha: 0.16), bg),
        ],
      ),
      selectedItemColor: on.withValues(alpha: 0.16),
      hoverColor: on.withValues(alpha: 0.08),
      indicatorColor: on,
      selectedTextColor: on,
      unselectedTextColor: on.withValues(alpha: 0.74),
      selectedIconColor: on,
      unselectedIconColor: on.withValues(alpha: 0.74),
      headerTextStyle: TextStyle(
        color: on.withValues(alpha: 0.5),
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
      shadow: <BoxShadow>[
        BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 24, offset: const Offset(0, 8)),
      ],
      scrimColor: Colors.black.withValues(alpha: 0.5),
      dividerColor: on.withValues(alpha: 0.12),
    );
  }

  /// Copy with some fields changed.
  USideMenuTheme copyWith({
    double? expandedWidth,
    double? railWidth,
    Color? backgroundColor,
    Gradient? backgroundGradient,
    Color? selectedItemColor,
    Color? hoverColor,
    Color? indicatorColor,
    Color? selectedTextColor,
    Color? unselectedTextColor,
    Color? selectedIconColor,
    Color? unselectedIconColor,
    TextStyle? itemTextStyle,
    TextStyle? headerTextStyle,
    double? iconSize,
    double? itemSpacing,
    EdgeInsetsGeometry? itemPadding,
    BorderRadius? itemRadius,
    USideMenuIndicatorStyle? indicatorStyle,
    Duration? animationDuration,
    Curve? animationCurve,
    bool? enableHoverElevation,
    List<BoxShadow>? shadow,
    Color? scrimColor,
    Color? dividerColor,
  }) => USideMenuTheme(
    expandedWidth: expandedWidth ?? this.expandedWidth,
    railWidth: railWidth ?? this.railWidth,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    backgroundGradient: backgroundGradient ?? this.backgroundGradient,
    selectedItemColor: selectedItemColor ?? this.selectedItemColor,
    hoverColor: hoverColor ?? this.hoverColor,
    indicatorColor: indicatorColor ?? this.indicatorColor,
    selectedTextColor: selectedTextColor ?? this.selectedTextColor,
    unselectedTextColor: unselectedTextColor ?? this.unselectedTextColor,
    selectedIconColor: selectedIconColor ?? this.selectedIconColor,
    unselectedIconColor: unselectedIconColor ?? this.unselectedIconColor,
    itemTextStyle: itemTextStyle ?? this.itemTextStyle,
    headerTextStyle: headerTextStyle ?? this.headerTextStyle,
    iconSize: iconSize ?? this.iconSize,
    itemSpacing: itemSpacing ?? this.itemSpacing,
    itemPadding: itemPadding ?? this.itemPadding,
    itemRadius: itemRadius ?? this.itemRadius,
    indicatorStyle: indicatorStyle ?? this.indicatorStyle,
    animationDuration: animationDuration ?? this.animationDuration,
    animationCurve: animationCurve ?? this.animationCurve,
    enableHoverElevation: enableHoverElevation ?? this.enableHoverElevation,
    shadow: shadow ?? this.shadow,
    scrimColor: scrimColor ?? this.scrimColor,
    dividerColor: dividerColor ?? this.dividerColor,
  );
}

/// Admin-style side menu: expands, collapses to a rail, becomes a drawer on phones; groups, badges, search, pinning, profile. `USideMenu(controller: menu, items: [UMenuItem(id: "home", title: "Home", icon: Icons.home)])`
class USideMenu extends StatefulWidget {
  const USideMenu({
    required this.controller,
    required this.items,
    super.key,
    this.theme,
    this.header,
    this.collapsedHeader,
    this.enableSearch = true,
    this.searchHint,
    this.enablePinning = true,
    this.pinnedSectionLabel,
    this.enableToggleButton = true,
    this.mobileBreakpoint = 720,
    this.autoCollapseBreakpoint = 1100,
    this.profileName,
    this.profileSubtitle,
    this.profileAvatar,
    this.profileMenuItems,
    this.onProfileMenuSelected,
    this.isDarkMode,
    this.onToggleTheme,
    this.version,
    this.footer,
  });

  /// Controller to read or change it from code.
  final USideMenuController controller;

  /// The items to show.
  final List<UMenuEntry> items;

  /// Colors and styles.
  final USideMenuTheme? theme;

  /// Widget at the top.
  final Widget? header;

  /// Logo shown when the menu is an icon rail. Falls back to [header].
  final Widget? collapsedHeader;

  /// Shows a search box that filters items.
  final bool enableSearch;

  /// Search box hint.
  final String? searchHint;

  /// Lets users pin items to the top.
  final bool enablePinning;

  /// Title of the pinned section.
  final String? pinnedSectionLabel;

  /// Shows the collapse/expand button.
  final bool enableToggleButton;

  /// Below this width it becomes a drawer.
  final double mobileBreakpoint;

  /// Below this width it collapses to a rail.
  final double autoCollapseBreakpoint;

  /// Name in the profile area.
  final String? profileName;

  /// Second line in the profile area.
  final String? profileSubtitle;

  /// Avatar widget in the profile area.
  final Widget? profileAvatar;

  /// Items of the profile popup menu.
  final List<UMenuItem>? profileMenuItems;

  /// Called with the id of a profile menu item.
  final ValueChanged<String>? onProfileMenuSelected;

  /// Shows a dark-mode switch with this state.
  final bool? isDarkMode;

  /// Called when the dark-mode switch changes.
  final ValueChanged<bool>? onToggleTheme;

  /// Version text at the bottom.
  final String? version;

  /// Widget at the bottom.
  final Widget? footer;

  @override
  State<USideMenu> createState() => _USideMenuState();
}

class _USideMenuState extends State<USideMenu> with TickerProviderStateMixin {
  late final AnimationController _reveal;
  late final AnimationController _drawer;
  final OverlayPortalController _portal = OverlayPortalController();
  final TextEditingController _searchCtrl = TextEditingController();
  late USideMenuTheme _t;

  @override
  void initState() {
    super.initState();
    _seedExpandedGroups(widget.items);
    _reveal = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..forward();
    _drawer = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
    widget.controller.addListener(_onControllerChanged);
    widget.controller.attachDrawer(_openDrawer, _closeDrawer);
  }

  void _seedExpandedGroups(List<UMenuEntry> entries) {
    for (final UMenuEntry e in entries) {
      if (e is UMenuGroup) {
        if (e.initiallyExpanded) widget.controller.setGroupExpanded(e.id, true);
        _seedExpandedGroups(e.children);
      }
    }
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant USideMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      oldWidget.controller.detachDrawer();
      widget.controller.addListener(_onControllerChanged);
      widget.controller.attachDrawer(_openDrawer, _closeDrawer);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    widget.controller.detachDrawer();
    _reveal.dispose();
    _drawer.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  bool get _isMobile => MediaQuery.sizeOf(context).width < widget.mobileBreakpoint;

  USideMenuMode get _mode {
    if (_isMobile) return USideMenuMode.hidden;
    final USideMenuMode? requested = widget.controller.mode;
    if (requested != null) return requested;
    return MediaQuery.sizeOf(context).width < widget.autoCollapseBreakpoint ? USideMenuMode.rail : USideMenuMode.expanded;
  }

  double _drawerWidth() => math.min(_t.expandedWidth, MediaQuery.sizeOf(context).width * 0.86);

  void _openDrawer() {
    _portal.show();
    _drawer.forward();
    widget.controller._setDrawerOpen(true);
  }

  Future<void> _closeDrawer() async {
    await _drawer.reverse();
    if (!mounted) return;
    _portal.hide();
    widget.controller._setDrawerOpen(false);
  }

  @override
  Widget build(BuildContext context) {
    _t = widget.theme ?? USideMenuTheme.from(context);
    final USideMenuMode mode = _mode;
    widget.controller._setResolvedMode(mode);
    if (mode != USideMenuMode.hidden && _portal.isShowing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _mode != USideMenuMode.hidden && _portal.isShowing) _closeDrawer();
      });
    }
    return OverlayPortal(
      controller: _portal,
      overlayChildBuilder: _buildDrawerOverlay,
      child: mode == USideMenuMode.hidden ? const SizedBox.shrink() : _buildPanel(mode, inOverlay: false),
    );
  }

  Widget _buildPanel(USideMenuMode mode, {required bool inOverlay, double? width}) {
    final double target = width ?? (mode == USideMenuMode.rail ? _t.railWidth : _t.expandedWidth);
    return AnimatedContainer(
      duration: _t.animationDuration,
      curve: _t.animationCurve,
      width: target,
      decoration: BoxDecoration(
        color: _t.backgroundGradient == null ? _t.backgroundColor : null,
        gradient: _t.backgroundGradient,
        boxShadow: inOverlay ? _t.shadow : null,
      ),
      child: ClipRect(
        child: OverflowBox(
          alignment: AlignmentDirectional.topStart,
          minWidth: target,
          maxWidth: target,
          child: _buildContent(mode == USideMenuMode.rail, inOverlay: inOverlay),
        ),
      ),
    );
  }

  Widget _buildDrawerOverlay(BuildContext context) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final Size size = MediaQuery.sizeOf(context);
    final CurvedAnimation curved = CurvedAnimation(parent: _drawer, curve: Curves.easeOutCubic);

    return SizedBox(
      width: size.width,
      height: size.height,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: FadeTransition(
              opacity: curved,
              child: UContainer(
                onTap: _closeDrawer,
                color: _t.scrimColor,
              ),
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            left: rtl ? null : 0,
            right: rtl ? 0 : null,
            child: SlideTransition(
              position: Tween<Offset>(begin: Offset(rtl ? 1 : -1, 0), end: Offset.zero).animate(curved),
              child: Material(
                color: Colors.transparent,
                child: _buildPanel(USideMenuMode.expanded, inOverlay: true, width: _drawerWidth()),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(bool collapsed, {required bool inOverlay}) => SafeArea(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildHeaderRow(collapsed, inOverlay: inOverlay),
        if (widget.enableSearch && !collapsed)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
            child: _buildSearchBox(),
          ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: collapsed ? 8 : 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: _buildEntries(collapsed),
            ),
          ),
        ),
        _buildFooter(collapsed),
      ],
    ),
  );

  Widget _buildHeaderRow(bool collapsed, {required bool inOverlay}) {
    final Widget? action = _buildHeaderAction(collapsed, inOverlay: inOverlay);

    if (collapsed) {
      final Widget? mark = widget.collapsedHeader ?? (widget.header == null ? null : _LogoFallback(header: widget.header!));
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ?mark,
            ?action,
          ],
        ),
      );
    }

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: <Widget>[
          Expanded(
            child: widget.header == null
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: widget.header,
                  ),
          ),
          ?action,
        ],
      ),
    );
  }

  Widget? _buildHeaderAction(bool collapsed, {required bool inOverlay}) {
    if (inOverlay) {
      final Widget close = IconButton(
        tooltip: U.s.close,
        color: _t.indicatorColor,
        icon: const Icon(Icons.close_rounded),
        onPressed: _closeDrawer,
      );
      if (_isMobile) return close;
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            tooltip: U.s.showItem(U.s.menu),
            color: _t.indicatorColor,
            icon: const Icon(Icons.view_sidebar_rounded),
            onPressed: () {
              widget.controller.mode = USideMenuMode.expanded;
              _closeDrawer();
            },
          ),
          close,
        ],
      );
    }

    if (!widget.enableToggleButton) return null;

    return IconButton(
      tooltip: collapsed ? U.s.showItem(U.s.menu) : U.s.collapse,
      color: _t.indicatorColor,
      icon: AnimatedRotation(
        turns: collapsed ? 0.5 : 0,
        duration: _t.animationDuration,
        child: const Icon(Icons.menu_open_rounded),
      ),
      onPressed: widget.controller.cycleMode,
    );
  }

  Widget _buildSearchBox() => TweenAnimationBuilder<double>(
    tween: Tween<double>(begin: 0.9, end: 1),
    duration: _t.animationDuration,
    curve: Curves.easeOutBack,
    builder: (BuildContext context, double scale, Widget? child) => Transform.scale(scale: scale, child: child),
    child: TextField(
      controller: _searchCtrl,
      onChanged: (String v) => widget.controller.search = v,
      style: TextStyle(color: _t.selectedTextColor, fontSize: 14),
      cursorColor: _t.indicatorColor,
      decoration: InputDecoration(
        isDense: true,
        hintText: widget.searchHint ?? U.s.search,
        hintStyle: TextStyle(color: _t.unselectedTextColor.withValues(alpha: 0.7), fontSize: 14),
        prefixIcon: Icon(Icons.search_rounded, color: _t.unselectedIconColor, size: 20),
        suffixIcon: widget.controller.search.isEmpty
            ? null
            : IconButton(
                icon: Icon(Icons.close_rounded, color: _t.unselectedIconColor, size: 18),
                onPressed: () {
                  _searchCtrl.clear();
                  widget.controller.search = "";
                },
              ),
        filled: true,
        fillColor: _t.hoverColor,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _t.indicatorColor.withValues(alpha: 0.6)),
        ),
      ),
    ),
  );

  List<Widget> _buildEntries(bool collapsed) {
    final String query = widget.controller.search.trim().toLowerCase();
    final bool searching = query.isNotEmpty;
    final List<Widget> out = <Widget>[];
    int revealIndex = 0;

    Widget reveal(Widget child) => _Reveal(parent: _reveal, index: revealIndex++, child: child);

    if (widget.enablePinning && !collapsed && !searching && widget.controller.pinnedIds.isNotEmpty) {
      final List<UMenuItem> pinned = _allItems().where((UMenuItem i) => widget.controller.isPinned(i.id)).toList();
      if (pinned.isNotEmpty) {
        out.add(reveal(_buildHeaderLabel(widget.pinnedSectionLabel ?? U.s.pinned)));
        for (final UMenuItem item in pinned) {
          out.add(reveal(_buildItemTile(item, collapsed: collapsed)));
        }
        out.add(reveal(_buildDivider()));
      }
    }

    for (final UMenuEntry entry in widget.items) {
      if (entry is UMenuHeader) {
        if (!collapsed && !searching) out.add(reveal(_buildHeaderLabel(entry.label)));
      } else if (entry is UMenuItem) {
        if (searching && !_matches(entry, query)) continue;
        out.add(reveal(_buildItemTile(entry, collapsed: collapsed)));
      } else if (entry is UMenuGroup) {
        if (searching && !_entryMatches(entry, query)) continue;

        if (collapsed) {
          out.add(reveal(_buildRailGroup(entry)));
        } else {
          out.add(reveal(_buildGroup(entry, depth: 0, searching: searching, query: query)));
        }
      }
    }

    if (searching && out.isEmpty) {
      out.add(
        Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            U.s.noResults,
            textAlign: .center,
            style: TextStyle(color: _t.unselectedTextColor),
          ),
        ),
      );
    }
    return out;
  }

  List<UMenuItem> _allItems() {
    final List<UMenuItem> result = <UMenuItem>[];
    for (final UMenuEntry e in widget.items) {
      if (e is UMenuItem) result.add(e);
      if (e is UMenuGroup) result.addAll(_collectLeafItems(e));
    }
    return result;
  }

  // Flattens a group's entire subtree down to its leaf items.
  List<UMenuItem> _collectLeafItems(UMenuGroup group) {
    final List<UMenuItem> result = <UMenuItem>[];
    for (final UMenuEntry child in group.children) {
      if (child is UMenuItem) result.add(child);
      if (child is UMenuGroup) result.addAll(_collectLeafItems(child));
    }
    return result;
  }

  bool _matches(UMenuItem item, String query) => item.title.toLowerCase().contains(query);

  bool _entryMatches(UMenuEntry entry, String query) {
    if (entry is UMenuItem) return _matches(entry, query);
    if (entry is UMenuGroup) return entry.title.toLowerCase().contains(query) || entry.children.any((UMenuEntry c) => _entryMatches(c, query));
    return false;
  }

  List<UMenuEntry> _filterChildren(UMenuGroup group, bool searching, String query) {
    if (!searching || group.title.toLowerCase().contains(query)) return group.children;
    return group.children.where((UMenuEntry c) => _entryMatches(c, query)).toList();
  }

  Widget _buildGroup(UMenuGroup group, {required int depth, required bool searching, required String query}) {
    final List<Widget> childWidgets = <Widget>[];
    for (final UMenuEntry child in _filterChildren(group, searching, query)) {
      if (child is UMenuHeader) {
        childWidgets.add(_buildHeaderLabel(child.label));
      } else if (child is UMenuItem) {
        childWidgets.add(_buildItemTile(child, collapsed: false, depth: depth + 1));
      } else if (child is UMenuGroup) {
        childWidgets.add(_buildGroup(child, depth: depth + 1, searching: searching, query: query));
      }
    }
    return _GroupTile(
      key: ValueKey<String>("group-${group.id}"),
      group: group,
      theme: _t,
      depth: depth,
      expanded: searching || widget.controller.isGroupExpanded(group.id),
      forceExpanded: searching,
      onToggle: () => widget.controller.toggleGroup(group.id),
      childWidgets: childWidgets,
    );
  }

  // On the icon rail a group is one icon; its items open in a menu beside the rail.
  Widget _buildRailGroup(UMenuGroup group) => MenuAnchor(
    style: const MenuStyle(alignment: AlignmentDirectional.topEnd),
    alignmentOffset: const Offset(8, 0),
    menuChildren: <Widget>[
      Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 4), child: Text(group.title, style: Theme.of(context).textTheme.labelLarge)),
      ..._railMenuChildren(group),
    ],
    builder: (BuildContext context, MenuController menu, Widget? child) => _ItemTile(
      item: UMenuItem(id: group.id, title: group.title, icon: group.icon),
      theme: _t,
      collapsed: true,
      selected: _collectLeafItems(group).any((UMenuItem i) => i.id == widget.controller.selectedId),
      pinned: false,
      enablePinning: false,
      onTap: () => menu.isOpen ? menu.close() : menu.open(),
      onTogglePin: () {},
    ),
  );

  List<Widget> _railMenuChildren(UMenuGroup group) => <Widget>[
    for (final UMenuEntry e in group.children)
      if (e is UMenuItem)
        MenuItemButton(
          leadingIcon: Icon(e.icon, size: 20),
          trailingIcon: widget.controller.selectedId == e.id ? const Icon(Icons.check_rounded, size: 18) : null,
          onPressed: () => _selectItem(e),
          child: Text(e.title),
        )
      else if (e is UMenuGroup)
        SubmenuButton(leadingIcon: Icon(e.icon, size: 20), menuChildren: _railMenuChildren(e), child: Text(e.title)),
  ];

  void _selectItem(UMenuItem item) {
    item.onTap?.call();
    widget.controller.select(item.id);
    if (_portal.isShowing) _closeDrawer();
  }

  Widget _buildHeaderLabel(String label) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 14, 16, 6),
    child: Text(label, style: _t.headerTextStyle),
  );

  Widget _buildDivider() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
    child: Divider(height: 1, thickness: 1, color: _t.dividerColor),
  );

  Widget _buildItemTile(UMenuItem item, {required bool collapsed, int depth = 0}) => _ItemTile(
    item: item,
    theme: _t,
    collapsed: collapsed,
    depth: depth,
    selected: widget.controller.selectedId == item.id,
    pinned: widget.controller.isPinned(item.id),
    enablePinning: widget.enablePinning && item.pinnable,
    onTap: () => _selectItem(item),
    onTogglePin: () => widget.controller.togglePin(item.id),
  );

  Widget _buildFooter(bool collapsed) {
    if (widget.footer != null) return widget.footer!;

    final bool hasProfile = widget.profileName != null || widget.profileAvatar != null;
    final bool hasTheme = widget.isDarkMode != null && widget.onToggleTheme != null;
    if (!hasProfile && !hasTheme && widget.version == null) return const SizedBox.shrink();

    return UContainer(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      border: Border(top: BorderSide(color: _t.dividerColor)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (hasTheme) _buildThemeToggle(collapsed),
          if (hasProfile) _buildProfile(collapsed),
          if (widget.version != null && !collapsed)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                widget.version!,
                textAlign: .center,
                style: TextStyle(color: _t.unselectedTextColor.withValues(alpha: 0.6), fontSize: 11),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildThemeToggle(bool collapsed) {
    final bool dark = widget.isDarkMode ?? false;
    final Widget icon = AnimatedSwitcher(
      duration: _t.animationDuration,
      transitionBuilder: (Widget child, Animation<double> a) => RotationTransition(
        turns: Tween<double>(begin: 0.75, end: 1).animate(a),
        child: FadeTransition(opacity: a, child: child),
      ),
      child: Icon(
        dark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
        key: ValueKey<bool>(dark),
        color: _t.indicatorColor,
        size: 20,
      ),
    );

    if (collapsed) {
      return IconButton(
        tooltip: dark ? U.s.lightMode : U.s.darkMode,
        onPressed: () => widget.onToggleTheme!(!dark),
        icon: icon,
      );
    }

    return InkWell(
      borderRadius: _t.itemRadius,
      onTap: () => widget.onToggleTheme!(!dark),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: <Widget>[
            icon,
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                dark ? U.s.darkMode : U.s.lightMode,
                style: TextStyle(color: _t.selectedTextColor, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
            _MiniSwitch(value: dark, color: _t.indicatorColor, track: _t.hoverColor),
          ],
        ),
      ),
    );
  }

  String _initial(String? name) {
    final String n = (name ?? "").trim();
    return n.isEmpty ? "?" : n.substring(0, 1).toUpperCase();
  }

  Widget _buildProfile(bool collapsed) {
    final Widget avatar =
        widget.profileAvatar ??
        CircleAvatar(
          radius: 18,
          backgroundColor: _t.indicatorColor.withValues(alpha: 0.2),
          child: Text(
            _initial(widget.profileName),
            style: TextStyle(color: _t.indicatorColor, fontWeight: FontWeight.w700),
          ),
        );

    final Widget row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        mainAxisAlignment: collapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: <Widget>[
          avatar,
          if (!collapsed) ...<Widget>[
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    widget.profileName ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: _t.selectedTextColor, fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  if (widget.profileSubtitle != null)
                    Text(
                      widget.profileSubtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: _t.unselectedTextColor, fontSize: 12),
                    ),
                ],
              ),
            ),
            if (widget.profileMenuItems != null && widget.profileMenuItems!.isNotEmpty) Icon(Icons.more_vert_rounded, color: _t.unselectedIconColor, size: 20),
          ],
        ],
      ),
    );

    if (widget.profileMenuItems == null || widget.profileMenuItems!.isEmpty) {
      return Material(color: Colors.transparent, child: row);
    }

    return PopupMenuButton<String>(
      tooltip: "",
      offset: const Offset(0, -8),
      onSelected: (String id) => widget.onProfileMenuSelected?.call(id),
      itemBuilder: (BuildContext context) => widget.profileMenuItems!
          .map(
            (UMenuItem i) => PopupMenuItem<String>(
              value: i.id,
              child: Row(
                children: <Widget>[
                  Icon(i.icon, size: 20),
                  const SizedBox(width: 12),
                  Text(i.title),
                ],
              ),
            ),
          )
          .toList(),
      child: InkWell(borderRadius: _t.itemRadius, child: row),
    );
  }
}

class _ItemTile extends StatefulWidget {
  const _ItemTile({
    required this.item,
    required this.theme,
    required this.collapsed,
    required this.selected,
    required this.pinned,
    required this.enablePinning,
    required this.onTap,
    required this.onTogglePin,
    this.depth = 0,
  });

  final UMenuItem item;
  final USideMenuTheme theme;
  final bool collapsed;
  final int depth;
  final bool selected;
  final bool pinned;
  final bool enablePinning;
  final VoidCallback onTap;
  final VoidCallback onTogglePin;

  @override
  State<_ItemTile> createState() => _ItemTileState();
}

class _ItemTileState extends State<_ItemTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final USideMenuTheme t = widget.theme;
    final bool selected = widget.selected;
    final bool active = selected;

    final Color bg = _backgroundColor();
    final Color iconColor = active ? t.selectedIconColor : t.unselectedIconColor;
    final Color textColor = active ? t.selectedTextColor : t.unselectedTextColor;

    final Widget iconData = Icon(
      active ? (widget.item.selectedIcon ?? widget.item.icon) : widget.item.icon,
      size: t.iconSize,
      color: iconColor,
    );

    final Widget icon = widget.item.badge == null
        ? iconData
        : Badge(
            label: Text(widget.item.badge!, style: const TextStyle(fontSize: 10)),
            backgroundColor: widget.item.badgeColor ?? Colors.redAccent,
            child: iconData,
          );

    final Widget tile = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: _hover && t.enableHoverElevation ? 1.05 : 1,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: t.itemPadding.horizontal / 2,
            vertical: t.itemSpacing / 2,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: t.itemRadius,
              onTap: widget.onTap,
              child: AnimatedContainer(
                duration: t.animationDuration,
                curve: t.animationCurve,
                decoration: BoxDecoration(
                  color: t.indicatorStyle == USideMenuIndicatorStyle.gradient && active ? null : bg,
                  gradient: t.indicatorStyle == USideMenuIndicatorStyle.gradient && active
                      ? LinearGradient(
                          colors: <Color>[
                            t.indicatorColor.withValues(alpha: 0.28),
                            t.indicatorColor.withValues(alpha: 0.06),
                          ],
                        )
                      : null,
                  borderRadius: t.itemRadius,
                ),
                child: widget.collapsed
                    ? SizedBox(
                        height: 52,
                        child: Row(
                          children: <Widget>[
                            _buildLeadingIndicator(active),
                            Expanded(child: Center(child: icon)),
                          ],
                        ),
                      )
                    : ListTile(
                        leading: _buildLeadingIndicator(active),
                        title: ListTile(
                          leading: icon,
                          title: AnimatedDefaultTextStyle(
                            duration: t.animationDuration,
                            style: Theme.of(context).textTheme.bodyLarge!.merge(t.itemTextStyle).copyWith(color: textColor, fontWeight: active ? FontWeight.w700 : FontWeight.w500),
                            child: Text(widget.item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          trailing: _buildTrailing(t),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.collapsed) {
      return Tooltip(
        message: widget.item.tooltip ?? widget.item.title,
        preferBelow: false,
        child: tile,
      );
    }
    return tile;
  }

  Widget _buildLeadingIndicator(bool active) {
    if (widget.theme.indicatorStyle != USideMenuIndicatorStyle.bar) {
      return const SizedBox(width: 4);
    }
    return AnimatedContainer(
      duration: widget.theme.animationDuration,
      curve: widget.theme.animationCurve,
      width: 4,
      height: active ? 32 : 0,
      margin: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
        color: widget.theme.indicatorColor,
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(4)),
      ),
    );
  }

  Widget _buildTrailing(USideMenuTheme t) {
    if (widget.enablePinning && (_hover || widget.pinned)) {
      return IconButton(
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
        tooltip: widget.pinned ? U.s.unpin : U.s.pin,
        icon: Icon(
          widget.pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
          size: 16,
          color: widget.pinned ? t.indicatorColor : t.unselectedIconColor,
        ),
        onPressed: widget.onTogglePin,
      );
    }
    if (widget.item.trailing != null) {
      return Padding(padding: const EdgeInsets.only(right: 8), child: widget.item.trailing);
    }
    return const SizedBox(width: 8);
  }

  Color _backgroundColor() {
    final USideMenuTheme t = widget.theme;
    if (widget.selected) {
      switch (t.indicatorStyle) {
        case USideMenuIndicatorStyle.none:
        case USideMenuIndicatorStyle.bar:
          return _hover ? t.selectedItemColor.withValues(alpha: 0.22) : t.selectedItemColor;
        case USideMenuIndicatorStyle.pill:
        case USideMenuIndicatorStyle.filled:
          return t.indicatorColor.withValues(alpha: _hover ? 0.26 : 0.2);
        case USideMenuIndicatorStyle.gradient:
          return Colors.transparent;
      }
    }
    return _hover ? t.hoverColor : Colors.transparent;
  }
}

class _GroupTile extends StatelessWidget {
  const _GroupTile({
    required this.group,
    required this.theme,
    required this.depth,
    required this.expanded,
    required this.forceExpanded,
    required this.onToggle,
    required this.childWidgets,
    super.key,
  });

  final UMenuGroup group;
  final USideMenuTheme theme;
  final int depth;
  final bool expanded;
  final bool forceExpanded;
  final VoidCallback onToggle;
  final List<Widget> childWidgets;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      ListTile(
        onTap: forceExpanded ? null : onToggle,
        contentPadding: EdgeInsets.only(left: (16 + depth * 14).toDouble(), right: 8),
        leading: Icon(group.icon, size: theme.iconSize, color: theme.unselectedIconColor),
        title: UTextBodyMedium(
          group.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          color: theme.unselectedTextColor,
        ),
        trailing: AnimatedRotation(
          turns: expanded ? 0.5 : 0,
          duration: theme.animationDuration,
          curve: theme.animationCurve,
          child: Icon(Icons.keyboard_arrow_down_rounded, color: theme.unselectedIconColor),
        ),
      ).pSymmetric(
        horizontal: theme.itemPadding.horizontal / 2,
        vertical: theme.itemSpacing / 2,
      ),
      AnimatedSize(
        duration: theme.animationDuration,
        curve: theme.animationCurve,
        alignment: Alignment.topCenter,
        child: ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: expanded ? 1 : 0,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: childWidgets,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class _Reveal extends StatelessWidget {
  const _Reveal({required this.parent, required this.index, required this.child});

  final Animation<double> parent;
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double start = math.min(index * 0.05, 0.7);
    final Animation<double> anim = CurvedAnimation(
      parent: parent,
      curve: Interval(start, math.min(start + 0.5, 1), curve: Curves.easeOutCubic),
    );
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return AnimatedBuilder(
      animation: anim,
      builder: (BuildContext context, Widget? child) {
        final double t = anim.value;
        final double dx = (1 - t) * 18 * (rtl ? -1 : 1);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(offset: Offset(dx, 0), child: child),
        );
      },
      child: child,
    );
  }
}

class _LogoFallback extends StatelessWidget {
  const _LogoFallback({required this.header});

  final Widget header;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 40,
    height: 40,
    // A header that fills its row (Expanded) needs a width to fill; without one it cannot be laid out.
    child: FittedBox(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 240), child: header)),
  );
}

class _MiniSwitch extends StatelessWidget {
  const _MiniSwitch({required this.value, required this.color, required this.track});

  final bool value;
  final Color color;
  final Color track;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 240),
    curve: Curves.easeOut,
    width: 40,
    height: 22,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: value ? color.withValues(alpha: 0.35) : track,
      borderRadius: BorderRadius.circular(20),
    ),
    child: AnimatedAlign(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
      alignment: value ? Alignment.centerRight : Alignment.centerLeft,
      child: UContainer(
        width: 16,
        height: 16,
        color: color,
        shape: BoxShape.circle,
      ),
    ),
  );
}
