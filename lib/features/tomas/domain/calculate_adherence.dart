import 'toma.dart';

/// RN03: confirmadas / programadas cuyo plazo ya venció, en porcentaje.
/// RN01: el plazo vence 60 minutos después de la hora programada.
double calculateAdherence(List<Toma> tomas, {required DateTime now}) {
  final due = tomas.where(
    (t) =>
        t.status == TomaStatus.confirmed ||
        t.status == TomaStatus.omitted ||
        !t.scheduledAt.add(const Duration(minutes: 60)).isAfter(now),
  );
  if (due.isEmpty) return 0;
  final confirmed = due.where((t) => t.status == TomaStatus.confirmed).length;
  return confirmed * 100 / due.length;
}

/// Lunes a las 00:00 de la semana de [date].
DateTime startOfWeek(DateTime date) =>
    DateTime(date.year, date.month, date.day - (date.weekday - 1));
