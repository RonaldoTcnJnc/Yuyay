import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:yuyay/core/config/firebase_environment.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('S1-T03: autenticar, escribir, leer y eliminar en Firestore', (
    tester,
  ) async {
    final app = await initializeFirebaseEnvironment();
    expect(app, isNotNull);
    final auth = FirebaseAuth.instanceFor(app: app!);
    final store = FirebaseFirestore.instanceFor(app: app);
    // Evitar reutilizar o eliminar una cuenta que ya existía en el dispositivo.
    if (auth.currentUser != null) {
      fail('La prueba requiere una instalación sin sesión activa.');
    }
    final user = (await auth.signInAnonymously()).user!;
    final document = store.collection('connectionChecks').doc(user.uid);
    const server = GetOptions(source: Source.server);
    var created = false;
    try {
      await document.set({'check': 'S1-T03'});
      created = true;
      expect((await document.get(server)).data(), {'check': 'S1-T03'});
      await document.delete();
      created = false;
      expect((await document.get(server)).exists, isFalse);
    } finally {
      try {
        if (created) await document.delete();
      } finally {
        try {
          await user.delete();
        } finally {
          await auth.signOut();
        }
      }
    }
  });
}
