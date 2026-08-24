import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'src/i18n/strings.dart';
import 'src/screens/auth_gate.dart';
import 'src/services/firebase_bootstrap.dart';
import 'src/services/local_auth_store.dart';
import 'src/services/local_stats_store.dart';
import 'src/services/progress_repository.dart';
import 'src/state/auth_controller.dart';
import 'src/state/game_controller.dart';
import 'src/state/locale_controller.dart';
import 'src/state/reports_controller.dart';
import 'src/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase optional (app still works without config)
  await FirebaseBootstrap.init();

  final authStore = LocalAuthStore()..init();
  final statsStore = LocalStatsStore()..init();
  final progressRepo = ProgressRepository(FirebaseAuth.instance, FirebaseFirestore.instance);

  runApp(MyApp(
    authStore: authStore,
    statsStore: statsStore,
    progressRepo: progressRepo,
  ));
}

class MyApp extends StatelessWidget {
  final LocalAuthStore authStore;
  final LocalStatsStore statsStore;
  final ProgressRepository progressRepo;

  const MyApp({
    super.key,
    required this.authStore,
    required this.statsStore,
    required this.progressRepo,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleController()),
        Provider.value(value: authStore),
        Provider.value(value: statsStore),
        Provider.value(value: progressRepo),
        ChangeNotifierProvider(create: (_) => AuthController(authStore, progressRepo)..loadSession()),
        ChangeNotifierProvider(create: (_) => GameController(statsStore, progressRepo)..loadStages()),
        ChangeNotifierProvider(create: (_) => ReportsController(progressRepo)),
      ],
      child: Consumer<LocaleController>(
        builder: (_, locale, __) => StringsScope(
          locale: locale.locale,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.base(),
            home: const AuthGate(),
          ),
        ),
      ),
    );
  }
}