String? validateMedicineName(String? value) =>
    (value ?? '').trim().isEmpty ? 'Escribe el nombre.' : null;

String? validateFrequency(String? value) {
  final hours = int.tryParse((value ?? '').trim());
  if (hours == null || hours < 1 || hours > 24) {
    return 'Escribe un número de 1 a 24.';
  }
  return null;
}

String? validateTime(String? value) {
  final ok = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$').hasMatch(value ?? '');
  return ok ? null : 'Usa el formato 08:00.';
}
