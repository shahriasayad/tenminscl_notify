import 'package:flutter/widgets.dart';

abstract final class AppLocales {
  static const String translationsPath = 'assets/translations';

  static const Locale english = Locale('en');
  static const Locale bangla = Locale('bn');

  static const List<Locale> supportedLocales = [english, bangla];
  static const Locale fallbackLocale = english;
}
