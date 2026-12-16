import 'package:material_ui/material_ui.dart';

/// Predefined celebration effects.
enum CelebrationType {
  /// Fluttering rectangular & circular confetti ribbons.
  confetti,

  /// Explosive radial firework sparks.
  fireworks,

  /// Falling and bouncing gold coins for fintech & game rewards.
  coins,

  /// Floating upward heart particles for likes & appreciation.
  hearts,

  /// Radiant glowing stars with twinkling spin.
  stars,
}

/// Physics and visual configuration for a particle burst.
@immutable
class CelebrationConfig {
  /// The preset type of celebration effect.
  final CelebrationType type;

  /// Custom list of particle colors. If empty, uses curated default palettes.
  final List<Color> colors;

  /// Number of particles generated in a single burst. Defaults to 70.
  final int particleCount;

  /// Downward gravitational pull in pixels/s². Defaults to 650.0.
  final double gravity;

  /// Air resistance drag multiplier per second (0.0 to 1.0). Defaults to 0.98.
  final double drag;

  /// Horizontal wind velocity. Defaults to 0.0.
  final double wind;

  /// Minimum initial launch velocity.
  final double minVelocity;

  /// Maximum initial launch velocity.
  final double maxVelocity;

  /// Spread angle in degrees. (360° for radial burst, 90° for upward cannon).
  final double spread;

  /// Central launch direction angle in degrees (270° is straight up, 90° is down).
  final double direction;

  /// Minimum particle size in logical pixels.
  final double minSize;

  /// Maximum particle size in logical pixels.
  final double maxSize;

  /// Maximum lifetime of particles in seconds.
  final double lifetime;

  const CelebrationConfig({
    this.type = CelebrationType.confetti,
    this.colors = const [
      Color(0xFFEF4444),
      Color(0xFF3B82F6),
      Color(0xFF10B981),
      Color(0xFFF59E0B),
      Color(0xFF8B5CF6),
      Color(0xFFEC4899),
    ],
    this.particleCount = 70,
    this.gravity = 650.0,
    this.drag = 0.98,
    this.wind = 0.0,
    this.minVelocity = 250.0,
    this.maxVelocity = 650.0,
    this.spread = 90.0,
    this.direction = 270.0,
    this.minSize = 8.0,
    this.maxSize = 16.0,
    this.lifetime = 2.8,
  });

  /// Factory preset for upward confetti cannons (e.g. from bottom corners).
  factory CelebrationConfig.confetti({List<Color>? colors, double? direction}) {
    return CelebrationConfig(
      type: CelebrationType.confetti,
      colors: colors ??
          const [
            Color(0xFFEF4444),
            Color(0xFF3B82F6),
            Color(0xFF10B981),
            Color(0xFFF59E0B),
            Color(0xFF8B5CF6),
            Color(0xFFEC4899),
          ],
      particleCount: 80,
      gravity: 500.0,
      spread: 75.0,
      direction: direction ?? 270.0,
      minVelocity: 350.0,
      maxVelocity: 750.0,
      minSize: 8.0,
      maxSize: 15.0,
    );
  }

  /// Factory preset for radial 360° firework bursts.
  factory CelebrationConfig.fireworks({List<Color>? colors}) {
    return CelebrationConfig(
      type: CelebrationType.fireworks,
      colors: colors ??
          const [
            Color(0xFFFF0055),
            Color(0xFF00E5FF),
            Color(0xFFFFD600),
            Color(0xFF00FF66),
            Color(0xFFE040FB),
          ],
      particleCount: 100,
      gravity: 280.0,
      spread: 360.0,
      direction: 0.0,
      minVelocity: 150.0,
      maxVelocity: 550.0,
      minSize: 4.0,
      maxSize: 8.0,
      lifetime: 1.8,
    );
  }

  /// Factory preset for golden coins and cash rewards.
  factory CelebrationConfig.coins() {
    return const CelebrationConfig(
      type: CelebrationType.coins,
      colors: [
        Color(0xFFFFD700),
        Color(0xFFFFA500),
        Color(0xFFFFEC8B),
        Color(0xFFDAA520),
      ],
      particleCount: 50,
      gravity: 700.0,
      spread: 90.0,
      direction: 270.0,
      minVelocity: 300.0,
      maxVelocity: 600.0,
      minSize: 14.0,
      maxSize: 22.0,
      lifetime: 2.5,
    );
  }

  /// Factory preset for romantic or like reaction hearts floating upwards.
  factory CelebrationConfig.hearts() {
    return const CelebrationConfig(
      type: CelebrationType.hearts,
      colors: [
        Color(0xFFE11D48),
        Color(0xFFF43F5E),
        Color(0xFFFB7185),
        Color(0xFFFDA4AF),
      ],
      particleCount: 40,
      gravity: -180.0, // negative gravity floats upward!
      drag: 0.96,
      spread: 60.0,
      direction: 270.0,
      minVelocity: 80.0,
      maxVelocity: 250.0,
      minSize: 16.0,
      maxSize: 26.0,
      lifetime: 3.0,
    );
  }

  /// Factory preset for sparkling star bursts.
  factory CelebrationConfig.stars() {
    return const CelebrationConfig(
      type: CelebrationType.stars,
      colors: [
        Color(0xFFFBBF24),
        Color(0xFFF59E0B),
        Color(0xFFFEF08A),
        Color(0xFF67E8F9),
      ],
      particleCount: 65,
      gravity: 350.0,
      spread: 360.0,
      direction: 0.0,
      minVelocity: 180.0,
      maxVelocity: 480.0,
      minSize: 10.0,
      maxSize: 18.0,
      lifetime: 2.2,
    );
  }
}
