import 'package:shared_preferences/shared_preferences.dart';

import '../domain/accessibility_settings.dart';

class PreferencesSettingsRepository implements SettingsRepository {
  PreferencesSettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  @override
  AccessibilitySettings load() {
    final scale = _prefs.getDouble('textScale');
    return AccessibilitySettings(
      textScale: AccessibilitySettings.textScales.contains(scale)
          ? scale!
          : 1.0,
      voiceSpeed:
          VoiceSpeed.values.asNameMap()[_prefs.getString('voiceSpeed')] ??
          VoiceSpeed.normal,
      language:
          AppLanguage.values.asNameMap()[_prefs.getString('language')] ??
          AppLanguage.spanish,
    );
  }

  @override
  void save(AccessibilitySettings settings) {
    _prefs.setDouble('textScale', settings.textScale);
    _prefs.setString('voiceSpeed', settings.voiceSpeed.name);
    _prefs.setString('language', settings.language.name);
  }
}
