import 'package:flutter/widgets.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/recover_password_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/medicamentos/presentation/add_medicine_screen.dart';
import 'main_shell.dart';

abstract final class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String recoverPassword = '/recover-password';
  static const String home = '/home';
  static const String medicines = '/medicines';
  static const String addMedicine = '/medicines/add';
  static const String history = '/history';
  static const String settings = '/settings';
}

Map<String, WidgetBuilder> buildAppRoutes() {
  return <String, WidgetBuilder>{
    AppRoutes.login: (_) => const LoginScreen(),
    AppRoutes.register: (_) => const RegisterScreen(),
    AppRoutes.recoverPassword: (_) => const RecoverPasswordScreen(),
    AppRoutes.home: (_) => const MainShell(initialIndex: 0),
    AppRoutes.medicines: (_) => const MainShell(initialIndex: 1),
    AppRoutes.addMedicine: (_) => const AddMedicineScreen(),
    AppRoutes.history: (_) => const MainShell(initialIndex: 2),
    AppRoutes.settings: (_) => const MainShell(initialIndex: 3),
  };
}
