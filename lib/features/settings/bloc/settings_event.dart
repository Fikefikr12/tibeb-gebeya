part of 'settings_bloc.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object> get props => [];
}

class ChangeLocaleEvent extends SettingsEvent {
  final Locale locale;

  const ChangeLocaleEvent(this.locale);

  @override
  List<Object> get props => [locale];
}

class LoadLocaleEvent extends SettingsEvent {
  const LoadLocaleEvent();
}
