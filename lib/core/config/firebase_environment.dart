import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// La aplicación conserva el acceso de demostración hasta integrar HU01.
Future<FirebaseApp?> initializeFirebaseEnvironment() async {
  const environment = String.fromEnvironment('YUYAY_FIREBASE');
  if (environment.isEmpty) return null;

  if (environment == 'emulator' && kDebugMode) {
    // Firestore requiere una aplicación predeterminada incluso con instanceFor.
    final app = await Firebase.initializeApp(
      options: const FirebaseOptions(
        projectId: 'demo-yuyay',
        appId: '1:1:android:1',
        messagingSenderId: '1',
        apiKey: 'ADemoProjectApiKey000000000000000000000',
      ),
    );
    await FirebaseAuth.instanceFor(app: app).useAuthEmulator('localhost', 9099);
    FirebaseFirestore.instanceFor(app: app)
        .useFirestoreEmulator('localhost', 8080);
    return app;
  }

  if (environment != 'development') {
    throw StateError('Entorno de Firebase no disponible.');
  }
  const options = FirebaseOptions(
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID'),
    appId: String.fromEnvironment('FIREBASE_APP_ID'),
    apiKey: String.fromEnvironment('FIREBASE_API_KEY'),
    messagingSenderId: String.fromEnvironment('FIREBASE_SENDER_ID'),
  );
  if ([
    options.projectId,
    options.appId,
    options.apiKey,
    options.messagingSenderId,
  ].any((value) => value.isEmpty)) {
    throw StateError('Faltan opciones de Firebase para desarrollo.');
  }
  return Firebase.initializeApp(options: options);
}
