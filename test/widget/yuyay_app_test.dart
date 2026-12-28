import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/core/routing/app_routes.dart';
import 'package:yuyay/features/ajustes/presentation/settings_screen.dart';
import 'package:yuyay/features/auth/presentation/login_screen.dart';
import 'package:yuyay/features/medicamentos/presentation/add_medicine_screen.dart';
import 'package:yuyay/features/medicamentos/presentation/medicines_screen.dart';
import 'package:yuyay/features/tomas/presentation/history_screen.dart';
import 'package:yuyay/features/tomas/presentation/home_screen.dart';
import 'package:yuyay/main.dart';

void main() {
  testWidgets('muestra el inicio de sesión de Yuyay', (tester) async {
    await tester.pumpWidget(const YuyayApp());

    expect(find.text('Yuyay'), findsOneWidget);
    expect(find.text('Ingresa a tu cuenta'), findsOneWidget);
    expect(find.text('Ingresar'), findsOneWidget);
  });

  testWidgets('presenta el botón principal de acceso', (tester) async {
    await tester.pumpWidget(const YuyayApp());

    expect(find.byKey(const Key('login-button')), findsOneWidget);
  });

  testWidgets('navega por acceso, pestañas principales y cierre de sesión', (
    tester,
  ) async {
    // Pantalla alta para que el botón de acceso quede visible.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const YuyayApp());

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

  test('define las rutas nombradas principales de Yuyay', () {
    final routes = buildAppRoutes();

    expect(routes.keys, contains(AppRoutes.login));
    expect(routes.keys, contains(AppRoutes.home));
    expect(routes.keys, contains(AppRoutes.medicines));
    expect(routes.keys, contains(AppRoutes.addMedicine));
    expect(routes.keys, contains(AppRoutes.history));
    expect(routes.keys, contains(AppRoutes.settings));
  });
}
