import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_settings_state.dart';
import 'settings_repository.dart';

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit(this._repository) : super(AppSettingsState.initial());

  final SettingsRepository _repository;

  Future<void> restore() async {
    final storedTheme = _repository.readThemeMode();
    final storedLocale = _repository.readLocaleCode();

    emit(
      state.copyWith(
        themeMode: _themeFromString(storedTheme),
        locale: Locale(storedLocale ?? 'ru'),
      ),
    );
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await _repository.saveThemeMode(_themeToString(themeMode));
    emit(state.copyWith(themeMode: themeMode));
  }

  Future<void> setLocale(Locale locale) async {
    await _repository.saveLocaleCode(locale.languageCode);
    emit(state.copyWith(locale: locale));
  }

  ThemeMode _themeFromString(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String _themeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}