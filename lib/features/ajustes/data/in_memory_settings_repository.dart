import '../domain/accessibility_settings.dart';

/// Temporal: los ajustes duran mientras la app está abierta.
/// La persistencia se agregará con SQLite o el perfil en Firebase.
class InMemorySettingsRepository implements SettingsRepository {
  AccessibilitySettings _settings = const AccessibilitySettings();

  @override
  AccessibilitySettings load() => _settings;

  @override
  void save(AccessibilitySettings settings) => _settings = settings;
}
