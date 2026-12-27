import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'settings_controller.dart';

/// Aplica a toda la app el mayor entre el texto del sistema y el elegido
/// en Ajustes, limitado a 1.5.
class AppTextScale extends StatelessWidget {
  const AppTextScale({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settingsController,
      builder: (context, _) {
        final media = MediaQuery.of(context);
        final scale = math
            .max(
              media.textScaler.scale(100) / 100,
              settingsController.settings.textScale,
            )
            .clamp(1.0, 1.5);
        return MediaQuery(
          data: media.copyWith(textScaler: TextScaler.linear(scale)),
          child: child,
        );
      },
    );
  }
}
