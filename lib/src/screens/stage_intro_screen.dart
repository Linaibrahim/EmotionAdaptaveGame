import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.dart';
import '../models/difficulty.dart';
import '../state/game_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/game_scaffold.dart';
import '../widgets/primary_button.dart';
import 'stage_play_screen.dart';

class StageIntroScreen extends StatelessWidget {
  const StageIntroScreen({super.key});

  DifficultyTheme _t(Difficulty d) => switch (d) {
    Difficulty.easy => DifficultyTheme.easy,
    Difficulty.medium => DifficultyTheme.medium,
    Difficulty.hard => DifficultyTheme.hard,
    Difficulty.expert => DifficultyTheme.expert,
  };

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    final game = context.watch<GameController>();
    final st = game.activeStage!;

    final th = _t(game.difficulty);
    final accent = StageAccent.of(st.id);

    final title = s.isAr ? st.titleAr : st.titleEn;
    final points = s.isAr ? st.keyPointsAr : st.keyPointsEn;

    return GameScaffold(
      theme: th,
      stageAccent: accent,
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.t('key_points'),
            style: TextStyle(
              color: th.textOnBg,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          ...points.map(
                (p) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: accent.accent.withOpacity(0.25)),
              ),
              child: Row(
                children: [
                  Icon(accent.icon, size: 18, color: accent.accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      p,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: th.glass,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.20)),
            ),
            child: Text(
              s.isAr
                  ? "المستوى الحالي: ${game.difficulty.labelAr()}"
                  : "Current level: ${game.difficulty.labelEn()}",
              style: TextStyle(
                color: th.textOnBg.withOpacity(0.98),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 10),
          PrimaryButton(
            text: s.t('start_game'),
            color: accent.accent,
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => StagePlayScreen(stage: st)),
            ),
          ),
        ],
      ),
    );
  }
}