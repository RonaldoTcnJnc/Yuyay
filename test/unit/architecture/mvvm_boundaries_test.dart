import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final importPattern = RegExp(r'''import\s+['"]([^'"]+)['"]''');

  List<File> dartFilesIn(String layer) {
    final featuresDir = Directory('lib/features');
    if (!featuresDir.existsSync()) return const [];
    return featuresDir
        .listSync(recursive: true)
        .whereType<File>()
        .where(
          (f) =>
              f.path.endsWith('.dart') &&
              f.path.replaceAll('\\', '/').contains('/$layer/'),
        )
        .toList();
  }

  List<String> importsOf(File file) {
    final content = file.readAsStringSync();
    return importPattern
        .allMatches(content)
        .map((m) => m.group(1)!)
        .toList();
  }

  test('domain no importa Flutter, Firebase, SQLite, data ni presentation', () {
    final violations = <String>[];
    for (final file in dartFilesIn('domain')) {
      for (final imp in importsOf(file)) {
        final forbidden =
            imp.startsWith('package:flutter/') ||
            imp.startsWith('package:firebase_') ||
            imp.startsWith('package:cloud_firestore') ||
            imp.startsWith('package:sqflite') ||
            imp.contains('/data/') ||
            imp.contains('/presentation/');
        if (forbidden) {
          violations.add('${file.path} -> $imp');
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('presentation no importa data, Firebase ni SQLite', () {
    final violations = <String>[];
    for (final file in dartFilesIn('presentation')) {
      for (final imp in importsOf(file)) {
        final forbidden =
            imp.contains('/data/') ||
            imp.startsWith('package:firebase_') ||
            imp.startsWith('package:cloud_firestore') ||
            imp.startsWith('package:sqflite');
        if (forbidden) {
          violations.add('${file.path} -> $imp');
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('data no importa presentation', () {
    final violations = <String>[];
    for (final file in dartFilesIn('data')) {
      for (final imp in importsOf(file)) {
        if (imp.contains('/presentation/')) {
          violations.add('${file.path} -> $imp');
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
