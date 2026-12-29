import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/medicamentos/data/medicine_mapper.dart';
import 'package:yuyay/features/medicamentos/domain/medicine.dart';

void main() {
  Medicine medicine({String name = 'Medicamento A', int hours = 8}) => Medicine(
    name: name,
    dose: '1 tableta',
    schedule: '08:00',
    active: true,
    frequencyHours: hours,
  );

  test('valida nombre y frecuencia de 1 a 24 horas', () {
    expect(medicine().isValid, isTrue);
    expect(medicine(name: '  ').isValid, isFalse);
    expect(medicine(hours: 0).isValid, isFalse);
    expect(medicine(hours: 25).isValid, isFalse);
  });

  test('convierte a mapa y recupera los datos', () {
    final result = medicineFromMap('m1', medicineToMap(medicine()));

    expect(result.id, 'm1');
    expect(result.name, 'Medicamento A');
    expect(result.frequencyHours, 8);
    expect(result.inactive, isFalse);
  });
}
