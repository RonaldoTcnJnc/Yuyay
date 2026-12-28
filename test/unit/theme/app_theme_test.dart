import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/core/theme/app_theme.dart';

void main() {
  testWidgets('los botones del tema miden al menos 48 dp', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildYuyayTheme(),
        home: Scaffold(
          body: Column(
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('A')),
              OutlinedButton(onPressed: () {}, child: const Text('B')),
              TextButton(onPressed: () {}, child: const Text('C')),
            ],
          ),
        ),
      ),
    );

    for (final type in [ElevatedButton, OutlinedButton, TextButton]) {
      final size = tester.getSize(find.byType(type));
      expect(size.height, greaterThanOrEqualTo(48));
      expect(size.width, greaterThanOrEqualTo(48));
    }
  });
}
