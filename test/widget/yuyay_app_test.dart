import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
}
