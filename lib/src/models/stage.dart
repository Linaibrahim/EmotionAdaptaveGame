import 'question.dart';

// class Stage {
//   final String id;
//   final String titleAr, titleEn;
//   final String introAr, introEn;
//   final List<String> keyPointsAr, keyPointsEn;
//   final List<Question> questions;
//
//   const Stage({
//     required this.id,
//     required this.titleAr,
//     required this.titleEn,
//     required this.introAr,
//     required this.introEn,
//     required this.keyPointsAr,
//     required this.keyPointsEn,
//     required this.questions,
//   });
// }
import 'question.dart';


class Stage {
  final String id;
  final String titleAr;
  final String titleEn;
  final String introAr;
  final String introEn;
  final List<String> keyPointsAr;
  final List<String> keyPointsEn;
  final List<Question> questions;


  const Stage({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.introAr,
    required this.introEn,
    required this.keyPointsAr,
    required this.keyPointsEn,
    required this.questions,
  });
}
