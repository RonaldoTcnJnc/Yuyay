import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/page_header.dart';
import 'add_medicine_screen.dart';

class MedicinesScreen extends StatelessWidget {
  const MedicinesScreen({super.key, this.medicines});

  final List<Medicine>? medicines;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
            children: [
              const PageHeader(
                eyebrow: 'TU TRATAMIENTO',
                title: 'Medicinas',
                action: CircleAvatar(
                  radius: 23,
                  backgroundColor: Color(0xFFE9EFF5),
                  child: Icon(Icons.edit_outlined, color: AppColors.blue),
                ),
              ),
              const SizedBox(height: 18),
              if (medicines == null || medicines!.isEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFBECBE0)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.medication_outlined, color: Color(0xFF52677A)),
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
                              style: TextStyle(color: Color(0xFF52677A)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                for (var medicine in medicines!) ...[
                  MedicineCard(
                    name: medicine.name,
                    dose: medicine.dose,
                    schedule: medicine.schedule,
                    active: medicine.active,
                    inactive: medicine.inactive,
                  ),
                  const SizedBox(height: 12),
                ],
              ],
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const AddMedicineScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(150, 58),
                  ),
                ),
              ),
            ],
          ),
        ),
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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE3E8ED)),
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
              color: Colors.white,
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
                    color: Color(0xFF52677A),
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
                      color: inactive ? AppColors.red : AppColors.green,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      inactive
                          ? 'Recordatorio inactivo'
                          : 'Recordatorio activo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: inactive ? AppColors.red : AppColors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Switch(
            value: active,
            onChanged: (_) {},
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.green,
          ),
        ],
      ),
    );
  }
}

class Medicine {
  const Medicine({
    required this.name,
    required this.dose,
    required this.schedule,
    required this.active,
    this.inactive = false,
  });

  final String name;
  final String dose;
  final String schedule;
  final bool active;
  final bool inactive;
}
