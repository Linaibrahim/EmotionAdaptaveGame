import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.dart';
import '../models/difficulty.dart';
import '../models/question.dart';
import '../models/stage.dart';
import '../services/emotion_camera_service.dart';
import '../services/emotion_heuristic.dart';
import '../state/game_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/game_scaffold.dart';
import '../widgets/level_change_banner.dart';
import '../widgets/primary_button.dart';
import '../widgets/progress_ring.dart';
import 'home_screen.dart';

class StagePlayScreen extends StatefulWidget {
  final Stage stage;
  const StagePlayScreen({super.key, required this.stage});

  @override
  State<StagePlayScreen> createState() => _StagePlayScreenState();
}

class _StagePlayScreenState extends State<StagePlayScreen> {
  int? selectedIndex;
  List<bool>? tfUser;
  bool analyzing = false;
  bool showBanner = false;
  String bannerText = '';
  Color bannerColor = Colors.black;

  DifficultyTheme _t(Difficulty d) => switch (d) {
    Difficulty.easy => DifficultyTheme.easy,
    Difficulty.medium => DifficultyTheme.medium,
    Difficulty.hard => DifficultyTheme.hard,
    Difficulty.expert => DifficultyTheme.expert,
  };

  Future<void> _afterAnswer({
    required bool correct,
    required Difficulty before,
    required Difficulty after,
    required int emotionCode,
  }) async {
    final s = StringsScope.of(context);

    final emotionLabel = s.isAr
        ? EmotionHeuristic.labelAr(emotionCode)
        : EmotionHeuristic.labelEn(emotionCode);

    if (after.index != before.index) {
      bannerText = after.index > before.index
          ? (s.isAr ? "تم رفع المستوى 🔥" : "Level Up 🔥")
          : (s.isAr ? "تم تخفيف المستوى 💛" : "Level Down 💛");
      bannerColor = after.index > before.index ? Colors.green : Colors.orange;

      if (mounted) {
        setState(() => showBanner = true);
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) setState(() => showBanner = false);
        });
      }
    }

    await showDialog(
      context: context,
      builder: (_) {
        String msg =
            "${s.isAr ? "الانفعال" : "Emotion"}: $emotionLabel ($emotionCode)\n";
        if (after.index > before.index) {
          msg += s.isAr
              ? "🔥 تم التصعيب إلى ${after.labelAr()}"
              : "🔥 Level up to ${after.labelEn()}";
        } else if (after.index < before.index) {
          msg += s.isAr
              ? "💛 تم التسهيل إلى ${after.labelAr()}"
              : "💛 Level down to ${after.labelEn()}";
        } else {
          msg += s.isAr ? "✅ نفس المستوى" : "✅ Same level";
        }

        msg +=
        "\n\n${correct ? (s.isAr ? "إجابة صحيحة ✅" : "Correct ✅") : (s.isAr ? "إجابة خاطئة ❌" : "Wrong ❌")}";

        return AlertDialog(
          title: Text(s.isAr ? "تحليل المشاعر" : "Emotion Analysis"),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(s.isAr ? "متابعة" : "Continue"),
            ),
          ],
        );
      },
    );
  }

  Future<void> _handleMcqTap(int i) async {
    if (analyzing || selectedIndex != null) return;

    final game = context.read<GameController>();
    final before = game.difficulty;

    setState(() {
      selectedIndex = i;
      analyzing = true;
    });

    final correct = i == game.currentVariant.correctIndex;

    final perm = await Permission.camera.request();
    int code = 3;
    if (perm.isGranted) {
      code = await EmotionCameraService().captureAndAnalyzeCode() ?? 3;
    }

    await game.applyEmotionCode(code);
    final after = game.difficulty;
    await game.answerMcq(i);

    final didCompleteStage = game.didCompleteStage;

    if (!mounted) return;
    await _afterAnswer(
      correct: correct,
      before: before,
      after: after,
      emotionCode: code,
    );

    if (!mounted) return;

    if (didCompleteStage) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false,
      );
      return;
    }

    setState(() {
      selectedIndex = null;
      analyzing = false;
    });
  }

  Future<void> _handleTrueFalseSubmit() async {
    if (analyzing || tfUser == null) return;

    final game = context.read<GameController>();
    final answers = game.currentVariant.answers;

    bool correct = true;
    for (int i = 0; i < answers.length; i++) {
      if (tfUser![i] != answers[i]) {
        correct = false;
        break;
      }
    }

    final before = game.difficulty;
    setState(() => analyzing = true);

    final perm = await Permission.camera.request();
    int code = 3;
    if (perm.isGranted) {
      code = await EmotionCameraService().captureAndAnalyzeCode() ?? 3;
    }

    await game.applyEmotionCode(code);
    final after = game.difficulty;

    await game.answerMcq(correct ? game.currentVariant.correctIndex : 999);

    final didCompleteStage = game.didCompleteStage;

    if (!mounted) return;
    await _afterAnswer(
      correct: correct,
      before: before,
      after: after,
      emotionCode: code,
    );

    if (!mounted) return;

    if (didCompleteStage) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false,
      );
      return;
    }

    setState(() {
      tfUser = null;
      analyzing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    final game = context.watch<GameController>();
    final v = game.currentVariant;
    final th = _t(game.difficulty);
    final accent = StageAccent.of(game.activeStage?.id ?? widget.stage.id);

    final prompt = s.isAr ? v.promptAr : v.promptEn;

    return GameScaffold(
      theme: th,
      stageAccent: accent,
      title:
      "${s.isAr ? "اللعبة" : "Game"} — ${s.isAr ? game.difficulty.labelAr() : game.difficulty.labelEn()}",
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  ProgressRing(
                    value: game.questions.isEmpty
                        ? 0
                        : ((game.qIndex + 1) / game.questions.length),
                    size: 68,
                  ),
                  _chip(
                    th,
                    "${s.isAr ? "النتيجة" : "Score"}: ${game.score}",
                  ),
                  _chip(
                    th,
                    "${s.isAr ? "المستوى" : "Level"}: ${s.isAr ? game.difficulty.labelAr() : game.difficulty.labelEn()}",
                  ),
                  _chip(
                    th,
                    "${game.qIndex + 1}/${game.questions.length}",
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 16,
                      offset: const Offset(0, 10),
                    ),
                  ],
                  border: Border.all(color: accent.accent.withOpacity(0.25)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 8,
                      height: 48,
                      decoration: BoxDecoration(
                        color: accent.accent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        prompt,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          height: 1.35,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(accent.icon, color: accent.accent),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: v.type == QuestionType.mcq
                    ? _mcq(v, th, s, accent)
                    : _tf(v, th, s, accent),
              ),
              if (analyzing) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      s.isAr ? "جارٍ التحليل..." : "Analyzing...",
                      style: TextStyle(color: th.textOnBg),
                    ),
                  ],
                ),
              ],
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: LevelChangeBanner(
              visible: showBanner,
              text: bannerText,
              color: bannerColor,
              textColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(DifficultyTheme th, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: th.glass,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.20)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: th.textOnBg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _mcq(
      QuestionVariant v,
      DifficultyTheme th,
      Strings s,
      StageAccent accent,
      ) {
    final options = s.isAr ? v.optionsAr : v.optionsEn;

    if (context.read<GameController>().difficulty == Difficulty.easy) {
      return ListView.separated(
        itemCount: options.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) =>
            _option(th, accent, options[i], i, v.correctIndex),
      );
    }

    return GridView.builder(
      itemCount: options.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.35,
      ),
      itemBuilder: (_, i) => _option(th, accent, options[i], i, v.correctIndex),
    );
  }

  Widget _option(
      DifficultyTheme th,
      StageAccent accent,
      String text,
      int i,
      int correctIndex,
      ) {
    final selected = selectedIndex == i;
    final isCorrect = i == correctIndex;

    Color bg = Colors.white.withOpacity(0.92);
    if (selectedIndex != null) {
      if (selected && isCorrect) bg = Colors.green.withOpacity(0.20);
      if (selected && !isCorrect) bg = Colors.red.withOpacity(0.20);
      if (!selected && isCorrect) bg = Colors.green.withOpacity(0.10);
    }

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => _handleMcqTap(i),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: selected
                ? th.primary.withOpacity(0.55)
                : Colors.white.withOpacity(0.22),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 44,
              decoration: BoxDecoration(
                color: accent.accent,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style:
                const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
            if (selectedIndex != null && isCorrect)
              const Icon(Icons.check_circle, color: Colors.green),
            if (selectedIndex != null && selected && !isCorrect)
              const Icon(Icons.cancel, color: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _tf(
      QuestionVariant v,
      DifficultyTheme th,
      Strings s,
      StageAccent accent,
      ) {
    final statements = s.isAr ? v.statementsAr : v.statementsEn;
    tfUser ??= List<bool>.filled(statements.length, true);

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemCount: statements.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.accent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      statements[i],
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(
                        value: true,
                        label: Text(s.isAr ? "صح" : "True"),
                      ),
                      ButtonSegment(
                        value: false,
                        label: Text(s.isAr ? "غلط" : "False"),
                      ),
                    ],
                    selected: {tfUser![i]},
                    onSelectionChanged: analyzing
                        ? null
                        : (sel) => setState(() => tfUser![i] = sel.first),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          text: s.isAr ? "إرسال" : "Submit",
          color: th.primary,
          onPressed: analyzing ? null : _handleTrueFalseSubmit,
        ),
      ],
    );
  }
}