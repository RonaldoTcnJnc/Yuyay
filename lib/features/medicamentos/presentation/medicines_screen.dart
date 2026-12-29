import 'package:flutter/material.dart';

import '../../../core/config/app_dependencies.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/page_header.dart';
import '../domain/medicine.dart';
import '../domain/medicine_repository.dart';
import 'medicine_detail_screen.dart';
import 'medicine_view_model.dart';

export '../domain/medicine.dart';

class MedicinesScreen extends StatefulWidget {
  const MedicinesScreen({super.key, this.repository});

  final MedicineRepository? repository;

  @override
  State<MedicinesScreen> createState() => _MedicinesScreenState();
}

class _MedicinesScreenState extends State<MedicinesScreen> {
  late final MedicineRepository _repository =
      widget.repository ?? AppDependencies.medicineRepository;
  late final MedicineViewModel _model = MedicineViewModel(_repository);

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  void _openDetail(Medicine medicine) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            MedicineDetailScreen(medicine: medicine, repository: _repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470),
          child: ListenableBuilder(
            listenable: _model,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
              children: [
                const PageHeader(eyebrow: 'TU TRATAMIENTO', title: 'Medicinas'),
                const SizedBox(height: 18),
                if (_model.medicines.isEmpty)
                  const _EmptyState()
                else
                  for (final medicine in _model.medicines) ...[
                    GestureDetector(
                      onTap: () => _openDetail(medicine),
                      child: MedicineCard(
                        name: medicine.name,
                        dose: medicine.dose,
                        schedule:
                            'Cada ${medicine.frequencyHours} h · '
                            '${medicine.schedule}',
                        active: medicine.active,
                        inactive: medicine.inactive,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.addMedicine);
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(150, 58),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: const Row(
        children: [
          Icon(Icons.medication_outlined, color: AppColors.textSecondary),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aún no hay medicamentos',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                Text(
                  'Cuando agregues uno, aparecerá aquí.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MedicineCard extends StatelessWidget {
  const MedicineCard({
    required this.name,
    required this.dose,
    required this.schedule,
    required this.active,
    this.inactive = false,
    super.key,
  });

  final String name;
  final String dose;
  final String schedule;
  final bool active;
  final bool inactive;

  @override
  Widget build(BuildContext context) {
    final statusColor = inactive ? AppColors.red : AppColors.greenDark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.medication_outlined,
              color: AppColors.surface,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                Text(
                  dose,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.blue,
                  ),
                ),
                Text(
                  schedule,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      inactive
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_outline,
                      size: 17,
                      color: statusColor,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        inactive
                            ? 'Recordatorio inactivo'
                            : 'Recordatorio activo',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
