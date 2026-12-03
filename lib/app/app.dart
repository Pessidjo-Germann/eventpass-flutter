import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/reference_viewport.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventPassApp extends StatefulWidget {
  const EventPassApp({super.key});

  @override
  State<EventPassApp> createState() => _EventPassAppState();
}

class _EventPassAppState extends State<EventPassApp> {
  final _router = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<SettingsCubit>()),
        BlocProvider.value(value: getIt<CartCubit>()),
      ],
      child: BlocSelector<SettingsCubit, SettingsState, ThemeMode>(
        selector: (s) => s.themeMode,
        builder: (context, mode) => MaterialApp.router(
          title: 'EventPass',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          routerConfig: _router.config(),
          builder: (_, child) => ReferenceViewport(child: child!),
        ),
      ),
    );
  }
}
