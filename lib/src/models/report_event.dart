class ReportEvent {
  final String id;
  final String stageId;
  final int questionIndex;
  final bool correct;
  final int emotionCode; // 1..4
  final int beforeDifficulty;
  final int afterDifficulty;

  final int scoreTotal;
  final int scorePossible;
  final DateTime createdAt;

  const ReportEvent({
    required this.id,
    required this.stageId,
    required this.questionIndex,
    required this.correct,
    required this.emotionCode,
    required this.beforeDifficulty,
    required this.afterDifficulty,
    required this.scoreTotal,
    required this.scorePossible,
    required this.createdAt,
  });

  static ReportEvent fromMap(String id, Map<String, dynamic> m) {
    final created = m['createdAt'];
    final ts = created is DateTime ? created : DateTime.now();

    return ReportEvent(
      id: id,
      stageId: (m['stageId'] ?? '') as String,
     // questionId: (m['questionId'] ?? '') as String,
      questionIndex: (m['questionIndex'] ?? 0) as int,
      correct: (m['correct'] ?? false) as bool,
      emotionCode: (m['emotionCode'] ?? 3) as int,
      beforeDifficulty: (m['beforeDifficulty'] ?? 0) as int,
      afterDifficulty: (m['afterDifficulty'] ?? 0) as int,
     // scoreDelta: (m['scoreDelta'] ?? 0) as int,
      scoreTotal: (m['scoreTotal'] ?? 0) as int,
      scorePossible: (m['scorePossible'] ?? 0) as int,
      createdAt: ts,
    );
  }
}
