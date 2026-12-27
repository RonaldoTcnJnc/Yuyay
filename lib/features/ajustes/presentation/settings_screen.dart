import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/page_header.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({required this.onLogout, super.key});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
            children: [
              const PageHeader(eyebrow: 'PERSONALIZA YUYAY', title: 'Ajustes'),
              const SizedBox(height: 28),
              const Text(
                'Accesibilidad',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 12),
              const _SettingSliderCard(
                title: 'Tamaño de texto',
                icon: Icons.visibility_outlined,
                valueText: '1.3',
                labels: ['1.0', '1.3', '1.5'],
              ),
              const SizedBox(height: 12),
              const _SettingSliderCard(
                title: 'Velocidad de voz',
                icon: Icons.volume_up_outlined,
                valueText: 'Normal',
                labels: ['Lenta', 'Normal', 'Rápida'],
              ),
              const SizedBox(height: 18),
              const Text(
                'Idioma',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE3E8ED)),
                ),
                child: const Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 14, 16, 10),
                      child: Row(
                        children: [
                          Icon(Icons.language, color: AppColors.blue),
                          SizedBox(width: 10),
                          Text(
                            'Idioma de la app',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ListTile(
                      title: Text(
                        'Español',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      trailing: Icon(
                        Icons.radio_button_checked,
                        color: AppColors.blue,
                      ),
                    ),
                    Divider(height: 1),
                    ListTile(
                      title: Text(
                        'Quechua',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      trailing: Icon(
                        Icons.radio_button_unchecked,
                        color: Color(0xFF52677A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFBECBE0)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.volume_up_outlined, color: AppColors.blue),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        '“Esta es la voz de Yuyay”',
                        style: TextStyle(color: AppColors.navy),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Probar'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onLogout,
                icon: const Icon(Icons.logout),
                label: const Text(
                  'Cerrar sesión',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(58),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Yuyay versión 1.0 · Hecho en Cusco',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF52677A)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingSliderCard extends StatelessWidget {
  const _SettingSliderCard({
    required this.title,
    required this.icon,
    required this.valueText,
    required this.labels,
  });

  final String title;
  final IconData icon;
  final String valueText;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE3E8ED)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.blue),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
              ),
              Text(
                valueText,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Slider(value: .5, onChanged: null, activeColor: AppColors.blue),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: labels.map(Text.new).toList(),
          ),
        ],
      ),
    );
  }
}
