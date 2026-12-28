import '../domain/auth_repository.dart';
import '../domain/user_role.dart';

/// Acceso solo visual: no verifica ni guarda credenciales.
/// Se reemplazará por Firebase Authentication (S1-T03).
class DemoAuthRepository implements AuthRepository {
  const DemoAuthRepository();

  @override
  Future<void> signIn({
    required String email,
    required String password,
    required UserRole role,
  }) async {}

  @override
  Future<void> register({
    required String email,
    required String password,
    required UserRole role,
  }) async {}

  @override
  Future<void> sendPasswordReset(String email) async {}
}
