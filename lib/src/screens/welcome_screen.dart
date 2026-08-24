import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../i18n/strings.dart';
import '../state/locale_controller.dart';
import '../widgets/infographic_frame.dart';
import '../widgets/primary_button.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [
            Color(0xFF0D47A1), Color(0xFF1976D2), Color(0xFF64B5F6),
          ]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(s.t('app_title'), style: theme.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => context.read<LocaleController>().toggle(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.22)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.language, color: Colors.white, size: 18),
                            const SizedBox(width: 6),
                            Text(s.isAr ? 'AR' : 'EN', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: Center(
                    child: InfographicFrame(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          //   _img('assets/images/logo1.png', 56),
                          //   const SizedBox(width: 10),
                          //   _img('assets/images/logo_2.png', 56),
                          // ]),
                          const SizedBox(height: 14),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              'assets/images/logo1.png',
                              height: 160, width: double.infinity, fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: 160,
                                decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(16)),
                                child: const Center(child: Icon(Icons.image, color: Color(0xFF1976D2))),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(s.isAr ? 'أهلاً بك 👋' : 'Welcome 👋',
                              style: theme.textTheme.titleLarge?.copyWith(color: const Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 24)),
                          const SizedBox(height: 12),
                          Text(
                            s.isAr
                                ? 'لعبة تعليمية تكيفية لمحتوى الإنفوجرافيك\nالصعوبة تتغير حسب مشاعرك بعد كل سؤال.'
                                : 'Adaptive learning game about infographics.\nDifficulty changes based on your emotion.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16, height: 1.6),
                          ),
                          const SizedBox(height: 18),
                          PrimaryButton(
                            text: s.t('login'),
                            color: const Color(0xFF0D47A1),
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                            child: SizedBox(height: 48, child: Center(child: Text(s.t('register')))),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _img(String path, double s) => Image.asset(
        path,
        height: s,
        width: s,
        errorBuilder: (_, __, ___) => Container(
          height: s,
          width: s,
          decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(16)),
          child: const Center(child: Icon(Icons.image, color: Color(0xFF1976D2))),
        ),
      );
}
