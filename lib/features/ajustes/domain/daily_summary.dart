import '../../medicamentos/domain/medicine.dart';

String buildDailySummary(List<Medicine> medicines) {
  final active = medicines.where((m) => !m.inactive).toList();
  if (active.isEmpty) return 'No tienes medicamentos registrados.';
  final details = active
      .map(
        (m) =>
            '${m.name}, ${m.dose}, cada ${m.frequencyHours} horas '
            'desde las ${m.schedule}',
      )
      .join('. ');
  return 'Tus medicamentos activos son: $details.';
}
