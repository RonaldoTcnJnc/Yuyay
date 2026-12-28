import 'package:flutter/foundation.dart';

import '../../../core/config/app_dependencies.dart';
import '../domain/accessibility_settings.dart';

class SettingsController extends ChangeNotifier {
  SettingsController(this._repository) : _settings = _repository.load();

  final SettingsRepository _repository;
  AccessibilitySettings _settings;

  AccessibilitySettings get settings => _settings;

  void setTextScale(double value) =>
      _update(_settings.copyWith(textScale: value));

  void setVoiceSpeed(VoiceSpeed value) =>
      _update(_settings.copyWith(voiceSpeed: value));

  void setLanguage(AppLanguage value) =>
      _update(_settings.copyWith(language: value));

  void reset() => _update(const AccessibilitySettings());

  void _update(AccessibilitySettings value) {
    _settings = value;
    _repository.save(value);
    notifyListeners();
  }
}

/// Instancia compartida por `main.dart` y la pantalla de Ajustes.
final settingsController = SettingsController(
  AppDependencies.settingsRepository(),
);
