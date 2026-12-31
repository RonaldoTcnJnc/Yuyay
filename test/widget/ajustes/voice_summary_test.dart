import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/ajustes/domain/accessibility_settings.dart';
import 'package:yuyay/features/ajustes/domain/daily_summary.dart';
import 'package:yuyay/features/ajustes/domain/speech_service.dart';
import 'package:yuyay/features/ajustes/presentation/settings_controller.dart';
import 'package:yuyay/features/ajustes/presentation/settings_screen.dart';
import 'package:yuyay/features/medicamentos/domain/medicine.dart';
import 'package:yuyay/features/medicamentos/domain/medicine_repository.dart';

class _FakeSpeech implements SpeechService {
  String? text;
  VoiceSpeed? speed;

  @override
  Future<void> speak(String text, VoiceSpeed speed) async {
    this.text = text;
    this.speed = speed;
  }
}

class _FakeMedicines implements MedicineRepository {
  @override
  Stream<List<Medicine>> watchAll() => Stream.value(const [
    Medicine(
      name: 'Medicamento A',
      dose: '1 tableta',
      schedule: '08:00',
      active: true,
    ),
  ]);

  @override
  Future<void> save(Medicine medicine) async {}

  @override
  Future<void> deactivate(String id) async {}
}

void main() {
  setUp(settingsController.reset);

  test('el resumen avisa si no hay medicamentos', () {
    expect(buildDailySummary([]), 'No tienes medicamentos registrados.');
  });

  testWidgets('lee el resumen con la velocidad elegida', (tester) async {
    tester.view.physicalSize = const Size(360, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final speech = _FakeSpeech();
    settingsController.setVoiceSpeed(VoiceSpeed.slow);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SettingsScreen(
            onLogout: () {},
            speech: speech,
            medicines: _FakeMedicines(),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Probar voz'));
    await tester.pumpAndSettle();

    expect(speech.speed, VoiceSpeed.slow);
    expect(speech.text, contains('Medicamento A'));
  });
}
