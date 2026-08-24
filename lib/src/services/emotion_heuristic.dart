class EmotionHeuristic {
  /// 1 Happy, 2 Sad, 3 Bored, 4 Surprised
  static int classify({
    required double? smiling,
    required double? leftEyeOpen,
    required double? rightEyeOpen,
    required double attention,
  }) {
    final s = (smiling ?? 0.0).clamp(0.0, 1.0);
    final l = (leftEyeOpen ?? 0.0).clamp(0.0, 1.0);
    final r = (rightEyeOpen ?? 0.0).clamp(0.0, 1.0);
    final eyes = ((l + r) / 2).clamp(0.0, 1.0);

    if (attention < 0.45 && s < 0.35) return 3;
    if (s >= 0.65) return 1;
    if (eyes >= 0.80 && s < 0.35) return 4;
    if (s <= 0.15 && eyes <= 0.45) return 2;
    return attention < 0.6 ? 3 : 4;
  }

  static String labelAr(int code) => switch (code) {
        1 => "سعيد",
        2 => "حزين",
        3 => "ملل",
        4 => "متفاجئ",
        _ => "—",
      };

  static String labelEn(int code) => switch (code) {
        1 => "Happy",
        2 => "Sad",
        3 => "Bored",
        4 => "Surprised",
        _ => "—",
      };
}
