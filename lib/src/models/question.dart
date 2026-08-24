import 'difficulty.dart';

// enum QuestionType { mcq, trueFalseGroup }
//
// class QuestionVariant {
//   final QuestionType type;
//   final String prompt; // "AR|||EN"
//   final List<String>? options; // ["AR|||EN", ...]
//   final int? correctIndex;
//
//   final List<String>? statements; // for TF group
//   final List<bool>? answers;
//
//   const QuestionVariant.mcq({
//     required this.prompt,
//     required this.options,
//     required this.correctIndex,
//   })  : type = QuestionType.mcq,
//         statements = null,
//         answers = null;
//

//
// class Question {
//   final String id;
//   final Map<Difficulty, QuestionVariant> variants;
//   const Question({required this.id, required this.variants});
//   QuestionVariant variant(Difficulty d) => variants[d]!;
// }
import 'difficulty.dart';


enum QuestionType { mcq, trueFalseGroup }


class Question {
  final String id;
  final Map<Difficulty, QuestionVariant> variants;


  const Question({
    required this.id,
    required this.variants,
  });


  QuestionVariant variantFor(Difficulty d) => variants[d] ?? variants[Difficulty.easy]!;
}


class QuestionVariant {
  final QuestionType type;


  // Prompt bilingual
  final String promptAr;
  final String promptEn;


  // MCQ bilingual options
  final List<String> optionsAr;
  final List<String> optionsEn;
  final int correctIndex; // ✅ رقم الاختيار الصحيح (index)


  // True/False group bilingual
  final List<String> statementsAr;
  final List<String> statementsEn;
  final List<bool> answers;


  const QuestionVariant._({
    required this.type,
    required this.promptAr,
    required this.promptEn,
    this.optionsAr = const [],
    this.optionsEn = const [],
    this.correctIndex = 0,
    this.statementsAr = const [],
    this.statementsEn = const [],
    this.answers = const [],
  });


  factory QuestionVariant.mcq({
    required String promptAr,
    required String promptEn,
    required List<String> optionsAr,
    required List<String> optionsEn,
    required int correctIndex,
  }) {
    return QuestionVariant._(
      type: QuestionType.mcq,
      promptAr: promptAr,
      promptEn: promptEn,
      optionsAr: optionsAr,
      optionsEn: optionsEn,
      correctIndex: correctIndex,
    );
  }


  factory QuestionVariant.trueFalseGroup({
    required String promptAr,
    required String promptEn,
    required List<String> statementsAr,
    required List<String> statementsEn,
    required List<bool> answers,
  }) {
    return QuestionVariant._(
      type: QuestionType.trueFalseGroup,
      promptAr: promptAr,
      promptEn: promptEn,
      statementsAr: statementsAr,
      statementsEn: statementsEn,
      answers: answers,
    );

  }
}


