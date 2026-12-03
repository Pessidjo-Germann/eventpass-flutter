import 'package:eventpass_poc/core/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/settings/settings_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  getIt
    ..registerSingleton<SharedPreferences>(prefs)
    ..registerLazySingleton(() => SettingsRepository(getIt()))
    ..registerFactory(() => SettingsCubit(getIt()));
}
