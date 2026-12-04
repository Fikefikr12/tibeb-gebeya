import 'package:ecommerce_frontend/core/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';

export 'package:ecommerce_frontend/core/l10n/generated/app_localizations.dart';

class L10n {
  static const supportedLocales = [
    Locale('en'),
    Locale('am'),
    Locale('fr'),
    Locale('om'),
  ];
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
