import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:theme/src/display/display_shared.dart';
import 'package:theme/src/display/ui_key_value.dart';
import 'package:theme/src/foundation/foundation.dart';

const double _outerGroupRadius = 20;
const double _innerGroupRadius = 4;
const double _segmentedGap = 2;

BorderRadius _segmentRadius({required bool first, required bool last}) => BorderRadius.vertical(
  top: Radius.circular(first ? _outerGroupRadius : _innerGroupRadius),
  bottom: Radius.circular(last ? _outerGroupRadius : _innerGroupRadius),
);

/// An icon in a tinted rounded/circular container, used as a list or card leading.
class UiIconBox extends StatelessWidget {
  const UiIconBox(
    this.icon, {
    super.key,
    this.status = UiStatus.accent,
    this.color,
    this.size = 36,
    this.solid = false,
  });

  final IconData icon;
  final UiStatus status;
  final Color? color;
  final double size;
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color bg;
    final Color fg;
    final custom = color;
    if (custom != null) {
      bg = solid ? custom : displaySoft(colors, custom);
      fg = solid ? colors.surface : displayOnSoft(colors, custom);
    } else {
      final tone = colors.tone(status);
      bg = solid ? tone.color : tone.soft;
      fg = solid ? tone.onColor : (status == UiStatus.neutral ? colors.textMuted : tone.onSoft);
    }
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: UiRadius.all(size >= 36 ? UiRadius.md : UiRadius.sm),
      ),
      child: Icon(icon, size: size * 0.54, color: fg),
    );
  }
}

/// Google Material 3 list row with title, optional subtitle, leading and trailing.
class UiListTile extends StatelessWidget {
  const UiListTile(
    this.title, {
    super.key,
    this.subtitle,
    this.leading,
    this.icon,
    this.iconStatus = UiStatus.accent,
    this.iconColor,
    this.trailing,
    this.value,
    this.onTap,
    this.onLongPress,
    this.chevron = false,
    this.dense = false,
    this.destructive = false,
    this.selected = false,
    this.enabled = true,
    this.maxSubtitleLines = 2,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final IconData? icon;
  final UiStatus iconStatus;
  final Color? iconColor;
  final Widget? trailing;
  final String? value;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool chevron;
  final bool dense;
  final bool destructive;
  final bool selected;
  final bool enabled;
  final int maxSubtitleLines;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final divider = DisplayDividerScope.of(context);

    final titleColor = !enabled
        ? colors.textDisabled
        : selected
        ? colors.onAccentSoft
        : destructive
        ? colors.danger
        : colors.text;
    final mutedColor = !enabled
        ? colors.textDisabled
        : selected
        ? colors.onAccentSoft.withValues(alpha: 0.8)
        : colors.textSubtle;
    final iconSize = dense ? 28.0 : 36.0;

    Widget? lead = leading;
    if (lead == null && icon != null) {
      lead = UiIconBox(
        icon!,
        size: iconSize,
        status: destructive ? UiStatus.danger : iconStatus,
        color: destructive ? null : iconColor,
      );
    }

    final titleStyle = (dense ? text.bodyMedium : text.bodyLarge)?.copyWith(color: titleColor);

    final primary = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: titleStyle,
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: UiSpace.xxs),
            child: Text(
              subtitle!,
              maxLines: maxSubtitleLines,
              overflow: TextOverflow.ellipsis,
              style: text.bodySmall?.copyWith(color: mutedColor),
            ),
          ),
      ],
    );

    final valueText = value == null
        ? null
        : Text(
            value!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: text.bodyMedium?.copyWith(color: mutedColor),
          );

    Widget? end;
    if (valueText != null && trailing != null) {
      end = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: valueText),
          const SizedBox(width: UiSpace.sm),
          trailing!,
        ],
      );
    } else {
      end = trailing ?? valueText;
    }

    final vPad = dense ? 8.0 : 12.0;
    final body = Padding(
      padding: EdgeInsets.only(right: UiSpace.page, top: vPad, bottom: vPad),
      child: Row(
        children: [
          Expanded(
            child: end == null
                ? primary
                : _TileSplitRow(
                    gap: UiSpace.sm,
                    minPrimaryWidth: 72,
                    textDirection: Directionality.of(context),
                    children: [primary, end],
                  ),
          ),
          if (chevron)
            Padding(
              padding: const EdgeInsets.only(left: UiSpace.sm),
              child: Icon(Icons.chevron_right_rounded, size: 20, color: mutedColor),
            ),
        ],
      ),
    );

    Widget row = ConstrainedBox(
      constraints: BoxConstraints(minHeight: dense ? 44 : 56),
      child: Row(
        children: [
          const SizedBox(width: UiSpace.page),
          if (lead != null)
            Padding(
              padding: const EdgeInsets.only(right: UiSpace.md),
              child: Opacity(opacity: enabled ? 1 : 0.5, child: lead),
            ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [body, if (divider) const Divider(height: 1)],
            ),
          ),
        ],
      ),
    );

    final interactive = enabled && (onTap != null || onLongPress != null);
    row = Material(
      type: selected ? MaterialType.canvas : MaterialType.transparency,
      color: selected ? colors.accentSoft : null,
      child: InkWell(onTap: interactive ? onTap : null, onLongPress: interactive ? onLongPress : null, child: row),
    );

    return Semantics(button: interactive, enabled: enabled, selected: selected, child: row);
  }
}

