import 'package:flutter/material.dart';

import '../database/app_database.dart';
import '../utils/locale_utils.dart';

class AppSettingsProvider extends ChangeNotifier {
  AppSettingsProvider({required this.db}) {
    _load();
  }

  final AppDatabase db;

  static const _kLocale = 'locale_tag';
  static const _kLocaleChosen = 'locale_chosen';
  static const _kTtsEnabled = 'tts_enabled';

  Locale? _locale;
  bool _ttsEnabled = true;
  bool _loaded = false;
  bool _hasChosenLocale = false;

  Locale? get locale => _locale;
  bool get ttsEnabled => _ttsEnabled;
  bool get loaded => _loaded;
  bool get hasChosenLocale => _hasChosenLocale;

  Future<void> _load() async {
    final tag = await db.getSetting(_kLocale);
    _locale = LocaleUtils.fromTag(tag) ?? LocaleUtils.defaultLocale;
    _hasChosenLocale = (await db.getSetting(_kLocaleChosen)) == '1' || tag != null;

    final tts = await db.getSetting(_kTtsEnabled);
    _ttsEnabled = (tts == null) ? true : (tts == '1');

    _loaded = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    _hasChosenLocale = true;
    notifyListeners();
    await db.setSetting(_kLocale, LocaleUtils.toTag(locale));
    await db.setSetting(_kLocaleChosen, '1');
  }

  Future<void> setTtsEnabled(bool enabled) async {
    _ttsEnabled = enabled;
    notifyListeners();
    await db.setSetting(_kTtsEnabled, enabled ? '1' : '0');
  }
}

