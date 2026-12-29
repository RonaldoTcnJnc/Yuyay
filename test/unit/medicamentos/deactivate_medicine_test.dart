import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/medicamentos/data/in_memory_medicine_repository.dart';
import 'package:yuyay/features/medicamentos/domain/medicine.dart';

void main() {
  test('desactivar conserva el medicamento', () async {
    final repository = InMemoryMedicineRepository();
    await repository.save(
      const Medicine(
        name: 'Medicamento A',
        dose: '1 tableta',
        schedule: '08:00',
        active: true,
      ),
    );

    await repository.deactivate('m1');
    final items = await repository.watchAll().first;

    expect(items, hasLength(1));
    expect(items.single.inactive, isTrue);
    expect(items.single.name, 'Medicamento A');
  });
}
