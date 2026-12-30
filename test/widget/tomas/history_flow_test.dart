import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/tomas/domain/calculate_adherence.dart';
import 'package:yuyay/features/tomas/domain/toma.dart';
import 'package:yuyay/features/tomas/presentation/history_screen.dart';
import 'package:yuyay/main.dart';

void main() {
  test('una toma cuenta recién cuando vence su plazo de 60 minutos', () {
    final tomas = [
      Toma(
        medicine: 'Medicamento A',
        scheduledAt: DateTime(2026, 12, 21, 8),
        status: TomaStatus.confirmed,
      ),
      Toma(
        medicine: 'Medicamento B',
        scheduledAt: DateTime(2026, 12, 21, 10),
        status: TomaStatus.pending,
      ),
    ];

    expect(calculateAdherence(tomas, now: DateTime(2026, 12, 21, 10, 59)), 100);
    expect(calculateAdherence(tomas, now: DateTime(2026, 12, 21, 11)), 50);
  });

  testWidgets('del acceso al historial y a la semana anterior', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const YuyayApp());

    await tester.enterText(
      find.byKey(const Key('email-field')),
      'demo@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('password-field')),
      'clave-demo-123',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('login-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Historial'));
    await tester.pumpAndSettle();

    final adherence = find.descendant(
      of: find.byType(HistoryScreen),
      matching: find.text('Adherencia'),
    );
    expect(adherence, findsOneWidget);
    expect(find.byKey(const Key('bar-1')), findsOneWidget);

    await tester.tap(find.byTooltip('Semana anterior'));
    await tester.pumpAndSettle();

    expect(adherence, findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
