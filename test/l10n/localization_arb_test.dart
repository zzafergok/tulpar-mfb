import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('English and Turkish ARB files expose the same message keys', () {
    final english = _readArb('l10n/app_en.arb');
    final turkish = _readArb('l10n/app_tr.arb');

    expect(_messageKeys(turkish), _messageKeys(english));
  });
}

Map<String, Object?> _readArb(String path) {
  final file = File(path);
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return json;
}

Set<String> _messageKeys(Map<String, Object?> arb) {
  return arb.keys.where((key) => !key.startsWith('@')).toSet();
}
