import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/core/settings/settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repository)
    : super(SettingsState(themeMode: _repository.themeMode, currency: _repository.currency));

  final SettingsRepository _repository;

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _repository.saveThemeMode(mode);
  }

  Future<void> setCurrency(Currency currency) async {
    emit(state.copyWith(currency: currency));
    await _repository.saveCurrency(currency);
  }
}
