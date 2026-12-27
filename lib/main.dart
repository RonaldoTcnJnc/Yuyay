import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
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
      home: const LoginScreen(),
    );
  }
}
