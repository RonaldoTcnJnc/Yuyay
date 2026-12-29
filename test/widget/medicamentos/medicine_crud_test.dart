import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/medicamentos/data/in_memory_medicine_repository.dart';
import 'package:yuyay/features/medicamentos/presentation/add_medicine_screen.dart';

void main() {
  testWidgets('P03: muestra errores de nombre y frecuencia', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: AddMedicineScreen(repository: InMemoryMedicineRepository()),
      ),
    );
    await tester.enterText(find.byKey(const Key('frequency')), '25');
    await tester.ensureVisible(find.text('Guardar medicamento'));
    await tester.tap(find.text('Guardar medicamento'));
    await tester.pumpAndSettle();

    expect(find.text('Escribe el nombre.'), findsOneWidget);
    expect(find.text('Escribe un número de 1 a 24.'), findsOneWidget);
  });
}
