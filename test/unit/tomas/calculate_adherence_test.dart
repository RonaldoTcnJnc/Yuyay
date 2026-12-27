import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/tomas/domain/calculate_adherence.dart';
import 'package:yuyay/features/tomas/domain/toma.dart';

void main() {
  final now = DateTime(2026, 12, 27, 22);

  Toma toma(TomaStatus status, [DateTime? at]) => Toma(
    medicine: 'Medicamento A',
    scheduledAt: at ?? DateTime(2026, 12, 21, 8),
    status: status,
  );

  test('P01: 23 confirmadas de 25 son 92 %', () {
    final tomas = [
      for (var i = 0; i < 23; i++) toma(TomaStatus.confirmed),
      for (var i = 0; i < 2; i++) toma(TomaStatus.omitted),
    ];

    expect(calculateAdherence(tomas, now: now), 92);
  });

  test('una semana sin tomas da 0 %', () {
    expect(calculateAdherence([], now: now), 0);
  });

  test('las tomas futuras no cuentan', () {
    final tomas = [
      toma(TomaStatus.confirmed),
      toma(TomaStatus.pending, DateTime(2026, 12, 28, 8)),
    ];

    expect(calculateAdherence(tomas, now: now), 100);
  });

  test('la semana empieza el lunes', () {
    expect(startOfWeek(now), DateTime(2026, 12, 21));
  });
}
