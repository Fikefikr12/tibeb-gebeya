part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  const SettingsState({required this.locale});
  final Locale locale;

  factory SettingsState.fromJson(Map<String, dynamic> json) {
    return SettingsState(
      locale: json['locale'] != null
          ? Locale(json['locale'] as String)
          : const Locale('en'),
    );
  }

  factory SettingsState.initial() => SettingsState(locale: const Locale('en'));

  SettingsState copyWith({Locale? locale}) {
    return SettingsState(locale: locale ?? this.locale);
  }

  Map<String, dynamic> toJson() {
    return {'locale': locale.languageCode};
  }

  @override
  List<Object> get props => [locale];
}
