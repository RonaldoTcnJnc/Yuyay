import 'package:flutter/material.dart';

import '../../../core/config/app_dependencies.dart';
import '../domain/medicine.dart';
import '../domain/medicine_repository.dart';
import '../domain/medicine_validators.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key, this.medicine, this.repository});

  final Medicine? medicine;
  final MedicineRepository? repository;

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.medicine?.name);
  late final _dose = TextEditingController(text: widget.medicine?.dose);
  late final _presentation = TextEditingController(
    text: widget.medicine?.presentation,
  );
  late final _frequency = TextEditingController(
    text: widget.medicine?.frequencyHours.toString(),
  );
  late final _time = TextEditingController(text: widget.medicine?.schedule);
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _dose, _presentation, _frequency, _time]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    _saving = true;
    final repository = widget.repository ?? AppDependencies.medicineRepository;
    final inactive = widget.medicine?.inactive ?? false;
    await repository.save(
      Medicine(
        id: widget.medicine?.id ?? '',
        name: _name.text.trim(),
        dose: _dose.text.trim(),
        presentation: _presentation.text.trim(),
        frequencyHours: int.parse(_frequency.text.trim()),
        schedule: _time.text.trim(),
        active: !inactive,
        inactive: inactive,
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  Widget _field(
    String key,
    String label,
    TextEditingController controller, {
    String? Function(String?)? validator,
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        key: Key(key),
        controller: controller,
        validator: validator,
        keyboardType: keyboard,
        decoration: InputDecoration(labelText: label, errorMaxLines: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Volver',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.chevron_left, size: 30),
        ),
        title: Text(
          widget.medicine == null ? 'Nuevo medicamento' : 'Editar medicamento',
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _field(
                  'name',
                  'Nombre',
                  _name,
                  validator: validateMedicineName,
                ),
                _field('dose', 'Dosis', _dose),
                _field('presentation', 'Presentación', _presentation),
                _field(
                  'frequency',
                  'Cada cuántas horas',
                  _frequency,
                  validator: validateFrequency,
                  keyboard: TextInputType.number,
                ),
                _field(
                  'time',
                  'Primera toma (08:00)',
                  _time,
                  validator: validateTime,
                  keyboard: TextInputType.datetime,
                ),
                ElevatedButton(
                  onPressed: _save,
                  child: const Text('Guardar medicamento'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
