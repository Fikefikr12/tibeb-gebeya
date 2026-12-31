import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(SettingsState.initial()) {
    on<ChangeLocaleEvent>(_onChangeLocaleEvent);
    on<LoadLocaleEvent>(_onLoadLocaleEvent);
    add(const LoadLocaleEvent());
  }

  static const _localePreferenceKey = 'selected_locale';

  Future<void> _onLoadLocaleEvent(
    LoadLocaleEvent event,
    Emitter<SettingsState> emit,
  ) async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString(_localePreferenceKey);
    if (languageCode != null &&
        const {'en', 'am', 'fr', 'om'}.contains(languageCode)) {
      emit(state.copyWith(locale: Locale(languageCode)));
    }
  }

  Future<void> _onChangeLocaleEvent(
    ChangeLocaleEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(locale: event.locale));
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _localePreferenceKey,
      event.locale.languageCode,
    );
  }
}
