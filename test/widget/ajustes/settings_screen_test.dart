import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/ajustes/domain/accessibility_settings.dart';
import 'package:yuyay/features/ajustes/presentation/app_text_scale.dart';
import 'package:yuyay/features/ajustes/presentation/settings_controller.dart';
import 'package:yuyay/features/ajustes/presentation/settings_screen.dart';

void main() {
  setUp(settingsController.reset);

  Future<void> pumpSettings(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => AppTextScale(child: child!),
        home: Scaffold(body: SettingsScreen(onLogout: () {})),
      ),
    );
  }

  testWidgets('P11: escala 1.5 sin desbordes y controles de 48 dp', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpSettings(tester);
    settingsController.setTextScale(1.5);
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(SettingsScreen));
    expect(MediaQuery.textScalerOf(context).scale(10), 15);
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.byKey(const Key('text-scale-slider'))).height,
      greaterThanOrEqualTo(48),
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    semantics.dispose();
  });

  testWidgets('cambia y guarda el idioma', (tester) async {
    await pumpSettings(tester);

    await tester.tap(find.text('Quechua'));
    await tester.pumpAndSettle();

    expect(settingsController.settings.language, AppLanguage.quechua);
    expect(
      find.text('La traducción al quechua está en preparación.'),
      findsOneWidget,
    );
  });
}
