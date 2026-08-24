// enum Difficulty { easy, medium, hard, expert }
//
// extension DifficultyX on Difficulty {
//   String labelAr() => switch (this) {
//         Difficulty.easy => "مبتدئ",
//         Difficulty.medium => "متوسط",
//         Difficulty.hard => "متقدم",
//         Difficulty.expert => "متقدم جدًا",
//       };
//
//   String labelEn() => switch (this) {
//         Difficulty.easy => "Beginner",
//         Difficulty.medium => "Intermediate",
//         Difficulty.hard => "Advanced",
//         Difficulty.expert => "Expert",
//       };
//
//   int points() => switch (this) {
//         Difficulty.easy => 10,
//         Difficulty.medium => 20,
//         Difficulty.hard => 35,
//         Difficulty.expert => 55,
//       };
// }

//}
enum Difficulty { easy, medium, hard, expert }


extension DifficultyX on Difficulty {
  int get indexValue {
    switch (this) {
      case Difficulty.easy:
        return 0;
      case Difficulty.medium:
        return 1;
      case Difficulty.hard:
        return 2;
      case Difficulty.expert:
        return 3;
    }
  }


  Difficulty next() {
    switch (this) {
      case Difficulty.easy:
        return Difficulty.medium;
      case Difficulty.medium:
        return Difficulty.hard;
      case Difficulty.hard:
        return Difficulty.expert;
      case Difficulty.expert:
        return Difficulty.expert;
    }
  }


  Difficulty prev() {
    switch (this) {
      case Difficulty.easy:
        return Difficulty.easy;
      case Difficulty.medium:
        return Difficulty.easy;
      case Difficulty.hard:
        return Difficulty.medium;
      case Difficulty.expert:
        return Difficulty.hard;
    }
  }


  String labelAr() {
    switch (this) {
      case Difficulty.easy:
        return "مبتدئ";
      case Difficulty.medium:
        return "متوسط";
      case Difficulty.hard:
        return "متقدم";
      case Difficulty.expert:
        return "متقدم جدًا";
    }
  }


  String labelEn() {
    switch (this) {
      case Difficulty.easy:
        return "Beginner";
      case Difficulty.medium:
        return "Intermediate";
      case Difficulty.hard:
        return "Advanced";
      case Difficulty.expert:
        return "Expert";
    }
  }
}
