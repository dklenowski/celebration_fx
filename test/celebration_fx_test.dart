import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:celebration_fx/celebration_fx.dart';

void main() {
  group('CelebrationFx Tests', () {
    test('CelebrationController burst spawns particles', () {
      final controller = CelebrationController();
      expect(controller.particles.isEmpty, true);

      controller.burst(
        origin: const Offset(100, 100),
        config: const CelebrationConfig(particleCount: 25),
      );

      expect(controller.particles.length, 25);
      expect(controller.isPlaying, true);

      controller.clear();
      expect(controller.particles.isEmpty, true);
    });

    test('CelebrationController physics updates move particles', () {
      final controller = CelebrationController();
      controller.burst(
        origin: const Offset(50, 50),
        config: const CelebrationConfig(
          particleCount: 10,
          gravity: 500,
          minVelocity: 100,
          maxVelocity: 100,
        ),
      );

      final initialY = controller.particles.first.position.dy;
      controller.update(0.1, const Size(400, 800));

      // With gravity and velocity, particle should have moved
      expect(controller.particles.first.position.dy != initialY, true);
    });

    testWidgets('CelebrationFx widget mounts and renders CustomPaint', (tester) async {
      final controller = CelebrationController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CelebrationFx(
              controller: controller,
              child: const Text('Target Child'),
            ),
          ),
        ),
      );

      expect(find.text('Target Child'), findsOneWidget);
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('CelebrationButton tap triggers particle burst', (tester) async {
      bool pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: CelebrationButton(
                onPressed: () => pressed = true,
                child: const Text('Reward Me'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Reward Me'));
      await tester.pump();

      expect(pressed, true);
    });
  });
}
