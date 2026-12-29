import 'medicine.dart';

abstract interface class MedicineRepository {
  Stream<List<Medicine>> watchAll();

  Future<void> save(Medicine medicine);

  /// Desactiva sin borrar, para conservar el historial (RN06).
  Future<void> deactivate(String id);
}
