class UserProgress {

  final int stageIndex;
  final int questionIndex;
  final int difficultyIndex;
  final int stars;

  const UserProgress({

    required this.stageIndex,
    required this.questionIndex,
    required this.difficultyIndex,
    required this.stars,

  });

  factory UserProgress.empty() {

    return const UserProgress(
      stageIndex: 0,
      questionIndex: 0,
      difficultyIndex: 0,
      stars: 0,
    );
  }

  Map<String, dynamic> toMap() {

    return {

      'stageIndex': stageIndex,
      'questionIndex': questionIndex,
      'difficultyIndex': difficultyIndex,
      'stars': stars,

    };
  }

  factory UserProgress.fromMap(Map<String, dynamic> map) {

    return UserProgress(

      stageIndex: map['stageIndex'] ?? 0,
      questionIndex: map['questionIndex'] ?? 0,
      difficultyIndex: map['difficultyIndex'] ?? 0,
      stars: map['stars'] ?? 0,

    );
  }
}