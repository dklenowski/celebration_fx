import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'celebration_config.dart';
import 'particle.dart';

/// Controller for triggering and managing celebration particle simulations.
class CelebrationController extends ChangeNotifier {
  final List<Particle> _particles = [];
  final math.Random _random = math.Random();

  bool _isContinuous = false;
  CelebrationConfig? _continuousConfig;
  Offset? _continuousOrigin;

  /// Active particles currently being rendered and simulated.
  List<Particle> get particles => List.unmodifiable(_particles);

  /// Whether continuous emission is currently active.
  bool get isPlaying => _isContinuous || _particles.isNotEmpty;

  /// Programmatically triggers an explosive burst of particles.
  void burst({
    Offset origin = const Offset(0.5, 0.5),
    CelebrationConfig config = const CelebrationConfig(),
  }) {
    _spawnParticles(origin, config);
    notifyListeners();
  }

  /// Starts continuous particle emission.
  void play({
    Offset origin = const Offset(0.5, 0.5),
    CelebrationConfig config = const CelebrationConfig(),
  }) {
    _isContinuous = true;
    _continuousConfig = config;
    _continuousOrigin = origin;
    _spawnParticles(origin, config);
    notifyListeners();
  }

  /// Stops continuous particle emission. Existing particles continue their lifetime.
  void stop() {
    _isContinuous = false;
    _continuousConfig = null;
    _continuousOrigin = null;
    notifyListeners();
  }

  /// Immediately removes all particles from the screen.
  void clear() {
    _isContinuous = false;
    _particles.clear();
    notifyListeners();
  }

  /// Advances physics simulation by [dt] seconds.
  void update(double dt, Size size) {
    if (_particles.isEmpty && !_isContinuous) return;

    if (_isContinuous && _continuousConfig != null && _continuousOrigin != null) {
      // Spawn smaller batch each frame for steady stream
      if (_random.nextDouble() < 0.35) {
        _spawnParticles(
          _continuousOrigin!,
          _continuousConfig!,
          countOverride: (_continuousConfig!.particleCount / 8).ceil(),
        );
      }
    }

    final double gravity = _continuousConfig?.gravity ?? 650.0;
    final double drag = _continuousConfig?.drag ?? 0.98;
    final double wind = _continuousConfig?.wind ?? 0.0;

    for (int i = _particles.length - 1; i >= 0; i--) {
      final p = _particles[i];
      p.update(dt, gravity, drag, wind);
      if (p.isDead) {
        _particles.removeAt(i);
      }
    }

    notifyListeners();
  }

  void _spawnParticles(
    Offset origin,
    CelebrationConfig config, {
    int? countOverride,
  }) {
    final int count = countOverride ?? config.particleCount;
    final List<Color> palette = config.colors;

    for (int i = 0; i < count; i++) {
      // Angle calculation in degrees
      final double halfSpread = config.spread / 2;
      final double angleDeg =
          config.direction + (_random.nextDouble() * config.spread) - halfSpread;
      final double angleRad = angleDeg * (math.pi / 180.0);

      // Random speed between minVelocity and maxVelocity
      final double speed = config.minVelocity +
          (_random.nextDouble() * (config.maxVelocity - config.minVelocity));

      final Offset velocity = Offset(
        speed * math.cos(angleRad),
        speed * math.sin(angleRad),
      );

      final Color color = palette[_random.nextInt(palette.length)];
      final double size = config.minSize +
          (_random.nextDouble() * (config.maxSize - config.minSize));

      ParticleShape shape;
      switch (config.type) {
        case CelebrationType.confetti:
          shape = _random.nextBool()
              ? ParticleShape.rectangle
              : ParticleShape.circle;
          break;
        case CelebrationType.fireworks:
          shape = ParticleShape.circle;
          break;
        case CelebrationType.coins:
          shape = ParticleShape.coin;
          break;
        case CelebrationType.hearts:
          shape = ParticleShape.heart;
          break;
        case CelebrationType.stars:
          shape = ParticleShape.star;
          break;
      }

      final double maxLifetime = config.lifetime * (0.7 + (_random.nextDouble() * 0.6));
      final double rotationSpeed = (_random.nextDouble() - 0.5) * 12.0;
      final double flipSpeed = (_random.nextDouble() - 0.5) * 16.0;

      _particles.add(
        Particle(
          position: origin,
          velocity: velocity,
          color: color,
          size: size,
          shape: shape,
          maxLifetime: maxLifetime,
          rotationSpeed: rotationSpeed,
          flipSpeed: flipSpeed,
        ),
      );
    }
  }
}
