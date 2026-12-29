import 'dart:async';

import '../domain/medicine.dart';
import '../domain/medicine_repository.dart';
import 'medicine_mapper.dart';

/// Temporal hasta configurar Firestore. Empieza vacío.
class InMemoryMedicineRepository implements MedicineRepository {
  final _items = <String, Medicine>{};
  final _changes = StreamController<List<Medicine>>.broadcast();
  int _nextId = 0;

  @override
  Stream<List<Medicine>> watchAll() => Stream.multi((listener) {
    listener.add(_items.values.toList());
    final subscription = _changes.stream.listen(listener.add);
    listener.onCancel = subscription.cancel;
  });

  @override
  Future<void> save(Medicine medicine) async {
    final id = medicine.id.isEmpty ? 'm${++_nextId}' : medicine.id;
    _items[id] = medicineFromMap(id, medicineToMap(medicine));
    _changes.add(_items.values.toList());
  }

  @override
  Future<void> deactivate(String id) async {
    final current = _items[id];
    if (current == null) return;
    _items[id] = medicineFromMap(id, {
      ...medicineToMap(current),
      'inactive': true,
    });
    _changes.add(_items.values.toList());
  }
}
