import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../l10n/app_localizations.dart';

class AppLocalization {
  static const List<Locale> supportedLocales = [
    Locale('tr'),
    Locale('en'),
    Locale('it'),
    Locale('pt'),
    Locale('hi'),
    Locale('fr'),
    Locale('de'),
    Locale('ru'),
    Locale('ja'),
    Locale('es'),
  ];

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static Locale resolveLocale(
    Locale? deviceLocale,
    Iterable<Locale> supportedLocales,
  ) {
    if (deviceLocale == null) {
      return const Locale('en');
    }

    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) {
        return locale;
      }
    }

    return const Locale('en');
  }
}
