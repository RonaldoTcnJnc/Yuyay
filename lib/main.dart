import 'package:flutter/material.dart';

import 'core/routing/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/ajustes/presentation/app_text_scale.dart';
import 'features/auth/presentation/login_screen.dart';

void main() {
  runApp(const YuyayApp());
}

class YuyayApp extends StatelessWidget {
  const YuyayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yuyay',
      debugShowCheckedModeBanner: false,
      theme: buildYuyayTheme(),
      builder: (context, child) => AppTextScale(child: child!),
      initialRoute: AppRoutes.login,
      routes: buildAppRoutes(),
      onUnknownRoute: (settings) =>
          MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }
}
