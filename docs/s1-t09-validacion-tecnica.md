# S1-T09 · Validación técnica de dependencias y compilación base

- **Issue:** #53 (`S1-T09: Validar dependencias y compilación técnica base`)
- **Rama:** `feature/S1-T09-validacion-tecnica`
- **Responsable:** `RonaldoTcnJnc`
- **Fecha:** 2026-12-26

## 1. Dependencias y SDK (`pubspec.yaml` y `analysis_options.yaml`)

| Ítem | Estado | Observación |
|---|---|---|
| SDK Dart | `^3.13.7` | Compatible con Flutter estable reciente (`>= 3.47`). |
| Dependencias runtime | Solo `flutter` | Sin conflictos de terceros en Sprint 1. |
| Dependencias dev | `flutter_test`, `flutter_lints: ^6.0.0` | Reglas estándar de análisis activas. |
| `material_design` | `uses-material-design: true` | Habilitado. |
| Exclusiones del analizador | `build/**`, `android/**`, `web/**`, `windows/**`, `linux/**` | Correcto. |

### Hallazgo relevante en análisis estático
- En GitHub Actions (Flutter `stable >= v3.47.0-0.0.pre`), `flutter analyze` reportó:
  - `info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead.`
- **Mitigación temporal aplicada en PR #61:** `--no-fatal-infos` en `.github/workflows/ci.yml` (errores y warnings reales siguen fallando el CI).
- **Decisión pendiente (Sprint 2):** migrar los imports a `package:material_ui/material_ui.dart` o fijar una versión exacta de Flutter en CI y quitar `--no-fatal-infos`.

## 2. Configuración Android (`android/app/build.gradle.kts` y `AndroidManifest.xml`)

| Parámetro | Valor actual | Estado |
|---|---|---|
| `namespace` / `applicationId` | `pe.edu.unsaac.yuyay` | OK (listo para registrar en Firebase). |
| `minSdk` | `26` (Android 8.0) | OK (cumple requerimiento del informe). |
| `compileSdk` / `targetSdk` | `flutter.compileSdkVersion` / `flutter.targetSdkVersion` | OK. |
| Java / Kotlin JVM target | `JavaVersion.VERSION_17` / `JvmTarget.JVM_17` | OK. |
| Nombre de app (`android:label`) | `Yuyay` | OK. |
| Firma `release` | `signingConfigs.getByName("debug")` | Pendiente para entrega final (no versionar keystore). |

### Permisos Android pendientes para sprints siguientes
*(No bloquean las pantallas visuales del Sprint 1, pero deben agregarse en HU03/HU06/Firebase)*:

- `android.permission.INTERNET` — requerido en builds *release* para Firebase Auth, Firestore y FCM.
- `android.permission.POST_NOTIFICATIONS` — requerido en Android 13+ para notificaciones de tomas y alertas.
- `android.permission.RECEIVE_BOOT_COMPLETED` — requerido para reprogramar alarmas tras reiniciar el equipo (HU03-T3).
- `android.permission.SCHEDULE_EXACT_ALARM` / revisión de elegibilidad para alarmas exactas en Android 12+ (HU03-T2).

## 3. Compatibilidad de plataformas previstas

| Plataforma | Scaffold presente | Notas de compatibilidad |
|---|---|---|
| **Android** | Sí (`android/`) | Target principal. Soportará alarmas exactas, SQLite, TTS y FCM. |
| **Web** | Sí (`web/`) | Útil para validación visual de pantallas. Sin alarmas exactas ni reinicio; `sqflite` requerirá alternativa o guardas de plataforma. |
| **Linux** | Sí (`linux/`) | Requiere CMake, Ninja y librerías GTK de desarrollo. Sin alarmas nativas Android. |
| **Windows** | Sí (`windows/`) | Debe compilarse en Windows con Visual Studio C++. Sin alarmas nativas Android. |

## 4. Lista de verificación local (ejecutar en terminal con Flutter en `PATH`)

```bash
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-fatal-infos
flutter test
flutter build apk --debug
```

- [x] Revisión estática de `pubspec.yaml`, `analysis_options.yaml`, `build.gradle.kts` y `AndroidManifest.xml`.
- [x] Registro de deprecación `material.dart` → `material_ui.dart` detectada en CI (PR #61).
- [x] Registro de permisos Android pendientes y diferencias entre targets.
- [ ] Evidencia de ejecución local (`flutter pub get`, `flutter test`, `flutter build apk --debug`) en emulador o dispositivo físico.
