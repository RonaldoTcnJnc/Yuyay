import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/main.dart';

void main() {
  testWidgets('muestra la pantalla base de Yuyay', (tester) async {
    await tester.pumpWidget(const YuyayApp());

    expect(find.text('Yuyay'), findsOneWidget);
    expect(find.text('Base inicial de la aplicación'), findsOneWidget);
  });
}
