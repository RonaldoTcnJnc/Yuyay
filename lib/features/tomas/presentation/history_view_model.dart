import 'package:flutter/foundation.dart';

import '../domain/calculate_adherence.dart';
import '../domain/toma.dart';

class HistoryViewModel extends ChangeNotifier {
  HistoryViewModel({required this.repository, required this.now})
    : weekStart = startOfWeek(now);

  final HistoryRepository repository;
  final DateTime now;

  DateTime weekStart;
  List<Toma> tomas = const [];
  int goodWeeks = 0;
  int? selectedDay;
  bool isLoading = true;
  bool hasError = false;
  bool _disposed = false;

  double get adherence => calculateAdherence(tomas, now: now);

  bool get isCurrentWeek => weekStart == startOfWeek(now);

  List<Toma> tomasOfDay(int weekday) =>
      tomas.where((t) => t.scheduledAt.weekday == weekday).toList();

  DateTime _addWeeks(DateTime date, int weeks) =>
      DateTime(date.year, date.month, date.day + 7 * weeks);

  Future<void> load() async {
    final requested = weekStart;
    isLoading = true;
    hasError = false;
    notifyListeners();
    try {
      final result = await repository.tomasBetween(
        requested,
        _addWeeks(requested, 1),
      );
      var good = 0;
      for (var i = 0; i < 4; i++) {
        final from = _addWeeks(requested, -i);
        final week = await repository.tomasBetween(from, _addWeeks(from, 1));
        if (calculateAdherence(week, now: now) >= 80) good++;
      }
      if (_disposed || requested != weekStart) return;
      tomas = result;
      goodWeeks = good;
    } catch (_) {
      if (_disposed || requested != weekStart) return;
      hasError = true;
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> changeWeek(int offset) {
    if (offset > 0 && isCurrentWeek) return Future.value();
    weekStart = _addWeeks(weekStart, offset);
    selectedDay = null;
    return load();
  }

  void selectDay(int? weekday) {
    selectedDay = weekday;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
