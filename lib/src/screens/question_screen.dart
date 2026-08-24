import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.dart';
import '../models/difficulty.dart'; // ✅ مهم علشان labelAr/labelEn
import '../models/question.dart';
import '../state/game_controller.dart';
import 'emotion_capture_screen.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  bool _busy = false;

  Future<int?> _captureEmotion(BuildContext context) async {
    return Navigator.push<int>(
      context,
      MaterialPageRoute(builder: (_) => const EmotionCaptureScreen()),
    );
  }

  Future<void> _handleAnswer(int pickedIndex) async {
    if (_busy) return;
    setState(() => _busy = true);

    try {
      // 1) افتح الكاميرا بعد السؤال
      final emotionCode = await _captureEmotion(context);

      // 2) طبّق التكيّف (لو null اعتبره 4)
      await context.read<GameController>().applyEmotionCode(emotionCode ?? 4);

      // 3) سجل الإجابة (بالـ index)
      await context.read<GameController>().answerMcq(pickedIndex);

      if (!mounted) return;
      setState(() {});
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameController>();
    final s = StringsScope.of(context);

    final v = game.currentVariant;
    final prompt = s.isAr ? v.promptAr : v.promptEn;

    return Directionality(
      textDirection: s.isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            s.isAr
                ? "السؤال ${game.qIndex + 1} / ${game.questions.length}"
                : "Question ${game.qIndex + 1} / ${game.questions.length}",
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // المستوى + النجوم
              Row(
                children: [
                  Expanded(
                    child: Text(
                      s.isAr
                          ? "المستوى: ${game.difficulty.labelAr()}"
                          : "Level: ${game.difficulty.labelEn()}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Text(
                    "⭐ ${game.stars}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Text(
                prompt,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 18),

              Expanded(child: _buildVariantBody(context, s, v)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVariantBody(BuildContext context, Strings s, QuestionVariant v) {
    switch (v.type) {
      case QuestionType.mcq:
        final options = s.isAr ? v.optionsAr : v.optionsEn;

        return ListView.builder(
          itemCount: options.length,
          itemBuilder: (_, i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
                onPressed: _busy ? null : () => _handleAnswer(i),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    options[i],
                    style: const TextStyle(fontSize: 16, height: 1.3),
                  ),
                ),
              ),
            );
          },
        );

      case QuestionType.trueFalseGroup:
        final statements = s.isAr ? v.statementsAr : v.statementsEn;

        return _TrueFalseGroup(
          statements: statements,
          answers: v.answers,
          busy: _busy,
          onSubmit: (allCorrect) async {
            // trick: لو صح نبعث correctIndex (0)، لو غلط نبعث رقم مستحيل
            await _handleAnswer(allCorrect ? v.correctIndex : 999);
          },
        );
    }
  }
}

class _TrueFalseGroup extends StatefulWidget {
  final List<String> statements;
  final List<bool> answers;
  final bool busy;
  final Future<void> Function(bool allCorrect) onSubmit;

  const _TrueFalseGroup({
    required this.statements,
    required this.answers,
    required this.busy,
    required this.onSubmit,
  });

  @override
  State<_TrueFalseGroup> createState() => _TrueFalseGroupState();
}

class _TrueFalseGroupState extends State<_TrueFalseGroup> {
  late List<bool?> picks;

  @override
  void initState() {
    super.initState();
    picks = List<bool?>.filled(widget.statements.length, null);
  }

  bool get canSubmit => picks.every((x) => x != null);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: widget.statements.length,
            itemBuilder: (_, i) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.statements[i], style: const TextStyle(fontSize: 16, height: 1.3)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: widget.busy ? null : () => setState(() => picks[i] = true),
                              child: Text(picks[i] == true ? "✅ True" : "True"),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: widget.busy ? null : () => setState(() => picks[i] = false),
                              child: Text(picks[i] == false ? "✅ False" : "False"),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: (!canSubmit || widget.busy)
                ? null
                : () async {
              final allCorrect = List.generate(widget.answers.length, (i) {
                return picks[i] == widget.answers[i];
              }).every((x) => x);
              await widget.onSubmit(allCorrect);
            },
            child: const Text("Submit"),
          ),
        ),
      ],
    );
  }
}