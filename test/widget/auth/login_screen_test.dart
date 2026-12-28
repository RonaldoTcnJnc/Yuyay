import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/core/routing/app_routes.dart';
import 'package:yuyay/features/auth/presentation/login_screen.dart';

void main() {
  Future<void> pumpLogin(WidgetTester tester, {double textScale = 1}) async {
    tester.view.physicalSize = const Size(360, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: const LoginScreen(),
        routes: {
          AppRoutes.register: buildAppRoutes()[AppRoutes.register]!,
          AppRoutes.recoverPassword:
              buildAppRoutes()[AppRoutes.recoverPassword]!,
          AppRoutes.home: buildAppRoutes()[AppRoutes.home]!,
        },
      ),
    );
  }

  testWidgets('muestra errores si los campos están vacíos', (tester) async {
    await pumpLogin(tester);

    await tester.tap(find.byKey(const Key('login-button')));
    await tester.pumpAndSettle();

    expect(find.text('Escribe tu correo.'), findsOneWidget);
    expect(
      find.text('La contraseña necesita 8 o más caracteres.'),
      findsOneWidget,
    );
  });

  testWidgets('abre el registro', (tester) async {
    await pumpLogin(tester);

    await tester.tap(find.text('Crear una cuenta'));
    await tester.pumpAndSettle();

    expect(find.text('Registrarme'), findsOneWidget);
  });

  testWidgets('no se desborda con texto a 1.5', (tester) async {
    await pumpLogin(tester, textScale: 1.5);

    expect(tester.takeException(), isNull);
  });
}
