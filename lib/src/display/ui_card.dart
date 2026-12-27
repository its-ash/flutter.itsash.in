import 'package:flutter/material.dart';

import 'package:theme/src/foundation/foundation.dart';

/// Visual style of a [UiCard].
enum UiCardVariant {
  /// Page-colored fill with a 1 px hairline border, radius 16.
  outlined,

  /// Cool tonal container surface (`#F0F4F9` light, `#1E1F20` dark), no border.
  filled,

  /// Raised surface with Google Material level 2 shadow.
  elevated,

  /// No fill and no border; only shows feedback when tapped.
  ghost,
}

/// Google Material 3 rounded content container.
///
/// Optimized: non-interactive, unselected cards skip `AnimatedContainer` and
/// `AnimatedScale` wrappers to minimize widget depth in scrollable lists.
class UiCard extends StatefulWidget {
  const UiCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(UiSpace.lg),
    this.onTap,
    this.onLongPress,
    this.variant = UiCardVariant.outlined,
    this.selected = false,
    this.header,
    this.footer,
    this.radius = UiRadius.lg,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final UiCardVariant variant;
  final bool selected;
  final Widget? header;
  final Widget? footer;
  final double radius;
  final String? semanticLabel;

  @override
  State<UiCard> createState() => _UiCardState();
}

class _UiCardState extends State<UiCard> {
  bool _pressed = false;

  bool get _interactive => widget.onTap != null || widget.onLongPress != null;

  void _setPressed(bool v) {
    if (_pressed != v) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radius = UiRadius.all(widget.radius);
    final selected = widget.selected;

    final Color fill = switch (widget.variant) {
      UiCardVariant.outlined => colors.background,
      UiCardVariant.elevated => colors.surfaceRaised,
      UiCardVariant.filled => colors.surface,
      UiCardVariant.ghost => Colors.transparent,
    };
    final Color borderColor = selected
        ? colors.accent
        : widget.variant == UiCardVariant.outlined
        ? colors.border
        : Colors.transparent;

    final sections = <Widget>[
      if (widget.header != null) ...[Padding(padding: widget.padding, child: widget.header), const Divider(height: 1)],
      Padding(padding: widget.padding, child: widget.child),
      if (widget.footer != null) ...[const Divider(height: 1), Padding(padding: widget.padding, child: widget.footer)],
    ];
    Widget content = sections.length == 1
        ? sections.first
        : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: sections);

    if (_interactive) {
      content = InkWell(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        onHighlightChanged: _setPressed,
        borderRadius: radius,
        child: content,
      );
    }

    Widget card = Material(
      color: selected && widget.variant == UiCardVariant.ghost ? colors.accentSoft : fill,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: borderColor, width: selected ? 1.5 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: content,
    );

    final shadows = <BoxShadow>[
      if (widget.variant == UiCardVariant.elevated) ...context.shadowMd,
      if (selected) ...UiShadows.ring(colors.accent),
    ];

    if (shadows.isNotEmpty || _interactive || selected) {
      card = DecoratedBox(
        decoration: BoxDecoration(borderRadius: radius, boxShadow: shadows),
        child: card,
      );
    }

    if (_interactive) {
      card = AnimatedScale(
        scale: _pressed ? 0.985 : 1,
        duration: context.motion(UiMotion.fast),
        curve: UiMotion.standard,
        child: card,
      );
    }
    return Semantics(
      container: true,
      button: _interactive,
      selected: selected,
      label: widget.semanticLabel,
      child: card,
    );
  }
}
