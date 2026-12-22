import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Shares transient interaction state across single-action controls.
///
/// The caller owns selection, values, and any supplied focus node.
class ControlSurface extends StatefulWidget {
  const ControlSurface({
    super.key,
    required this.label,
    required this.onPressed,
    required this.builder,
    this.focusNode,
    this.selected,
    this.toggled,
    this.liveRegion = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;
  final bool? selected;
  final bool? toggled;
  final bool liveRegion;
  final Widget Function(
    BuildContext context, {
    required bool focused,
    required bool hovered,
    required bool pressed,
  })
  builder;

  @override
  State<ControlSurface> createState() => _ControlSurfaceState();
}

class _ControlSurfaceState extends State<ControlSurface> {
  bool _focused = false;
  bool _hovered = false;
  bool _pressed = false;

  @override
  void didUpdateWidget(ControlSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.onPressed == null) {
      _pressed = false;
    }
  }

  void _press(bool value) {
    if (value != _pressed) setState(() => _pressed = value);
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key != LogicalKeyboardKey.space &&
        key != LogicalKeyboardKey.enter &&
        key != LogicalKeyboardKey.numpadEnter) {
      return KeyEventResult.ignored;
    }
    // Consume repeats here so ancestor shortcuts cannot reactivate the action.
    if (event is KeyDownEvent) widget.onPressed?.call();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    return Semantics(
      container: true,
      excludeSemantics: true,
      button: widget.toggled == null,
      selected: widget.selected,
      toggled: widget.toggled,
      enabled: enabled,
      focusable: enabled,
      focused: enabled && _focused,
      liveRegion: widget.liveRegion,
      label: widget.label,
      onTap: widget.onPressed,
      child: Focus(
        canRequestFocus: enabled,
        focusNode: widget.focusNode,
        includeSemantics: false,
        onKeyEvent: enabled ? _onKeyEvent : null,
        onFocusChange: (value) => setState(() => _focused = value),
        child: MouseRegion(
          cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: widget.onPressed,
            onTapDown: enabled ? (_) => _press(true) : null,
            onTapUp: enabled ? (_) => _press(false) : null,
            onTapCancel: enabled ? () => _press(false) : null,
            child: widget.builder(
              context,
              focused: enabled && _focused,
              hovered: enabled && _hovered,
              pressed: enabled && _pressed,
            ),
          ),
        ),
      ),
    );
  }
}
