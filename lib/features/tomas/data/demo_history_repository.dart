import '../domain/toma.dart';

/// Datos sintéticos temporales hasta integrar las semillas (S1-T04) y SQLite.
class DemoHistoryRepository implements HistoryRepository {
  DemoHistoryRepository({required this.now});

  final DateTime now;

  @override
  Future<List<Toma>> tomasBetween(DateTime from, DateTime to) async {
    final tomas = <Toma>[];
    final firstDay = DateTime(now.year, now.month, now.day - 27);
    for (
      var day = from;
      day.isBefore(to);
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      if (day.isBefore(firstDay)) continue;
      for (final (medicine, hour) in const [
        ('Medicamento A', 8),
        ('Medicamento B', 20),
      ]) {
        final at = DateTime(day.year, day.month, day.day, hour);
        if (at.isAfter(now)) continue;
        var status = TomaStatus.confirmed;
        if (day.weekday == DateTime.thursday && hour == 20) {
          status = TomaStatus.omitted;
        } else if (day.weekday == DateTime.tuesday && hour == 8) {
          status = TomaStatus.deferred;
        }
        tomas.add(Toma(medicine: medicine, scheduledAt: at, status: status));
      }
    }
    return tomas;
  }
}
