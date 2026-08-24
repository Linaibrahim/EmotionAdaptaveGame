import 'package:flutter/foundation.dart';

import '../data/stage_questions.dart';
import '../models/difficulty.dart';
import '../models/question.dart';
import '../models/stage.dart';
import '../models/user_progress.dart';
import '../services/local_stats_store.dart';
import '../services/progress_repository.dart';

class GameController extends ChangeNotifier {
  final LocalStatsStore statsStore;
  final ProgressRepository progressRepo;

  GameController(this.statsStore, this.progressRepo);

  // ---------------------------
  // STAGES
  // ---------------------------

  final List<Stage> _stages = [];
  List<Stage> get stages => _stages;

  int unlockedStageIndex = 0; // آخر مرحلة مفتوحة
  int _activeStageIndex = 0; // المرحلة الحالية
  int qIndex = 0; // رقم السؤال داخل المرحلة

  Stage? get activeStage => _stages.isEmpty ? null : _stages[_activeStageIndex];
  List<Question> get questions => activeStage?.questions ?? const [];

  // ---------------------------
  // DIFFICULTY
  // ---------------------------

  Difficulty difficulty = Difficulty.easy;

  // ---------------------------
  // STARS / SCORE (Reports)
  // ---------------------------

  int stars = 0;

  int score = 0; // مجموع النقاط
  int scorePossible = 0; // مجموع النقاط الممكنة

  int _stageScore = 0; // نقاط المرحلة الحالية
  int _stagePossible = 0; // نقاط المرحلة الحالية الممكنة

  int _lastEmotionCode = 0; // 1..4 - 0 = غير معروف

  // مهم: نعرف هل آخر إجابة أنهت مرحلة أم لا
  bool _didCompleteStage = false;
  bool get didCompleteStage => _didCompleteStage;

  // ---------------------------
  // CURRENT QUESTION
  // ---------------------------

  Question get currentQuestion => questions[qIndex];

  QuestionVariant get currentVariant => currentQuestion.variantFor(difficulty);

  // ---------------------------
  // LOAD STAGES
  // ---------------------------

  Future<void> loadStages() async {
    _stages
      ..clear()
      ..addAll(_buildStages());

    final p = await progressRepo.loadProgress();

    unlockedStageIndex = p.stageIndex;
    _activeStageIndex = p.stageIndex;
    qIndex = p.questionIndex;

    difficulty = Difficulty.values[
    p.difficultyIndex.clamp(0, Difficulty.values.length - 1)];
    stars = p.stars;

    // السكور يبدأ من 0 حسب منطقك الحالي
    score = 0;
    scorePossible = 0;
    _stageScore = 0;
    _stagePossible = 0;
    _didCompleteStage = false;

    notifyListeners();
  }

  // ---------------------------
  // STAGE LOGIC
  // ---------------------------

  bool isStageUnlocked(int index) => index <= unlockedStageIndex;

  Future<void> startStage(int index) async {
    if (!isStageUnlocked(index)) return;

    _activeStageIndex = index;
    qIndex = 0;
    _didCompleteStage = false;

    // reset stage counters
    _stageScore = 0;
    _stagePossible = 0;

    await _saveProgress();
    notifyListeners();
  }

  // ---------------------------
  // EMOTION ADAPTATION
  // ---------------------------

  /// 1 سعيد -> أصعب
  /// 2 حزين -> أسهل
  /// 3 ملل -> أصعب
  /// 4 متفاجئ -> أسهل
  Future<void> applyEmotionCode(int emotionCode) async {
    _lastEmotionCode = emotionCode;

    final wantHarder = emotionCode == 1 || emotionCode == 3;
    final wantEasier = emotionCode == 2 || emotionCode == 4;

    if (wantHarder) {
      difficulty = difficulty.next();
    } else if (wantEasier) {
      difficulty = difficulty.prev();
    }

    await _saveProgress();
    notifyListeners();
  }

  // ---------------------------
  // ANSWER (MCQ)
  // ---------------------------

  Future<void> answerMcq(int pickedIndex) async {
    final stage = activeStage;
    if (stage == null) return;

    _didCompleteStage = false;

    final v = currentVariant;

    final beforeDiff = difficulty.indexValue;
    final correct = pickedIndex == v.correctIndex;

    final possible = _pointsForDifficulty(difficulty);
    final delta = correct ? possible : 0;

    score += delta;
    scorePossible += possible;

    _stageScore += delta;
    _stagePossible += possible;

    if (correct) {
      stars += 1;
    }

    await progressRepo.logEvent(
      stageId: stage.id,
      questionId: currentQuestion.id,
      questionIndex: qIndex,
      correct: correct,
      emotionCode: _lastEmotionCode == 0 ? 4 : _lastEmotionCode,
      beforeDifficulty: beforeDiff,
      afterDifficulty: difficulty.indexValue,
      scoreDelta: delta,
      scoreTotal: score,
      scorePossible: scorePossible,
    );

    await next();
  }

