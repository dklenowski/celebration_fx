
import 'package:material_ui/material_ui.dart';

import 'celebration_config.dart';
import 'celebration_controller.dart';
import 'celebration_fx.dart';

/// A button that bursts celebration particles from its center when tapped.
class CelebrationButton extends StatefulWidget {
  /// The label or icon widget inside the button.
  final Widget child;

  /// Callback executed on tap.
  final VoidCallback? onPressed;

  /// Particle configuration for the burst.
  final CelebrationConfig config;

  /// Optional button styling.
  final ButtonStyle? style;

  const CelebrationButton({
    super.key,
    required this.child,
    this.onPressed,
    this.config = const CelebrationConfig(),
    this.style,
  });

  @override
  State<CelebrationButton> createState() => _CelebrationButtonState();
}

class _CelebrationButtonState extends State<CelebrationButton> {
  final CelebrationController _controller = CelebrationController();
  final GlobalKey _buttonKey = GlobalKey();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    final renderBox = _buttonKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final size = renderBox.size;
      final center = Offset(size.width / 2, size.height / 2);
      _controller.burst(origin: center, config: widget.config);
    }
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    return CelebrationFx(
      controller: _controller,
      child: ElevatedButton(
        key: _buttonKey,
        style: widget.style,
        onPressed: _handleTap,
        child: widget.child,
      ),
    );
  }
}
