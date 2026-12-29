/// Entidad de medicamento en la capa de dominio.
/// No depende de Flutter, Firebase ni SQLite.
class Medicine {
  const Medicine({
    required this.name,
    required this.dose,
    required this.schedule,
    required this.active,
    this.inactive = false,
    this.id = '',
    this.presentation = '',
    this.frequencyHours = 24,
  });

  final String id;
  final String name;
  final String dose;
  final String presentation;
  final int frequencyHours;
  final String schedule;
  final bool active;
  final bool inactive;

  bool get isValid =>
      name.trim().isNotEmpty && frequencyHours >= 1 && frequencyHours <= 24;
}