/// Google Pixel / Material 3 Expressive grouped list: when [inset] is true
/// and [dividers] is true, renders segmented tonal surface cards (20 dp outer
/// corners, 4 dp inner corners separated by a 2 dp gap, zero hairline clutter).
class UiListGroup extends StatelessWidget {
  const UiListGroup({
    super.key,
    required this.children,
    this.header,
    this.footer,
    this.inset = true,
    this.dividers = true,
  });

  final List<Widget> children;
  final String? header;
  final String? footer;
  final bool inset;
  final bool dividers;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;

    final Widget content;
    if (inset && dividers && children.length > 1) {
      final last = children.length - 1;
      content = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: _segmentedGap),
            Material(
              color: colors.surface,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: _segmentRadius(first: i == 0, last: i == last)),
              child: _padGroupChild(children[i]),
            ),
          ],
        ],
      );
    } else {
      final rows = [
        for (var i = 0; i < children.length; i++)
          ..._groupRow(children[i], divide: !inset && dividers && i < children.length - 1),
      ];
      content = Material(
        color: inset ? colors.surface : Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: inset
            ? RoundedRectangleBorder(borderRadius: UiRadius.all(_outerGroupRadius))
            : Border.symmetric(horizontal: BorderSide(color: colors.border)),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: rows),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header != null) _GroupHeader(header!),
        content,
        if (footer != null) _GroupFooter(footer!, style: text.bodySmall?.copyWith(color: colors.textSubtle)),
      ],
    );
  }
}

/// Lazy [UiListGroup] sliver with the same Google Material 3 Expressive
/// segmented surface geometry.
class UiSliverListGroup extends StatelessWidget {
  const UiSliverListGroup({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.header,
    this.footer,
    this.inset = true,
    this.dividers = true,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final String? header;
  final String? footer;
  final bool inset;
  final bool dividers;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final last = itemCount - 1;
    final side = BorderSide(color: colors.border);

    Widget row(BuildContext context, int i) {
      final first = i == 0;
      final end = i == last;
      if (inset) {
        final radius = dividers
            ? _segmentRadius(first: first, last: end)
            : BorderRadius.vertical(
                top: first ? const Radius.circular(_outerGroupRadius) : Radius.zero,
                bottom: end ? const Radius.circular(_outerGroupRadius) : Radius.zero,
              );
        Widget card = Material(
          color: colors.surface,
          clipBehavior: dividers || first || end ? Clip.antiAlias : Clip.none,
          shape: RoundedRectangleBorder(borderRadius: radius),
          child: _padGroupChild(itemBuilder(context, i)),
        );
        if (dividers && !end) {
          card = Padding(
            padding: const EdgeInsets.only(bottom: _segmentedGap),
            child: card,
          );
        }
        return card;
      }
      return Material(
        color: Colors.transparent,
        shape: Border(top: first ? side : BorderSide.none, bottom: end ? side : BorderSide.none),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _groupRow(itemBuilder(context, i), divide: dividers && !end),
        ),
      );
    }

    return SliverMainAxisGroup(
      slivers: [
        if (header != null) SliverToBoxAdapter(child: _GroupHeader(header!)),
        SliverList.builder(itemCount: itemCount, itemBuilder: row),
        if (footer != null)
          SliverToBoxAdapter(
            child: _GroupFooter(footer!, style: context.text.bodySmall?.copyWith(color: colors.textSubtle)),
          ),
      ],
    );
  }
}

