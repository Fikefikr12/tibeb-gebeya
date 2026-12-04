part of 'settings_bloc.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object> get props => [];
}

class changeLocaleEvent extends SettingsEvent {
  final Locale locale;

  changeLocaleEvent(this.locale);

  @override
  List<Object> get props => [locale];
}
