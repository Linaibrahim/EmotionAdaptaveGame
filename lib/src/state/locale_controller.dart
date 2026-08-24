import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends ChangeNotifier {
  Locale _locale = const Locale('ar');

  Locale get locale => _locale;

  bool get isAr => _locale.languageCode == 'ar';

  void toggle() {
    if (_locale.languageCode == 'ar') {
      _locale = const Locale('en');
    } else {
      _locale = const Locale('ar');
    }
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    _locale = newLocale;
    notifyListeners();
  }
}
// class LocaleController extends ChangeNotifier {
//   static const _k = 'app_locale';
//   Locale _locale = const Locale('ar');
//   Locale get locale => _locale;
//
//   Future<void> load() async {
//     final p = await SharedPreferences.getInstance();
//     final code = p.getString(_k);
//     _locale = (code == 'en') ? const Locale('en') : const Locale('ar');
//     notifyListeners();
//   }
//
//   Future<void> toggle() async {
//     _locale = (_locale.languageCode == 'ar') ? const Locale('en') : const Locale('ar');
//     final p = await SharedPreferences.getInstance();
//     await p.setString(_k, _locale.languageCode);
//     notifyListeners();
//   }
// }
