import 'package:flutter_tts/flutter_tts.dart';

import '../domain/accessibility_settings.dart';
import '../domain/speech_service.dart';

class TtsSpeechService implements SpeechService {
  final _tts = FlutterTts();

  @override
  Future<void> speak(String text, VoiceSpeed speed) async {
    await _tts.stop();
    await _tts.setLanguage('es-ES');
    await _tts.setSpeechRate(switch (speed) {
      VoiceSpeed.slow => 0.35,
      VoiceSpeed.normal => 0.5,
      VoiceSpeed.fast => 0.65,
    });
    await _tts.speak(text);
  }
}
