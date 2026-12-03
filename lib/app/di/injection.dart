import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/blocs/catalog/catalog_cubit.dart';
import 'package:eventpass_poc/blocs/community/community_cubit.dart';
import 'package:eventpass_poc/blocs/discover/discover_bloc.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/data/repositories/community_repository.dart';
import 'package:eventpass_poc/data/repositories/event_repository.dart';
import 'package:eventpass_poc/data/repositories/settings_repository.dart';
import 'package:eventpass_poc/data/sources/mock_catalog_source.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  getIt
    ..registerSingleton<SharedPreferences>(prefs)
    ..registerLazySingleton(() => SettingsRepository(getIt()))
    ..registerFactory(() => SettingsCubit(getIt()))
    ..registerSingleton<DateTime Function()>(DateTime.now)
    ..registerLazySingleton(() => MockCatalogSource(bundle: rootBundle, clock: getIt()))
    ..registerLazySingleton<EventRepository>(() => MockEventRepository(getIt()))
    ..registerFactory(() => DiscoverBloc(repository: getIt(), clock: getIt()))
    ..registerLazySingleton<CommunityRepository>(() => MockCommunityRepository(getIt()))
    ..registerFactory(() => CommunityCubit(getIt()))
    ..registerFactory(() => CatalogCubit(getIt(), clock: getIt()))
    ..registerLazySingleton(() => CartCubit(clock: getIt()));
}
