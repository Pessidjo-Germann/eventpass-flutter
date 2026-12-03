part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  const SettingsState({required this.themeMode, required this.currency});

  final ThemeMode themeMode;
  final Currency currency;

  SettingsState copyWith({ThemeMode? themeMode, Currency? currency}) => SettingsState(
    themeMode: themeMode ?? this.themeMode,
    currency: currency ?? this.currency,
  );

  @override
  List<Object> get props => [themeMode, currency];
}
