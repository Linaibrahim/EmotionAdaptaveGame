import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/strings.dart';
import '../state/auth_controller.dart';
import '../state/game_controller.dart';
import '../state/locale_controller.dart';
import '../state/reports_controller.dart';
import '../widgets/progress_ring.dart';
import 'reports_screen.dart';
import 'stage_intro_screen.dart';
import 'welcome_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String sharePointVideoUrl =
      'https://alexuuni-my.sharepoint.com/:v:/g/personal/linaibrahim_alexu_edu_eg/IQAsrkgs4EmATIdmm-sCWZCRAYIi-492wACP9WHdDLKBjLE?e=URIOHb&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifSwicGxheWJhY2tPcHRpb25zIjp7InN0YXJ0VGltZUluU2Vjb25kcyI6MjYuMTd9fQ%3D%3D';

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    final auth = context.watch<AuthController>();
    final game = context.watch<GameController>();

    final name = (auth.name ?? '').trim();
    final hello = s.isAr ? "أهلاً" : "Hi";
    final displayName = name.isEmpty ? (auth.email ?? '') : name;

    final totalStars = game.stars;
    final totalScore = game.score;
    final totalPossible = game.scorePossible;

    final progressValue =
    totalPossible == 0 ? 0.0 : (totalScore / totalPossible).clamp(0.0, 1.0);

    final productionUnlocked =
        game.stages.isNotEmpty && game.unlockedStageIndex >= game.stages.length - 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FF),
      appBar: AppBar(
        title: Text(s.isAr ? "الرئيسية" : "Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: s.t('language'),
            onPressed: () => context.read<LocaleController>().toggle(),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: s.t('reports'),
            onPressed: () async {
              await context.read<ReportsController>().load();
              if (!context.mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: s.t('logout'),
            onPressed: () async {
              await context.read<AuthController>().logout();

              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                    (route) => false,
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            _TopHeader(
              title: "$hello $displayName 👋",
              subtitle: s.isAr
                  ? "جاهزة نكمل مراحل الإنفوجرافيك؟"
                  : "Ready to continue the infographic stages?",
              stars: totalStars,
              progressText: "$totalScore/${totalPossible == 0 ? 0 : totalPossible}",
              progressValue: progressValue,
              isAr: s.isAr,
            ),
            const SizedBox(height: 16),

            Text(
              s.isAr ? "المسار التعليمي" : "Learning Path",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),

            if (game.stages.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Center(
                  child: Text(
                    s.isAr ? "جاري تحميل المراحل..." : "Loading stages...",
                  ),
                ),
              ),

            ...List.generate(game.stages.length, (i) {
              final st = game.stages[i];
              final locked = i > game.unlockedStageIndex;

              final title = s.isAr ? st.titleAr : st.titleEn;
              final subtitle = s.isAr ? st.introAr : st.introEn;

              final stageStars = (i < game.unlockedStageIndex) ? 3 : 0;

              final accent = _accentForIndex(i);

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _StageCard(
                  title: title,
                  subtitle: subtitle,
                  accent: accent,
                  locked: locked,
                  stars: stageStars,
                  isAr: s.isAr,
                  onTap: locked
                      ? null
                      : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StageIntroScreen(),
                      ),
                    );
                  },
                ),
              );
            }),

            const SizedBox(height: 6),

            Text(
              s.isAr ? "التطبيق العملي" : "Practical Application",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),

            _StageCard(
              title: s.isAr ? "إنتاج انفوجرافيك" : "Produce Infographic",
              subtitle: productionUnlocked
                  ? (s.isAr
                  ? "شاهدي فيديو الشرح على SharePoint"
                  : "Watch the tutorial video on SharePoint")
                  : (s.isAr
                  ? "أكملي المراحل الأربعة أولاً لفتح هذا الجزء"
                  : "Complete all 4 stages first to unlock this part"),
              accent: const Color(0xFFE11D48),
              locked: !productionUnlocked,
              stars: productionUnlocked ? 3 : 0,
              isAr: s.isAr,
              onTap: !productionUnlocked
                  ? null
                  : () async {
                final Uri pdfUrl = Uri.parse(
                  'https://alexuuni-my.sharepoint.com/:v:/g/personal/linaibrahim_alexu_edu_eg/IQAsrkgs4EmATIdmm-sCWZCRAYIi-492wACP9WHdDLKBjLE?e=URIOHb&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifSwicGxheWJhY2tPcHRpb25zIjp7InN0YXJ0VGltZUluU2Vjb25kcyI6MjYuMTd9fQ%3D%3D'
                  ,    );
                if (!await launchUrl(pdfUrl, mode: LaunchMode.externalApplication)) {
                  throw 'تعذر فتح الملف';
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _accentForIndex(int i) {
    const accents = [
      Color(0xFFFF8A00),
      Color(0xFF22C55E),
      Color(0xFF3B82F6),
      Color(0xFF8B5CF6),
    ];
    return accents[i % accents.length];
  }
}

class _TopHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final int stars;
  final String progressText;
  final double progressValue;
  final bool isAr;

  const _TopHeader({
    required this.title,
    required this.subtitle,
    required this.stars,
    required this.progressText,
    required this.progressValue,
    required this.isAr,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D47A1), Color(0xFF1976D2), Color(0xFF64B5F6)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment:
              isAr ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment:
                  isAr ? MainAxisAlignment.end : MainAxisAlignment.start,
                  children: [
                    _Pill(
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "$stars",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    _Pill(
                      child: Text(
                        progressText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ProgressRing(value: progressValue),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final Widget child;
  const _Pill({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),
      child: child,
    );
  }
}

class _StageCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color accent;
  final bool locked;
  final int stars;
  final bool isAr;
  final VoidCallback? onTap;

  const _StageCard({
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.locked,
    required this.stars,
    required this.isAr,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = locked ? Colors.grey.shade200 : Colors.white;

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: locked ? Colors.grey.shade300 : accent.withOpacity(0.25),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 54,
              width: 54,
              decoration: BoxDecoration(
                color: locked ? Colors.grey.shade300 : accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                locked ? Icons.lock_rounded : Icons.play_arrow_rounded,
                color: locked ? Colors.grey.shade700 : accent,
                size: 30,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                isAr ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: locked
                          ? Colors.grey.shade700
                          : const Color(0xFF0D47A1),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: isAr ? TextAlign.right : TextAlign.left,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Colors.black.withOpacity(0.65),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            if (!locked)
              Row(
                children: List.generate(
                  3,
                      (i) => Icon(
                    i < stars
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: Colors.amber,
                    size: 20,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
