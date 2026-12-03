import 'package:eventpass_poc/data/models/currency.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  SettingsRepository(this._prefs);

  static const _themeKey = 'settings.theme_mode';
  static const _currencyKey = 'settings.currency';

  final SharedPreferences _prefs;

  ThemeMode get themeMode => ThemeMode.values.firstWhere(
    (m) => m.name == _prefs.getString(_themeKey),
    orElse: () => ThemeMode.light,
  );

  Currency get currency => Currency.values.firstWhere(
    (c) => c.name == _prefs.getString(_currencyKey),
    orElse: () => Currency.jmd,
  );

  Future<void> saveThemeMode(ThemeMode mode) => _prefs.setString(_themeKey, mode.name);

  Future<void> saveCurrency(Currency currency) => _prefs.setString(_currencyKey, currency.name);
}
