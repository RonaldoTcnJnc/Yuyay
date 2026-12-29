import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/medicamentos/data/in_memory_medicine_repository.dart';
import 'package:yuyay/features/medicamentos/domain/medicine.dart';
import 'package:yuyay/features/medicamentos/domain/medicine_validators.dart';
import 'package:yuyay/features/medicamentos/presentation/medicine_detail_screen.dart';

void main() {
  const medicine = Medicine(
    id: 'm1',
    name: 'Medicamento A',
    dose: '1 tableta',
    schedule: '08:00',
    active: true,
  );

  Future<InMemoryMedicineRepository> openDetail(WidgetTester tester) async {
    final repository = InMemoryMedicineRepository();
    await repository.save(medicine);
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => MedicineDetailScreen(
                  medicine: medicine,
                  repository: repository,
                ),
              ),
            ),
            child: const Text('Abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Desactivar'));
    await tester.pumpAndSettle();
    return repository;
  }

  test('valida los límites de frecuencia y hora', () {
    expect(validateFrequency('1'), isNull);
    expect(validateFrequency('24'), isNull);
    expect(validateFrequency('0'), isNotNull);
    expect(validateFrequency('25'), isNotNull);
    expect(validateTime('23:59'), isNull);
    expect(validateTime('24:00'), isNotNull);
  });

  testWidgets('cancelar no desactiva', (tester) async {
    final repository = await openDetail(tester);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();

    final items = (await tester.runAsync(() => repository.watchAll().first))!;
    expect(items.single.inactive, isFalse);
  });

  testWidgets('confirmar desactiva sin borrar', (tester) async {
    final repository = await openDetail(tester);

    await tester.tap(find.text('Sí, desactivar'));
    await tester.pumpAndSettle();

    final items = (await tester.runAsync(() => repository.watchAll().first))!;
    expect(items.single.inactive, isTrue);
  });
}
