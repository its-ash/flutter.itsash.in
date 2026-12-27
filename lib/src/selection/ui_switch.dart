part of 'ui_selection.dart';

/// Google Material 3 switch (52 × 32): 2 px `borderStrong` track outline with
/// 16 dp thumb when off; solid `accent` track with 24 dp thumb and checkmark
/// when on.
class UiSwitch extends StatelessWidget {
  const UiSwitch(this.value, {super.key, this.onChanged, this.label, this.description});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    return MergeSemantics(
      child: Semantics(
        toggled: value,
        enabled: enabled,
        child: _Pressable(
          onTap: enabled ? () => onChanged!(!value) : null,
          builder: (context, state) => _LabeledRow(
            control: _SwitchTrack(value: value, state: state),
            controlHeight: _SwitchTrack.height,
            enabled: enabled,
            label: label,
            description: description,
          ),
        ),
      ),
    );
  }
}

class _SwitchTrack extends StatelessWidget {
  const _SwitchTrack({required this.value, required this.state});

  static const double width = 52;
  static const double height = 32;
  static const double _pad = 4;
  static const double _thumbOn = 24;
  static const double _thumbOff = 16;

  final bool value;
  final _Interaction state;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final off = state.hovered ? c.gray(3) : c.surface;
    final offBorder = state.hovered ? c.textMuted : c.borderStrong;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value ? 1 : 0),
      duration: context.motion(UiMotion.normal),
      curve: UiMotion.standard,
      builder: (context, t, _) {
        final thumbSize = _thumbOff + (_thumbOn - _thumbOff) * t;
        final thumbColor = Color.lerp(c.borderStrong, c.onAccent, t)!;
        return Container(
          width: width,
          height: height,
          padding: const EdgeInsets.all(_pad),
          decoration: BoxDecoration(
            color: Color.lerp(off, c.accent, t),
            borderRadius: UiRadius.all(UiRadius.full),
            border: Border.all(color: Color.lerp(offBorder, c.accent, t)!, width: 2),
            boxShadow: _focusRing(c, state.focused),
          ),
          child: Align(
            alignment: AlignmentDirectional(-1 + 2 * t, 0),
            child: AnimatedContainer(
              duration: context.motion(UiMotion.fast),
              curve: UiMotion.standard,
              width: state.pressed ? thumbSize + 4 : thumbSize,
              height: thumbSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: thumbColor,
                borderRadius: UiRadius.all(UiRadius.full),
              ),
              child: t > 0.65
                  ? Opacity(
                      opacity: ((t - 0.65) / 0.35).clamp(0.0, 1.0),
                      child: Icon(Icons.check_rounded, size: 15, color: c.accent),
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }
}
