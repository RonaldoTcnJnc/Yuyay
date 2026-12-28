import '../../features/ajustes/data/in_memory_settings_repository.dart';
import '../../features/ajustes/domain/accessibility_settings.dart';
import '../../features/auth/data/demo_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';

/// Raíz de composición para dependencias concretas de la capa `data/`.
/// Permite que `presentation/` dependa únicamente de contratos en `domain/`.
abstract final class AppDependencies {
  static SettingsRepository settingsRepository() =>
      InMemorySettingsRepository();

  static AuthRepository authRepository() => const DemoAuthRepository();
}
