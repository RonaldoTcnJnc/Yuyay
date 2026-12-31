import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yuyay/features/ajustes/data/preferences_settings_repository.dart';
import 'package:yuyay/features/ajustes/domain/accessibility_settings.dart';

void main() {
  test('guarda y recupera los ajustes', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    PreferencesSettingsRepository(prefs).save(
      const AccessibilitySettings(
        textScale: 1.5,
        language: AppLanguage.quechua,
      ),
    );
    final result = PreferencesSettingsRepository(prefs).load();

    expect(result.textScale, 1.5);
    expect(result.language, AppLanguage.quechua);
  });

  test('un valor inválido vuelve al predeterminado', () async {
    SharedPreferences.setMockInitialValues({'textScale': 9.0});
    final prefs = await SharedPreferences.getInstance();

    expect(PreferencesSettingsRepository(prefs).load().textScale, 1.0);
  });
}
