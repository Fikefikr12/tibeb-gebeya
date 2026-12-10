import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(SettingsState.initial()) {
    on<changeLocaleEvent>(_onchangeLocaleEvent);
  }

  void _onchangeLocaleEvent(
    changeLocaleEvent event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(locale: event.locale));
  }
}
