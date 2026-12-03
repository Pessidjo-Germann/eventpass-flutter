import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/currency.dart';
import 'package:eventpass_poc/data/repositories/settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'settings_state.dart';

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
