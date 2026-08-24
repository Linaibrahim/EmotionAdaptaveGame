import '../models/difficulty.dart';

import '../models/difficulty.dart';

class AdaptiveEngine {
  Difficulty current;
  AdaptiveEngine({required this.current});

  /// emotionCode:
  /// 1 happy -> harder
  /// 2 sad -> easier
  /// 3 bored -> harder
  /// 4 surprised -> easier
  Difficulty nextDifficulty({required int emotionCode, required bool correct}) {
    // If wrong answer, we allow easing when sad/surprised and keep when happy/bored.
    final wantHarder = (emotionCode == 1 || emotionCode == 3);
    final wantEasier = (emotionCode == 2 || emotionCode == 4);

    Difficulty next = current;

    if (wantHarder) {
      next = current.next();
    } else if (wantEasier) {
      next = current.prev();
    }

    // If correct and happy/bored, extra push (optional)
    if (correct && wantHarder) {
      next = next;
    }

    current = next;
    return next;
  }
}
