import 'package:flutter/material.dart';

class LocaleUtils {
  static const Locale en = Locale('en');
  static const Locale te = Locale('te');
  static const Locale hi = Locale('hi');

  static const supportedLocales = <Locale>[en, te, hi];
  static const defaultLocale = en;

  static String toTag(Locale locale) => locale.languageCode;

  static Locale? fromTag(String? tag) {
    if (tag == null) return null;
    switch (tag) {
      case 'en':
        return en;
      case 'te':
        return te;
      case 'hi':
        return hi;
      default:
        return null;
    }
  }
}

