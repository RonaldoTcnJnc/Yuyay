import '../domain/medicine.dart';

Map<String, Object> medicineToMap(Medicine medicine) => {
  'name': medicine.name.trim(),
  'dose': medicine.dose,
  'presentation': medicine.presentation,
  'frequencyHours': medicine.frequencyHours,
  'schedule': medicine.schedule,
  'inactive': medicine.inactive,
};

Medicine medicineFromMap(String id, Map<String, Object?> map) {
  final inactive = map['inactive'] as bool? ?? false;
  return Medicine(
    id: id,
    name: map['name'] as String? ?? '',
    dose: map['dose'] as String? ?? '',
    presentation: map['presentation'] as String? ?? '',
    frequencyHours: (map['frequencyHours'] as num?)?.toInt() ?? 24,
    schedule: map['schedule'] as String? ?? '',
    active: !inactive,
    inactive: inactive,
  );
}