  // ---------------------------
  // NEXT QUESTION
  // ---------------------------

  Future<void> next() async {
    qIndex++;

    if (qIndex >= questions.length) {
      await _completeStage();
    }

    await _saveProgress();
    notifyListeners();
  }

  // ---------------------------
  // COMPLETE STAGE
  // ---------------------------

  Future<void> _completeStage() async {
    final stage = activeStage;
    if (stage == null) return;

    // نجمة إضافية عند إنهاء المرحلة
    stars += 1;

    await progressRepo.saveStageCompletion(
      stageId: stage.id,
      stageScore: _stageScore,
      stagePossible: _stagePossible,
      stars: stars,
    );

    // افتح المرحلة التالية فقط
    if (_activeStageIndex == unlockedStageIndex &&
        unlockedStageIndex < _stages.length - 1) {
      unlockedStageIndex++;
    }

    // مهم:
    // بدل ما يروح مباشرة للمرحلة التالية داخل الشاشة،
    // نخلي الـ active stage = آخر مرحلة مفتوحة
    // بحيث عند الرجوع للـ Home تكون المرحلة التالية مفتوحة ومحفوظة
    _activeStageIndex = unlockedStageIndex;
    qIndex = 0;

    // reset stage counters
    _stageScore = 0;
    _stagePossible = 0;

    _didCompleteStage = true;
  }

  // ---------------------------
  // SAVE PROGRESS
  // ---------------------------

  Future<void> _saveProgress() async {
    final progress = UserProgress(
      stageIndex: _activeStageIndex,
      questionIndex: qIndex,
      difficultyIndex: difficulty.indexValue,
      stars: stars,
    );
    await progressRepo.saveProgress(progress);
  }

  // ---------------------------
  // POINTS SYSTEM
  // ---------------------------

  int _pointsForDifficulty(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return 10;
      case Difficulty.medium:
        return 15;
      case Difficulty.hard:
        return 20;
      case Difficulty.expert:
        return 25;
    }
  }

  // ---------------------------
  // BUILD STAGES
  // ---------------------------

  List<Stage> _buildStages() {
    return [
      Stage(
        id: "s1",
        titleAr: "تعريف الإنفوجرافيك",
        titleEn: "Infographic Definition",
        introAr:
        "الإنفوجرافيك تمثيل بصري للمعلومات يجمع النصوص والصور لتوصيل الفكرة بسرعة.",
        introEn:
        "An infographic is a visual representation combining text and images to deliver ideas quickly.",
        keyPointsAr: const ["تمثيل بصري", "يجمع نصوص وصور", "يوصل المعلومة بسرعة"],
        keyPointsEn: const [
          "Visual representation",
          "Combines text & images",
          "Delivers information quickly"
        ],
        questions: StageQuestions.s1(),
      ),
      Stage(
        id: "s2",
        titleAr: "أهمية الإنفوجرافيك",
        titleEn: "Importance of Infographics",
        introAr: "تظهر أهمية الإنفوجرافيك في تبسيط البيانات وجذب الانتباه.",
        introEn:
        "Infographics are important because they simplify data and attract attention.",
        keyPointsAr: const ["تبسيط البيانات", "جذب الانتباه", "دعم التعلم"],
        keyPointsEn: const [
          "Simplify data",
          "Attract attention",
          "Support learning"
        ],
        questions: StageQuestions.s2(),
      ),
      Stage(
        id: "s3",
        titleAr: "مزايا الإنفوجرافيك",
        titleEn: "Advantages of Infographics",
        introAr: "من مزاياه تلخيص المعلومات وزيادة التفاعل.",
        introEn:
        "Advantages include summarizing information and increasing engagement.",
        keyPointsAr: const ["تلخيص المعلومات", "زيادة التفاعل", "سرعة الفهم"],
        keyPointsEn: const [
          "Summarize information",
          "Increase engagement",
          "Faster understanding"
        ],
        questions: StageQuestions.s3(),
      ),
      Stage(
        id: "s4",
        titleAr: "أدوات التصميم",
        titleEn: "Design Tools",
        introAr:
        "توجد أدوات متعددة لتصميم الإنفوجرافيك مثل Canva وIllustrator.",
        introEn:
        "There are many tools to design infographics such as Canva and Illustrator.",
        keyPointsAr: const ["Canva", "Piktochart", "Illustrator", "PowerPoint"],
        keyPointsEn: const ["Canva", "Piktochart", "Illustrator", "PowerPoint"],
        questions: StageQuestions.s4(),
      ),
    ];
  }
}