Widget _padGroupChild(Widget child) {
  final padded = child is UiKeyValue || child is UiKeyValueList
      ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: UiSpace.page),
          child: child,
        )
      : child;
  return DisplayDividerScope(divider: false, child: padded);
}

List<Widget> _groupRow(Widget child, {required bool divide}) {
  if (child is UiListTile) return [DisplayDividerScope(divider: divide, child: child)];
  return [
    _padGroupChild(child),
    if (divide) const Divider(height: 1, indent: UiSpace.page),
  ];
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(UiSpace.page, 0, UiSpace.page, UiSpace.sm),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.text.titleSmall?.copyWith(color: context.colors.accent),
      ),
    );
  }
}

class _GroupFooter extends StatelessWidget {
  const _GroupFooter(this.text, {this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(UiSpace.page, UiSpace.sm, UiSpace.page, 0),
      child: Text(text, style: style),
    );
  }
}

class _TileSplitRow extends MultiChildRenderObjectWidget {
  const _TileSplitRow({
    required this.gap,
    required this.minPrimaryWidth,
    required this.textDirection,
    required super.children,
  });

  final double gap;
  final double minPrimaryWidth;
  final TextDirection textDirection;

  @override
  _RenderTileSplitRow createRenderObject(BuildContext context) =>
      _RenderTileSplitRow(gap: gap, minPrimaryWidth: minPrimaryWidth, textDirection: textDirection);

  @override
  void updateRenderObject(BuildContext context, _RenderTileSplitRow renderObject) {
    renderObject
      ..gap = gap
      ..minPrimaryWidth = minPrimaryWidth
      ..textDirection = textDirection;
  }
}

class _TileSplitParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderTileSplitRow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _TileSplitParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _TileSplitParentData> {
  _RenderTileSplitRow({required double gap, required double minPrimaryWidth, required TextDirection textDirection})
    : _gap = gap,
      _minPrimaryWidth = minPrimaryWidth,
      _textDirection = textDirection;

  double _gap;
  double get gap => _gap;
  set gap(double v) {
    if (_gap == v) return;
    _gap = v;
    markNeedsLayout();
  }

  double _minPrimaryWidth;
  double get minPrimaryWidth => _minPrimaryWidth;
  set minPrimaryWidth(double v) {
    if (_minPrimaryWidth == v) return;
    _minPrimaryWidth = v;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  TextDirection get textDirection => _textDirection;
  set textDirection(TextDirection v) {
    if (_textDirection == v) return;
    _textDirection = v;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _TileSplitParentData) child.parentData = _TileSplitParentData();
  }

  @override
  double computeMinIntrinsicWidth(double height) {
    final p = firstChild;
    final s = p == null ? null : childAfter(p);
    if (p == null) return 0;
    return p.getMinIntrinsicWidth(height) + (s == null ? 0 : gap + s.getMinIntrinsicWidth(height));
  }

  @override
  double computeMaxIntrinsicWidth(double height) {
    final p = firstChild;
    final s = p == null ? null : childAfter(p);
    if (p == null) return 0;
    return p.getMaxIntrinsicWidth(height) + (s == null ? 0 : gap + s.getMaxIntrinsicWidth(height));
  }

