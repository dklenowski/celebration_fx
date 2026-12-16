import 'package:material_ui/material_ui.dart';

/// Available particle shapes for the celebration engine.
enum ParticleShape {
  rectangle,
  circle,
  star,
  heart,
  coin,
}

/// Represents an active particle simulated in 2D physics with 3D paper flutter.
class Particle {
  Offset position;
  Offset velocity;
  final Color color;
  final double size;
  final ParticleShape shape;
  final double maxLifetime;

  double lifetime = 0.0;
  double rotation = 0.0;
  final double rotationSpeed;
  double flip = 0.0;
  final double flipSpeed;

  Particle({
    required this.position,
    required this.velocity,
    required this.color,
    required this.size,
    required this.shape,
    required this.maxLifetime,
    required this.rotationSpeed,
    required this.flipSpeed,
  });

  /// Whether the particle has finished its lifetime.
  bool get isDead => lifetime >= maxLifetime;

  /// Normalized progress from 0.0 (birth) to 1.0 (death).
  double get progress => (lifetime / maxLifetime).clamp(0.0, 1.0);

  /// Opacity decays smoothly towards the end of lifetime.
  double get opacity {
    final p = progress;
    if (p < 0.7) return 1.0;
    return (1.0 - ((p - 0.7) / 0.3)).clamp(0.0, 1.0);
  }

  /// Updates position, physics, and rotation based on elapsed seconds.
  void update(double dt, double gravity, double drag, double wind) {
    lifetime += dt;

    // Apply wind and gravity
    velocity = Offset(
      (velocity.dx + (wind * dt)) * drag,
      (velocity.dy + (gravity * dt)) * drag,
    );

    position += velocity * dt;
    rotation += rotationSpeed * dt;
    flip += flipSpeed * dt;
  }
}
