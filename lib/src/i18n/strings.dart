import 'package:flutter/material.dart';

// class Strings {
//   final Locale locale;
//   Strings(this.locale);
//   bool get isAr => locale.languageCode == 'ar';
//
//   String t(String key) => _map[locale.languageCode]?[key] ?? _map['en']![key] ?? key;
//
//   static const _map = {
//     'ar': {
//       'app_title': 'لعبة تعلم الإنفوجرافيك',
//       'start_now': 'ابدأ الآن',
//       'login': 'تسجيل الدخول',
//       'register': 'إنشاء حساب',
//       'email': 'البريد الإلكتروني',
//       'password': 'كلمة المرور',
//       'confirm_password': 'تأكيد كلمة المرور',
//       'home_title': 'المراحل التعليمية',
//       'reports': 'التقارير',
//       'logout': 'تسجيل خروج',
//       'language': 'اللغة',
//       'game': 'اللعبة',
//       'score': 'النقاط',
//       'level': 'المستوى',
//       'submit': 'تأكيد',
//       'correct': 'إجابة صحيحة ✅',
//       'wrong': 'إجابة خاطئة ❌',
//       'emotion_title': 'تحليل المشاعر',
//       'continue': 'متابعة',
//       'camera_permission_denied': 'تم رفض صلاحية الكاميرا',
//       'analyzing': 'جاري التقاط صورة وتحليل المشاعر...',
//       'finished_stage': 'انتهت المرحلة ✅',
//       'back': 'رجوع',
//       'no_questions': 'لا توجد أسئلة',
//       'start_game': 'ابدأ اللعبة 🎮',
//       'key_points': 'النقاط الأساسية 📌',
//       'hi': 'مرحبًا',
//     },
//     'en': {
//       'app_title': 'Learn Infographics Game',
//       'start_now': 'Start Now',
//       'login': 'Login',
//       'register': 'Create Account',
//       'email': 'Email',
//       'password': 'Password',
//       'confirm_password': 'Confirm Password',
//       'home_title': 'Learning Stages',
//       'reports': 'Reports',
//       'logout': 'Logout',
//       'language': 'Language',
//       'game': 'Game',
//       'score': 'Score',
//       'level': 'Level',
//       'submit': 'Submit',
//       'correct': 'Correct ✅',
//       'wrong': 'Wrong ❌',
//       'emotion_title': 'Emotion Analysis',
//       'continue': 'Continue',
//       'camera_permission_denied': 'Camera permission denied',
//       'analyzing': 'Capturing & analyzing emotion...',
//       'finished_stage': 'Stage finished ✅',
//       'back': 'Back',
//       'no_questions': 'No questions',
//       'start_game': 'Start game 🎮',
//       'key_points': 'Key points 📌',
//       'hi': 'Hi',
//     },
//   };
// }
//
// class StringsScope extends InheritedWidget {
//   const StringsScope({super.key, required super.child});
//   static Strings of(BuildContext context) => Strings(Localizations.localeOf(context));
//   @override
//   bool updateShouldNotify(covariant InheritedWidget oldWidget) => false;
// }
import 'package:flutter/material.dart';

class Strings {
  final Locale locale;
  Strings(this.locale);

  bool get isAr => locale.languageCode.toLowerCase() == 'ar';

  // مثال بسيط للترجمة (خلي عندك اللي موجود وكمليه)
  String t(String key) {
    final ar = <String, String>{
      'home': 'الرئيسية',
      'reports': 'التقارير',
      'logout': 'تسجيل الخروج',
      'language': 'اللغة',

      'register': 'إنشاء حساب',
      'login': 'تسجيل الدخول',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'confirm_password': 'تأكيد كلمة المرور',
      'app_title': 'لعبة تعلم الإنفوجرافيك',
      'start_now': 'ابدأ الآن',

      'game': 'اللعبة',
      'score': 'النقاط',
      'level': 'المستوى',
      'submit': 'تأكيد',
      'correct': 'إجابة صحيحة ✅',
      'wrong': 'إجابة خاطئة ❌',
      'emotion_title': 'تحليل المشاعر',
      'continue': 'متابعة',
      'camera_permission_denied': 'تم رفض صلاحية الكاميرا',
      'analyzing': 'جاري التقاط صورة وتحليل المشاعر...',
      'finished_stage': 'انتهت المرحلة ✅',
      'back': 'رجوع',
      'no_questions': 'لا توجد أسئلة',
      'start_game': 'ابدأ اللعبة 🎮',
      'key_points': 'النقاط الأساسية 📌',
      'hi': 'مرحبًا',
    };

    final en = <String, String>{
      'home': 'Home',
      'reports': 'Reports',
      'logout': 'Logout',
      'language': 'Language',
      'register': 'Register',
      'login': 'Login',
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm password',
      'app_title': 'Learn Infographics Game',
      'start_now': 'Start Now',
      'game': 'Game',
      'score': 'Score',
      'level': 'Level',
      'submit': 'Submit',
      'correct': 'Correct ✅',
      'wrong': 'Wrong ❌',
      'emotion_title': 'Emotion Analysis',
      'continue': 'Continue',
      'camera_permission_denied': 'Camera permission denied',
      'analyzing': 'Capturing & analyzing emotion...',
      'finished_stage': 'Stage finished ✅',
      'back': 'Back',
      'no_questions': 'No questions',
      'start_game': 'Start game 🎮',
      'key_points': 'Key points 📌',
      'hi': 'Hi',
    };

    return isAr ? (ar[key] ?? key) : (en[key] ?? key);
  }
}

class StringsScope extends InheritedWidget {
  final Locale locale;

  const StringsScope({
    super.key,
    required this.locale,
    required super.child,
  });

  static Strings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StringsScope>();
    final locale = scope?.locale ?? Localizations.localeOf(context);
    return Strings(locale);
  }

  @override
  bool updateShouldNotify(covariant StringsScope oldWidget) {
    return oldWidget.locale != locale;
  }
}