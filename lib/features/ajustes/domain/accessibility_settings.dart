enum AppLanguage { spanish, quechua }

enum VoiceSpeed { slow, normal, fast }

class AccessibilitySettings {
  const AccessibilitySettings({
    this.textScale = 1.0,
    this.voiceSpeed = VoiceSpeed.normal,
    this.language = AppLanguage.spanish,
  });

  static const textScales = [1.0, 1.3, 1.5];

  final double textScale;
  final VoiceSpeed voiceSpeed;
  final AppLanguage language;

  AccessibilitySettings copyWith({
    double? textScale,
    VoiceSpeed? voiceSpeed,
    AppLanguage? language,
  }) => AccessibilitySettings(
    textScale: textScale ?? this.textScale,
    voiceSpeed: voiceSpeed ?? this.voiceSpeed,
    language: language ?? this.language,
  );
}

abstract interface class SettingsRepository {
  AccessibilitySettings load();

  void save(AccessibilitySettings settings);
}
