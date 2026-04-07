import 'package:flutter_test/flutter_test.dart';

import 'package:grama_sathi/utils/locale_utils.dart';

void main() {
  test('Supported locales include EN/TE/HI', () {
    final codes = LocaleUtils.supportedLocales.map((l) => l.languageCode).toSet();
    expect(codes.containsAll({'en', 'te', 'hi'}), true);
  });
}
