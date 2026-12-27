import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/core/theme/app_colors.dart';
import 'package:yuyay/features/tomas/domain/toma.dart';
import 'package:yuyay/features/tomas/presentation/history_screen.dart';

class _FakeRepository implements HistoryRepository {
  _FakeRepository(this.tomas);

  final List<Toma> tomas;

  @override
  Future<List<Toma>> tomasBetween(DateTime from, DateTime to) async => tomas
      .where((t) => !t.scheduledAt.isBefore(from) && t.scheduledAt.isBefore(to))
      .toList();
}

void main() {
  final now = DateTime(2026, 12, 27, 22);

  Future<void> pumpHistory(
    WidgetTester tester,
    List<Toma> tomas, {
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(360, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Scaffold(
          body: HistoryScreen(repository: _FakeRepository(tomas), now: now),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final week = [
    Toma(
      medicine: 'Medicamento A',
      scheduledAt: DateTime(2026, 12, 21, 8),
      status: TomaStatus.confirmed,
    ),
    Toma(
      medicine: 'Medicamento B',
      scheduledAt: DateTime(2026, 12, 24, 20),
      status: TomaStatus.omitted,
    ),
  ];

  testWidgets('P08: omisión con barra ámbar, icono y porcentaje', (
    tester,
  ) async {
    await pumpHistory(tester, week);

    expect(find.text('50%'), findsOneWidget);
    final bar = tester.widget<Container>(find.byKey(const Key('bar-4')));
    expect(bar.color, AppColors.amber);
    expect(find.byIcon(Icons.warning_amber_rounded), findsWidgets);
    expect(find.textContaining('Omitida'), findsWidgets);
  });

  testWidgets('semana sin tomas muestra estado vacío y 0 %', (tester) async {
    await pumpHistory(tester, []);

    expect(find.text('0%'), findsOneWidget);
    expect(
      find.text('No hay tomas registradas en esta semana.'),
      findsOneWidget,
    );
  });

  testWidgets('no se desborda con texto a 1.5', (tester) async {
    await pumpHistory(tester, week, textScale: 1.5);

    expect(tester.takeException(), isNull);
  });
}
