import 'package:flutter/foundation.dart';

import '../../../core/config/app_dependencies.dart';
import '../domain/auth_repository.dart';
import '../domain/user_role.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel([AuthRepository? repository])
    : _repository = repository ?? AppDependencies.authRepository();

  final AuthRepository _repository;

  UserRole role = UserRole.patient;
  bool isLoading = false;
  String? error;
  bool _disposed = false;

  void selectRole(UserRole value) {
    role = value;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) => _run(
    () =>
        _repository.signIn(email: email.trim(), password: password, role: role),
  );

  Future<bool> register(String email, String password) => _run(
    () => _repository.register(
      email: email.trim(),
      password: password,
      role: role,
    ),
  );

  Future<bool> recover(String email) =>
      _run(() => _repository.sendPasswordReset(email.trim()));

  Future<bool> _run(Future<void> Function() action) async {
    if (isLoading) return false;
    isLoading = true;
    error = null;
    notifyListeners();
    var success = true;
    try {
      await action();
    } catch (_) {
      success = false;
      error = 'No se pudo completar. Inténtalo otra vez.';
    }
    if (_disposed) return false;
    isLoading = false;
    notifyListeners();
    return success;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
