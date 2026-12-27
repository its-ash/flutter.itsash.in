import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:theme/src/foundation/foundation.dart';
import 'package:theme/src/navigation/ui_nav_item.dart';

/// Google Material 3 bottom navigation bar for phones.
///
/// Sits on tonal `surface` (`#F0F4F9` light, `#1E1F20` dark) without a top
/// divider rule, using a `64 × 32` `accentSoft` active pill indicator.
class UiBottomNav extends StatelessWidget {
  const UiBottomNav({
    super.key,
    required this.items,
    required this.index,
    required this.onChanged,
    this.floating = false,
    this.showLabels = true,
  });

  final List<UiNavItem> items;
  final int index;
  final ValueChanged<int>? onChanged;
  final bool floating;
  final bool showLabels;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final onChanged = this.onChanged;
    final row = SizedBox(
      height: showLabels ? 68 : 56,
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: _BottomNavItem(
                item: items[i],
                selected: i == index,
                showLabels: showLabels,
                onTap: onChanged == null ? null : () => onChanged(i),
              ),
            ),
        ],
      ),
    );

    final Widget bar;
    if (floating) {
      bar = Padding(
        padding: EdgeInsets.fromLTRB(UiSpace.lg, 0, UiSpace.lg, math.max(safeBottom, UiSpace.lg)),
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: c.surfaceRaised,
                borderRadius: UiRadius.all(UiRadius.xl),
                border: Border.all(color: c.border),
                boxShadow: context.shadowMd,
              ),
              child: Material(
                type: MaterialType.transparency,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: UiSpace.sm),
                  child: row,
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      bar = ColoredBox(
        color: c.surface,
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: EdgeInsets.only(bottom: safeBottom),
            child: row,
          ),
        ),
      );
    }
    return MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: bar);
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({required this.item, required this.selected, required this.showLabels, required this.onTap});

  final UiNavItem item;
  final bool selected;
  final bool showLabels;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final enabled = onTap != null;
    final iconColor = !enabled
        ? c.textDisabled
        : selected
        ? c.onAccentSoft
        : c.textMuted;
    final labelColor = !enabled
        ? c.textDisabled
        : selected
        ? c.text
        : c.textMuted;
    final pillColor = selected && enabled ? c.accentSoft : Colors.transparent;
    final d = context.motion(UiMotion.normal);

    Widget content = LayoutBuilder(
      builder: (context, box) {
        final maxPill = math.max(32.0, box.maxWidth - UiSpace.sm);
        final pillWidth = selected ? math.min(64.0, maxPill) : math.min(32.0, maxPill);
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: d,
              curve: UiMotion.emphasized,
              width: pillWidth,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: pillColor, borderRadius: UiRadius.all(UiRadius.full)),
              child: item.buildIcon(context, selected: selected, color: iconColor, size: 24),
            ),
            if (showLabels) ...[
              const SizedBox(height: UiSpace.xs),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: UiSpace.xs),
                child: AnimatedDefaultTextStyle(
                  duration: d,
                  style: context.text.labelMedium!.copyWith(
                    color: labelColor,
                    letterSpacing: 0.1,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  child: Text(item.label, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
                ),
              ),
            ],
          ],
        );
      },
    );

    content = InkWell(
      onTap: onTap,
      borderRadius: UiRadius.all(UiRadius.lg),
      splashColor: c.accent.withValues(alpha: 0.08),
      highlightColor: Colors.transparent,
      child: content,
    );
    if (!showLabels) content = Tooltip(message: item.label, child: content);
    return Semantics(
      container: true,
      button: true,
      selected: selected,
      enabled: enabled,
      label: showLabels ? null : item.label,
      child: content,
    );
  }
}
