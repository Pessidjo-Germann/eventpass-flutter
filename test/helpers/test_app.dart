import 'dart:convert';

import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/blocs/catalog/catalog_cubit.dart';
import 'package:eventpass_poc/blocs/community/community_cubit.dart';
import 'package:eventpass_poc/blocs/discover/discover_bloc.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/reference_viewport.dart';
import 'package:eventpass_poc/data/repositories/community_repository.dart';
import 'package:eventpass_poc/data/repositories/event_repository.dart';
import 'package:eventpass_poc/data/repositories/settings_repository.dart';
import 'package:eventpass_poc/data/sources/mock_catalog_source.dart';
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
        builder: (_, c) => ReferenceViewport(child: c!),
        home: child,
      ),
    ),
  );
}

Widget routedApp(SettingsCubit cubit) => routedAppWith(cubit, AppRouter());

Widget routedAppWith(SettingsCubit cubit, AppRouter router) {
  return MultiBlocProvider(
    providers: [
      BlocProvider.value(value: cubit),
      BlocProvider.value(value: getIt<CartCubit>()),
    ],
    child: BlocBuilder<SettingsCubit, SettingsState>(
      builder: (_, state) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: state.themeMode,
        routerConfig: router.config(),
        builder: (_, c) => ReferenceViewport(child: c!),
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

final DateTime testNow = DateTime(2026, 12, 3, 10);

Future<void> setUpTestDependencies() async {
  rootBundle.clear();
  await getIt.reset();
  getIt
    ..registerSingleton<DateTime Function()>(() => testNow)
    ..registerLazySingleton(() => MockCatalogSource(bundle: rootBundle, clock: getIt()))
    ..registerLazySingleton<EventRepository>(() => MockEventRepository(getIt(), latency: Duration.zero))
    ..registerFactory(() => DiscoverBloc(repository: getIt(), clock: getIt(), searchDebounce: Duration.zero))
    ..registerLazySingleton<CommunityRepository>(
      () => MockCommunityRepository(getIt(), latency: Duration.zero),
    )
    ..registerFactory(() => CommunityCubit(getIt()))
    ..registerFactory(() => CatalogCubit(getIt(), clock: getIt()))
    ..registerLazySingleton(() => CartCubit(clock: getIt(), processingDelay: Duration.zero));
}

Future<void> scrollTo(WidgetTester tester, Finder finder, {Finder? scrollable, int maxSteps = 40}) async {
  final view = scrollable ?? find.byType(Scrollable).first;
  for (var i = 0; i < maxSteps && finder.evaluate().isEmpty; i++) {
    final rect = tester.getRect(view);
    await tester.dragFrom(Offset(rect.left + 4, rect.center.dy), const Offset(0, -250));
    await tester.pumpAndSettle();
  }
  expect(finder, findsWidgets);
  await Scrollable.ensureVisible(tester.element(finder.first), alignment: 0.5);
  await tester.pumpAndSettle();
}

Future<void> scrollToTop(WidgetTester tester, {Finder? scrollable}) async {
  tester.state<ScrollableState>(scrollable ?? find.byType(Scrollable).first).position.jumpTo(0);
  await tester.pumpAndSettle();
}
