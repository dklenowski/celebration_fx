import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'particle.dart';

/// Canvas painter that renders particles with 3D paper rotation and specialized geometry.
class CelebrationPainter extends CustomPainter {
  final List<Particle> particles;

  CelebrationPainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      if (p.isDead) continue;

      final paint = Paint()
        ..color = p.color.withValues(alpha: p.opacity)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(p.position.dx, p.position.dy);
      canvas.rotate(p.rotation);

      // Simulate 3D paper tumbling flip
      final double flipScale = math.cos(p.flip);
      canvas.scale(flipScale.abs().clamp(0.1, 1.0), 1.0);

      switch (p.shape) {
        case ParticleShape.rectangle:
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size * 0.7,
              height: p.size * 1.5,
            ),
            paint,
          );
          break;

        case ParticleShape.circle:
          canvas.drawCircle(Offset.zero, p.size / 2, paint);
          break;

        case ParticleShape.star:
          _drawStar(canvas, p.size, paint);
          break;

        case ParticleShape.heart:
          _drawHeart(canvas, p.size, paint);
          break;

        case ParticleShape.coin:
          _drawCoin(canvas, p.size, paint);
          break;
      }

      canvas.restore();
    }
  }

  void _drawStar(Canvas canvas, double size, Paint paint) {
    final path = Path();
    final double r = size / 2;
    final double innerR = r * 0.45;

    for (int i = 0; i < 10; i++) {
      final double radius = i.isEven ? r : innerR;
      final double angle = (i * math.pi / 5) - (math.pi / 2);
      final double x = radius * math.cos(angle);
      final double y = radius * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, double size, Paint paint) {
    final path = Path();
    final double width = size;
    final double height = size;

    path.moveTo(0, height * 0.35);
    path.cubicTo(
      -width * 0.5,
      -height * 0.2,
      -width * 0.55,
      height * 0.55,
      0,
      height * 0.85,
    );
    path.cubicTo(
      width * 0.55,
      height * 0.55,
      width * 0.5,
      -height * 0.2,
      0,
      height * 0.35,
    );
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawCoin(Canvas canvas, double size, Paint paint) {
    final double r = size / 2;
    // Outer coin circle
    canvas.drawCircle(Offset.zero, r, paint);

    // Inner rim
    final rimPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.45 * paint.color.a)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.15;
    canvas.drawCircle(Offset.zero, r * 0.75, rimPaint);

    // Center star / shine
    final centerPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2 * paint.color.a)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset.zero, r * 0.3, centerPaint);
  }

  @override
  bool shouldRepaint(covariant CelebrationPainter oldDelegate) => true;
}
