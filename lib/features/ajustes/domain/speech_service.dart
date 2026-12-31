import 'accessibility_settings.dart';

abstract interface class SpeechService {
  Future<void> speak(String text, VoiceSpeed speed);
}
