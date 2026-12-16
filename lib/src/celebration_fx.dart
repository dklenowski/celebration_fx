import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';
import 'celebration_controller.dart';
import 'celebration_painter.dart';

/// A celebration particle layer that can overlay any child widget or cover the full screen.
class CelebrationFx extends StatefulWidget {
  /// The celebration controller driving particle emission and state.
  final CelebrationController controller;

  /// Optional child widget below the celebration particle layer.
  final Widget? child;

  const CelebrationFx({
    super.key,
    required this.controller,
    this.child,
  });

  @override
  State<CelebrationFx> createState() => _CelebrationFxState();
}

class _CelebrationFxState extends State<CelebrationFx>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  Duration _lastElapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
    widget.controller.addListener(_onControllerState);
    if (widget.controller.isPlaying) {
      _ticker.start();
    }
  }

  void _onControllerState() {
    if (widget.controller.isPlaying && !_ticker.isActive) {
      _lastElapsed = Duration.zero;
      _ticker.start();
    } else if (!widget.controller.isPlaying && _ticker.isActive) {
      _ticker.stop();
    }
    if (mounted) setState(() {});
  }

  void _onTick(Duration elapsed) {
    if (_lastElapsed == Duration.zero) {
      _lastElapsed = elapsed;
      return;
    }
    final double dt = (elapsed - _lastElapsed).inMicroseconds / 1000000.0;
    _lastElapsed = elapsed;

    final renderBox = context.findRenderObject() as RenderBox?;
    final size = renderBox?.size ?? Size.zero;

    widget.controller.update(dt.clamp(0.001, 0.05), size);
  }

  @override
  void dispose() {
    _ticker.dispose();
    widget.controller.removeListener(_onControllerState);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final celebrationLayer = Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(
          painter: CelebrationPainter(
            particles: widget.controller.particles,
          ),
        ),
      ),
    );

    if (widget.child == null) {
      return celebrationLayer;
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        widget.child!,
        celebrationLayer,
      ],
    );
  }
}
