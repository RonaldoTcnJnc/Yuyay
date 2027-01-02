# S1-T03 · Firebase para Android

La configuración se selecciona con `YUYAY_FIREBASE`. Sin esa opción la aplicación usa el acceso de demostración. La prueba de conexión utiliza Firebase Authentication y Firestore directamente, sin cambiar el flujo de HU01.

## Emuladores locales

Con Firebase CLI, Java 21 o superior y un emulador Android activo, ejecutar en la raíz del proyecto

```bash
firebase emulators:start --project demo-yuyay --only auth,firestore
```

En otra terminal, ejecutar la prueba y luego iniciar la aplicación con el mismo entorno.

```bash
flutter test -d emulator-5554 --dart-define=YUYAY_FIREBASE=emulator integration_test/firebase_connection_test.dart
flutter run -d emulator-5554 --dart-define=YUYAY_FIREBASE=emulator
```

Sustituir el identificador por el que muestra `flutter devices`. En Android, FlutterFire redirige localhost al equipo anfitrión. La prueba inicia una sesión anónima, crea un documento en `connectionChecks`, lo consulta desde el servidor, lo elimina y comprueba su ausencia. Las reglas permiten esas operaciones solo al titular de la sesión.

## Proyecto de desarrollo

Registrar `pe.edu.unsaac.yuyay` en el proyecto de desarrollo, crear Firestore y habilitar el acceso anónimo para la prueba. Revisar las reglas del proyecto antes de aplicar las de este repositorio. Estas reglas solo cubren la comprobación de conexión.

Crear `firebase-options.local.json` en la raíz con los valores de configuración del cliente Android. El archivo está excluido de Git.

```json
{
  "YUYAY_FIREBASE": "development",
  "FIREBASE_PROJECT_ID": "<project_id>",
  "FIREBASE_APP_ID": "<mobilesdk_app_id>",
  "FIREBASE_API_KEY": "<current_key>",
  "FIREBASE_SENDER_ID": "<project_number>"
}
```

```bash
flutter test -d emulator-5554 --dart-define-from-file=firebase-options.local.json integration_test/firebase_connection_test.dart
flutter run -d emulator-5554 --dart-define-from-file=firebase-options.local.json
```

## Evidencia local del 2 de enero de 2027

En Android API 37 con `demo-yuyay`, la prueba de integración verificó la autenticación anónima, la escritura, la lectura desde el servidor y la eliminación del documento. El análisis de Flutter terminó sin incidencias y pasaron las 47 pruebas de la suite habitual. Queda pendiente repetir la comprobación en el proyecto de desarrollo de Yuyay.
