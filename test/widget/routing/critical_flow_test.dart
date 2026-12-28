import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/core/routing/app_routes.dart';
import 'package:yuyay/features/ajustes/presentation/settings_screen.dart';
import 'package:yuyay/features/auth/presentation/login_screen.dart';
import 'package:yuyay/features/auth/presentation/recover_password_screen.dart';
import 'package:yuyay/features/auth/presentation/register_screen.dart';
import 'package:yuyay/features/medicamentos/presentation/add_medicine_screen.dart';
import 'package:yuyay/features/medicamentos/presentation/medicines_screen.dart';
import 'package:yuyay/features/tomas/presentation/history_screen.dart';
import 'package:yuyay/features/tomas/presentation/home_screen.dart';
import 'package:yuyay/main.dart';

void main() {
  testWidgets('S2-T05: recorre flujo crítico completo sin rutas rotas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const YuyayApp());
    expect(find.byType(LoginScreen), findsOneWidget);

    // Acceso -> Recuperar contraseña -> Volver
    await tester.tap(find.text('Olvidé mi contraseña'));
    await tester.pumpAndSettle();
    expect(find.byType(RecoverPasswordScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    // Acceso -> Registro -> Volver
    await tester.tap(find.text('Crear una cuenta'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    // Inicio de sesión -> Inicio -> Medicinas -> Agregar -> Volver
    await tester.enterText(
      find.byKey(const Key('email-field')),
      'demo@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('password-field')),
      'clave-demo-123',
    );
    final loginButton = find.byKey(const Key('login-button'));
    await tester.ensureVisible(loginButton);
    await tester.pumpAndSettle();
    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.text('Medicinas'));
    await tester.pumpAndSettle();
    expect(find.byType(MedicinesScreen), findsOneWidget);

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();
    expect(find.byType(AddMedicineScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(find.byType(MedicinesScreen), findsOneWidget);

    // Historial -> Ajustes -> Cerrar sesión
    await tester.tap(find.text('Historial'));
    await tester.pumpAndSettle();
    expect(find.byType(HistoryScreen), findsOneWidget);

    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);

    final logoutButton = find.text('Cerrar sesión');
    await tester.scrollUntilVisible(
      logoutButton,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(logoutButton);
    await tester.pumpAndSettle();
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('ruta desconocida redirige a LoginScreen sin errores', (
    tester,
  ) async {
    await tester.pumpWidget(const YuyayApp());
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushNamed('/ruta-inexistente');
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  test('buildAppRoutes incluye rutas de auth y shell principal', () {
    final routes = buildAppRoutes();

    expect(
      routes.keys,
      containsAll([
        AppRoutes.login,
        AppRoutes.register,
        AppRoutes.recoverPassword,
        AppRoutes.home,
        AppRoutes.medicines,
        AppRoutes.addMedicine,
        AppRoutes.history,
        AppRoutes.settings,
      ]),
    );
  });
}
