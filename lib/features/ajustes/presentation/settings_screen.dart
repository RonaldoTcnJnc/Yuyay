import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/page_header.dart';
import '../../../core/config/app_dependencies.dart';
import '../../medicamentos/domain/medicine_repository.dart';
import '../domain/accessibility_settings.dart';
import '../domain/daily_summary.dart';
import '../domain/speech_service.dart';
import 'settings_controller.dart';

const _speedLabels = ['Lenta', 'Normal', 'Rápida'];

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.onLogout,
    this.controller,
    this.speech,
    this.medicines,
    super.key,
  });

  final SpeechService? speech;
  final MedicineRepository? medicines;

  final VoidCallback onLogout;
  final SettingsController? controller;

  @override
  Widget build(BuildContext context) {
    final model = controller ?? settingsController;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470),
          child: ListenableBuilder(
            listenable: model,
            builder: (context, _) {
              final settings = model.settings;
              return ListView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
                children: [
                  const PageHeader(
                    eyebrow: 'PERSONALIZA YUYAY',
                    title: 'Ajustes',
                  ),
                  const SizedBox(height: 24),
                  _SliderCard(
                    sliderKey: const Key('text-scale-slider'),
                    title: 'Tamaño de texto',
                    icon: Icons.visibility_outlined,
                    labels: const ['1.0', '1.3', '1.5'],
                    index: AccessibilitySettings.textScales.indexOf(
                      settings.textScale,
                    ),
                    onChanged: (i) =>
                        model.setTextScale(AccessibilitySettings.textScales[i]),
                  ),
                  const SizedBox(height: 12),
                  _SliderCard(
                    sliderKey: const Key('voice-speed-slider'),
                    title: 'Velocidad de voz',
                    icon: Icons.volume_up_outlined,
                    labels: _speedLabels,
                    index: settings.voiceSpeed.index,
                    onChanged: (i) => model.setVoiceSpeed(VoiceSpeed.values[i]),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _readSummary(context, model),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Probar voz'),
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
                  _languageTile(model, AppLanguage.spanish, 'Español'),
                  const SizedBox(height: 8),
                  _languageTile(model, AppLanguage.quechua, 'Quechua'),
                  if (settings.language == AppLanguage.quechua) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'La traducción al quechua está en preparación.',
                      style: TextStyle(color: AppColors.navy),
                    ),
                  ],
                  const SizedBox(height: 20),
                  OutlinedButton.icon(
                    onPressed: onLogout,
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      'Cerrar sesión',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(58),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Yuyay versión 1.0 · Hecho en Cusco',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _readSummary(
    BuildContext context,
    SettingsController model,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final items = await (medicines ?? AppDependencies.medicineRepository)
          .watchAll()
          .first;
      await (speech ?? AppDependencies.speechService()).speak(
        buildDailySummary(items),
        model.settings.voiceSpeed,
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo reproducir la voz.')),
      );
    }
  }

  Widget _languageTile(
    SettingsController model,
    AppLanguage language,
    String label,
  ) {
    final selected = model.settings.language == language;
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ListTile(
        selected: selected,
        minTileHeight: 56,
        onTap: () => model.setLanguage(language),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        trailing: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        ),
      ),
    );
  }
}

class _SliderCard extends StatelessWidget {
  const _SliderCard({
    required this.sliderKey,
    required this.title,
    required this.icon,
    required this.labels,
    required this.index,
    required this.onChanged,
  });

  final Key sliderKey;
  final String title;
  final IconData icon;
  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.blue),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '$title: ${labels[index]}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
              ),
            ],
          ),
          Slider(
            key: sliderKey,
            value: index.toDouble(),
            max: 2,
            divisions: 2,
            label: labels[index],
            semanticFormatterCallback: (v) => '$title ${labels[v.round()]}',
            onChanged: (v) => onChanged(v.round()),
          ),
          Row(
            children: [
              for (final (i, label) in labels.indexed)
                Expanded(
                  child: Text(
                    label,
                    textAlign: [
                      TextAlign.left,
                      TextAlign.center,
                      TextAlign.right,
                    ][i],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
