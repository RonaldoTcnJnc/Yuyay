enum TomaStatus { pending, confirmed, deferred, omitted }

/// Una dosis programada. No depende de Flutter ni de Firebase.
class Toma {
  const Toma({
    required this.medicine,
    required this.scheduledAt,
    required this.status,
  });

  final String medicine;
  final DateTime scheduledAt;
  final TomaStatus status;
}

abstract interface class HistoryRepository {
  /// Tomas con `from <= scheduledAt < to`.
  Future<List<Toma>> tomasBetween(DateTime from, DateTime to);
}
