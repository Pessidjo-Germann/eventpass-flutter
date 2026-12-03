import 'dart:convert';

import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/data/repositories/settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> loadAppFonts() async {
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List<dynamic>;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List<dynamic>).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

Future<SettingsCubit> buildSettingsCubit({ThemeMode mode = ThemeMode.light}) async {
  SharedPreferences.setMockInitialValues({'settings.theme_mode': mode.name});
  final prefs = await SharedPreferences.getInstance();
  return SettingsCubit(SettingsRepository(prefs));
}

Widget wrapWithTheme(Widget child, SettingsCubit cubit) {
  return BlocProvider.value(
    value: cubit,
    child: BlocBuilder<SettingsCubit, SettingsState>(
      builder: (_, state) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: state.themeMode,
        home: child,
      ),
    ),
  );
}

Widget routedApp(SettingsCubit cubit) {
  final router = AppRouter();
  return BlocProvider.value(
    value: cubit,
    child: BlocBuilder<SettingsCubit, SettingsState>(
      builder: (_, state) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: state.themeMode,
        routerConfig: router.config(),
      ),
    ),
  );
}

void usePhoneViewport(WidgetTester tester, {double height = 868}) {
  tester.view
    ..physicalSize = Size(390, height) * 3
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}
