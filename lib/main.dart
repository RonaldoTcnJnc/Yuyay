import 'package:flutter/material.dart';

import 'core/routing/app_routes.dart';
import 'core/theme/app_theme.dart';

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
      initialRoute: AppRoutes.login,
      routes: buildAppRoutes(),
    );
  }
}
