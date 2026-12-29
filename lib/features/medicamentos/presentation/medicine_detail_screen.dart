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

  Future<void> _deactivate(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        scrollable: true,
        title: const Text('¿Desactivar medicamento?'),
        content: const Text(
          'Dejará de estar activo, pero su historial se conservará.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(true),
            child: const Text('Sí, desactivar'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await repository.deactivate(medicine.id);
    if (context.mounted) Navigator.of(context).pop();
  }

  void _edit(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) =>
            AddMedicineScreen(medicine: medicine, repository: repository),
      ),
    );
  }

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
            onPressed: () => _edit(context),
            child: const Text('Editar'),
          ),
          const SizedBox(height: 12),
          if (medicine.inactive)
            const Text('Este medicamento está desactivado.')
          else
            OutlinedButton.icon(
              onPressed: () => _deactivate(context),
              icon: const Icon(Icons.block),
              label: const Text('Desactivar'),
            ),
        ],
      ),
    );
  }
}
