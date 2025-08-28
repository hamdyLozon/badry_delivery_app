import 'package:flutter/material.dart';

LocaleSettings localeSettings = LocaleSettings();

class LocaleSettings {


  static const Map<String, String> languages = {
    'ar': 'العربية',
    'en': 'English',
  };

  List<Locale> get locales => languages.keys.map((e) => Locale(e)).toList();

  Locale get defaultLocale => Locale('ar');
}
