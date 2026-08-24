import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'i18n/strings.dart';
import 'theme/app_theme.dart';
import 'state/auth_controller.dart';
import 'state/locale_controller.dart';
import 'screens/home_screen.dart';
import 'screens/welcome_screen.dart';

// class AppRoot extends StatelessWidget {
//   const AppRoot({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final localeCtl = context.watch<LocaleController>();
//
//     return MaterialApp(
//       title: 'Learn Infographics',
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.base(),
//       locale: localeCtl.locale,
//       supportedLocales: const [Locale('ar'), Locale('en')],
//       localizationsDelegates: const [
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],
//       builder: (context, child) {
//         final isAr = Localizations.localeOf(context).languageCode == 'ar';
//         return Directionality(
//           textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
//           child: StringsScope(child: child ?? const SizedBox()),
//         );
//       },
//       home: Consumer<AuthController>(
//         builder: (_, auth, __) => auth.isLoggedIn ? const HomeScreen() : const WelcomeScreen(),
//       ),
//     );
//   }
// }
