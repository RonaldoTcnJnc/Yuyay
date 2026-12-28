import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/core/routing/app_routes.dart';
import 'package:yuyay/core/theme/app_theme.dart';
import 'package:yuyay/shared/widgets/page_header.dart';

void main() {
  for (final entry in buildAppRoutes().entries) {
    testWidgets('la ruta ${entry.key} carga sin errores', (tester) async {
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildYuyayTheme(),
          home: Material(child: Builder(builder: entry.value)),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('PageHeader muestra sus textos y la acción', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PageHeader(
            eyebrow: 'SECCIÓN',
            title: 'Título',
            action: Icon(Icons.add),
          ),
        ),
      ),
    );

    expect(find.text('SECCIÓN'), findsOneWidget);
    expect(find.text('Título'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
