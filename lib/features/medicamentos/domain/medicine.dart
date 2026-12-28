/// Entidad de medicamento en la capa de dominio.
/// No depende de Flutter, Firebase ni SQLite.
class Medicine {
  const Medicine({
    required this.name,
    required this.dose,
    required this.schedule,
    required this.active,
    this.inactive = false,
  });

  final String name;
  final String dose;
  final String schedule;
  final bool active;
  final bool inactive;
}