  @override
  double computeMinIntrinsicHeight(double width) {
    final p = firstChild;
    final s = p == null ? null : childAfter(p);
    if (p == null) return 0;
    if (s == null) return p.getMinIntrinsicHeight(width);
    if (!width.isFinite) return math.max(p.getMinIntrinsicHeight(width), s.getMinIntrinsicHeight(width));
    final minP = math.min(minPrimaryWidth, width * 0.3);
    final maxS = math.max(0.0, width - minP - gap);
    final sW = math.min(maxS, s.getMaxIntrinsicWidth(double.infinity));
    final pW = math.max(0.0, width - sW - gap);
    return math.max(p.getMinIntrinsicHeight(pW), s.getMinIntrinsicHeight(sW));
  }

  @override
  double computeMaxIntrinsicHeight(double width) => computeMinIntrinsicHeight(width);

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final p = firstChild;
    final s = p == null ? null : childAfter(p);
    if (p == null) return constraints.smallest;
    if (s == null) return constraints.constrain(p.getDryLayout(constraints));
    if (constraints.maxWidth.isFinite) {
      final maxW = constraints.maxWidth;
      final minP = math.min(minPrimaryWidth, maxW * 0.3);
      final sSize = s.getDryLayout(
        BoxConstraints(maxWidth: math.max(0.0, maxW - minP - gap), maxHeight: constraints.maxHeight),
      );
      final pW = math.max(0.0, maxW - sSize.width - gap);
      final pSize = p.getDryLayout(BoxConstraints(minWidth: pW, maxWidth: pW, maxHeight: constraints.maxHeight));
      return constraints.constrain(Size(maxW, math.max(pSize.height, sSize.height)));
    }
    final sSize = s.getDryLayout(BoxConstraints(maxHeight: constraints.maxHeight));
    final pSize = p.getDryLayout(BoxConstraints(maxHeight: constraints.maxHeight));
    return constraints.constrain(Size(pSize.width + gap + sSize.width, math.max(pSize.height, sSize.height)));
  }

  @override
  void performLayout() {
    final p = firstChild;
    final s = p == null ? null : childAfter(p);
    if (p == null) {
      size = constraints.smallest;
      return;
    }
    if (s == null) {
      p.layout(constraints, parentUsesSize: true);
      (p.parentData! as _TileSplitParentData).offset = Offset.zero;
      size = constraints.constrain(p.size);
      return;
    }
    final double width;
    if (constraints.maxWidth.isFinite) {
      final maxW = constraints.maxWidth;
      final minP = math.min(minPrimaryWidth, maxW * 0.3);
      s.layout(
        BoxConstraints(maxWidth: math.max(0.0, maxW - minP - gap), maxHeight: constraints.maxHeight),
        parentUsesSize: true,
      );
      final pW = math.max(0.0, maxW - s.size.width - gap);
      p.layout(BoxConstraints(minWidth: pW, maxWidth: pW, maxHeight: constraints.maxHeight), parentUsesSize: true);
      width = maxW;
    } else {
      s.layout(BoxConstraints(maxHeight: constraints.maxHeight), parentUsesSize: true);
      p.layout(BoxConstraints(maxHeight: constraints.maxHeight), parentUsesSize: true);
      width = p.size.width + gap + s.size.width;
    }
    size = constraints.constrain(Size(width, math.max(p.size.height, s.size.height)));
    final pY = (size.height - p.size.height) / 2;
    final sY = (size.height - s.size.height) / 2;
    final pData = p.parentData! as _TileSplitParentData;
    final sData = s.parentData! as _TileSplitParentData;
    if (textDirection == TextDirection.ltr) {
      pData.offset = Offset(0, pY);
      sData.offset = Offset(size.width - s.size.width, sY);
    } else {
      sData.offset = Offset(0, sY);
      pData.offset = Offset(size.width - p.size.width, pY);
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);
}
