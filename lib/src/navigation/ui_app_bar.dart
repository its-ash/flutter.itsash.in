import 'package:flutter/material.dart';

import 'package:theme/src/foundation/foundation.dart';

const double _toolbarHeight = 64;

/// Back (or close, for full-screen dialogs) button. Null when there is
/// nothing to go back to and [back] is not forced.
Widget? _backButton(BuildContext context, {bool? back, VoidCallback? onBack}) {
  final route = ModalRoute.of(context);
  final show = back ?? (route?.impliesAppBarDismissal ?? false);
  if (!show) return null;
  final close = route is PageRoute && route.fullscreenDialog;
  final l = MaterialLocalizations.of(context);
  return IconButton(
    icon: Icon(close ? Icons.close_rounded : Icons.arrow_back_rounded, size: 24),
    tooltip: close ? l.closeButtonTooltip : l.backButtonTooltip,
    onPressed: onBack ?? () => Navigator.maybePop(context),
  );
}

List<Widget>? _withEndGap(List<Widget>? actions) =>
    actions == null || actions.isEmpty ? actions : [...actions, const SizedBox(width: UiSpace.sm)];

/// Google Material 3 top app bar (64 dp) with automatic Android back arrow,
/// tonal scroll-under elevation, optional subtitle, actions and [large] title.
class UiAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UiAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.leading,
    this.actions,
    this.back,
    this.onBack,
    this.bottom,
    this.centerTitle,
    this.large = false,
    this.border = false,
    this.backgroundColor,
  });

  final String? title;
  final Widget? titleWidget;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;
  final bool? back;
  final VoidCallback? onBack;
  final PreferredSizeWidget? bottom;
  final bool? centerTitle;
  final bool large;
  final bool border;
  final Color? backgroundColor;

  double get _largeHeight => subtitle == null ? 56 : 76;

  @override
  Size get preferredSize =>
      Size.fromHeight(_toolbarHeight + (large ? _largeHeight : 0) + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = context.text;
    final lead = leading ?? _backButton(context, back: back, onBack: onBack);
    final text = titleWidget ?? (title == null ? null : Text(title!, maxLines: 1, overflow: TextOverflow.ellipsis));

    Widget? toolbarTitle;
    PreferredSizeWidget? bottomWidget = bottom;
    if (large) {
      final bottomHeight = bottom?.preferredSize.height ?? 0;
      bottomWidget = PreferredSize(
        preferredSize: Size.fromHeight(_largeHeight + bottomHeight),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: _largeHeight,
              alignment: AlignmentDirectional.bottomStart,
              padding: const EdgeInsetsDirectional.fromSTEB(UiSpace.page, 0, UiSpace.page, UiSpace.sm),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (text != null)
                    DefaultTextStyle.merge(
                      style: t.displaySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      child: text,
                    ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.bodyMedium!.copyWith(color: c.textSubtle),
                    ),
                ],
              ),
            ),
            ?bottom,
          ],
        ),
      );
    } else if (subtitle != null) {
      final centered = centerTitle ?? false;
      toolbarTitle = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          if (text != null) DefaultTextStyle.merge(style: t.titleMedium, child: text),
          Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: t.bodySmall!.copyWith(color: c.textSubtle),
          ),
        ],
      );
    } else {
      toolbarTitle = text;
    }

    return AppBar(
      leading: lead,
      automaticallyImplyLeading: back != false,
      title: toolbarTitle,
      centerTitle: centerTitle,
      actions: _withEndGap(actions),
      toolbarHeight: _toolbarHeight,
      titleSpacing: lead == null ? UiSpace.page : UiSpace.xs,
      bottom: bottomWidget,
      backgroundColor: backgroundColor,
      shape: border ? Border(bottom: BorderSide(color: c.border)) : null,
    );
  }
}

/// Google Material 3 collapsing large-title sliver app bar.
class UiSliverAppBar extends StatelessWidget {
  const UiSliverAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.back,
    this.onBack,
    this.bottom,
    this.large = true,
    this.pinned = true,
    this.floating = false,
    this.backgroundColor,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool? back;
  final VoidCallback? onBack;
  final PreferredSizeWidget? bottom;
  final bool large;
  final bool pinned;
  final bool floating;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final lead = leading ?? _backButton(context, back: back, onBack: onBack);
    final text = Text(title, maxLines: 1, overflow: TextOverflow.ellipsis);
    if (large) {
      return SliverAppBar.large(
        leading: lead,
        automaticallyImplyLeading: back != false,
        title: text,
        actions: _withEndGap(actions),
        bottom: bottom,
        pinned: pinned,
        floating: floating,
        toolbarHeight: _toolbarHeight,
        expandedHeight: 136 + (bottom?.preferredSize.height ?? 0),
        backgroundColor: backgroundColor,
      );
    }
    return SliverAppBar(
      leading: lead,
      automaticallyImplyLeading: back != false,
      title: text,
      actions: _withEndGap(actions),
      bottom: bottom,
      pinned: pinned,
      floating: floating,
      toolbarHeight: _toolbarHeight,
      backgroundColor: backgroundColor,
    );
  }
}
