import "package:u/utilities.dart";

/// A point of a 360° photo that leads somewhere, like the door to the next room. [yaw] is in degrees, 0 at the photo's left edge.
class UPanoramaHotspot {
  const UPanoramaHotspot({required this.yaw, required this.label, this.pitch = 0, this.onTap});

  final double yaw;
  final double pitch;
  final String label;
  final VoidCallback? onTap;
}

/// Shows an equirectangular 360° photo that the user turns by dragging or with the arrow buttons; it wraps around without an edge.
/// `UPanoramaView(url: media.url, hotspots: <UPanoramaHotspot>[UPanoramaHotspot(yaw: 120, label: "Kitchen", onTap: ...)])`
class UPanoramaView extends StatefulWidget {
  const UPanoramaView({required this.url, super.key, this.hotspots = const <UPanoramaHotspot>[], this.initialYaw = 0, this.showButtons = true, this.turnLabel});

  final String url;
  final List<UPanoramaHotspot> hotspots;
  final double initialYaw;
  final bool showButtons;

  /// The accessibility label of the turn buttons.
  final String? turnLabel;

  @override
  State<UPanoramaView> createState() => _UPanoramaViewState();
}

class _UPanoramaViewState extends State<UPanoramaView> with SingleTickerProviderStateMixin {
  late double _yaw = widget.initialYaw;
  late final AnimationController _turn = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();
    _turn.addListener(() {
      if (_animation != null) setState(() => _yaw = _animation!.value);
    });
  }

  @override
  void didUpdateWidget(UPanoramaView old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url) _yaw = widget.initialYaw;
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  void _by(double degrees) {
    _animation = Tween<double>(begin: _yaw, end: _yaw + degrees).animate(CurvedAnimation(parent: _turn, curve: Curves.easeOut));
    _turn.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints box) {
      final double h = box.maxHeight.isFinite ? box.maxHeight : 300;
      final double w = h * 2;
      final double offset = -(((_yaw % 360) + 360) % 360) / 360 * w;
      final ColorScheme scheme = Theme.of(context).colorScheme;
      return GestureDetector(
        onHorizontalDragUpdate: (DragUpdateDetails d) => setState(() => _yaw -= d.delta.dx / w * 360),
        child: ClipRect(
          child: Stack(
            children: <Widget>[
              for (final double start in <double>[offset, offset + w, offset + 2 * w])
                Positioned(
                  left: start,
                  top: 0,
                  width: w,
                  height: h,
                  child: Stack(
                    children: <Widget>[
                      Positioned.fill(child: UImage(widget.url, fit: BoxFit.fill)),
                      for (final UPanoramaHotspot s in widget.hotspots)
                        Positioned(
                          left: s.yaw / 360 * w - 60,
                          top: (0.5 - s.pitch / 180) * h - 18,
                          width: 120,
                          child: Center(
                            child: Material(
                              color: scheme.surface,
                              shape: const StadiumBorder(),
                              child: InkWell(
                                customBorder: const StadiumBorder(),
                                onTap: s.onTap,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      Icon(Icons.near_me_rounded, size: 16, color: scheme.primary),
                                      const SizedBox(width: 4),
                                      Flexible(child: UTextLabelMedium(s.label, maxLines: 1)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              if (widget.showButtons)
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      IconButton.filledTonal(tooltip: widget.turnLabel, onPressed: () => _by(-45), icon: const Icon(Icons.rotate_left_rounded)),
                      const SizedBox(width: 12),
                      IconButton.filledTonal(tooltip: widget.turnLabel, onPressed: () => _by(45), icon: const Icon(Icons.rotate_right_rounded)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}
