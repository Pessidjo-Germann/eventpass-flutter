import 'package:bloc_test/bloc_test.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/data/models/currency.dart';
import 'package:eventpass_poc/data/repositories/settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test('defaults to light theme and JMD like the reference drawer', () {
    final cubit = SettingsCubit(SettingsRepository(prefs));
    expect(cubit.state, const SettingsState(themeMode: ThemeMode.light, currency: Currency.jmd));
  });

  blocTest<SettingsCubit, SettingsState>(
    'switches theme and persists it',
    build: () => SettingsCubit(SettingsRepository(prefs)),
    act: (c) => c.setThemeMode(ThemeMode.dark),
    expect: () => [const SettingsState(themeMode: ThemeMode.dark, currency: Currency.jmd)],
    verify: (_) => expect(SettingsRepository(prefs).themeMode, ThemeMode.dark),
  );

  blocTest<SettingsCubit, SettingsState>(
    'switches currency and persists it',
    build: () => SettingsCubit(SettingsRepository(prefs)),
    act: (c) => c.setCurrency(Currency.usd),
    expect: () => [const SettingsState(themeMode: ThemeMode.light, currency: Currency.usd)],
    verify: (_) => expect(SettingsRepository(prefs).currency, Currency.usd),
  );
}
