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
    final user = (await auth.signInAnonymously()).user!;
    final document = store.collection('connectionChecks').doc(user.uid);
    const server = GetOptions(source: Source.server);
    try {
      await document.set({'check': 'S1-T03'});
      expect((await document.get(server)).data(), {'check': 'S1-T03'});
      await document.delete();
      expect((await document.get(server)).exists, isFalse);
    } finally {
      await document.delete();
      await user.delete();
      await auth.signOut();
    }
  });
}
