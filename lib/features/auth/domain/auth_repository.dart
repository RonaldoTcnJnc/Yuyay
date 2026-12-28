import 'user_role.dart';

abstract interface class AuthRepository {
  Future<void> signIn({
    required String email,
    required String password,
    required UserRole role,
  });

  Future<void> register({
    required String email,
    required String password,
    required UserRole role,
  });

  Future<void> sendPasswordReset(String email);
}
