import 'package:flutter/material.dart';

import '../domain/medicine.dart';
import '../domain/medicine_repository.dart';
import 'add_medicine_screen.dart';

class MedicineDetailScreen extends StatelessWidget {
  const MedicineDetailScreen({
    required this.medicine,
    required this.repository,
    super.key,
  });

  final Medicine medicine;
  final MedicineRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(medicine.name, style: Theme.of(context).textTheme.titleLarge),
          ListTile(title: const Text('Dosis'), subtitle: Text(medicine.dose)),
          ListTile(
            title: const Text('Presentación'),
            subtitle: Text(medicine.presentation),
          ),
          ListTile(
            title: const Text('Frecuencia'),
            subtitle: Text(
              'Cada ${medicine.frequencyHours} h desde ${medicine.schedule}',
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => AddMedicineScreen(
                  medicine: medicine,
                  repository: repository,
                ),
              ),
            ),
            child: const Text('Editar'),
          ),
        ],
      ),
    );
  }
}
