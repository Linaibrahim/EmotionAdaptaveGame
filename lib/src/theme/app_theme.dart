import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData base() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
      scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF3F4F6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
    );
  }
}

/// Difficulty colors (ORANGE / GREEN / BLUE / PURPLE-RED)
class DifficultyTheme {
  final String nameAr, nameEn;
  final LinearGradient bg;
  final Color primary;
  final Color textOnBg;
  final Color glass; // translucent chip bg

  const DifficultyTheme({
    required this.nameAr,
    required this.nameEn,
    required this.bg,
    required this.primary,
    required this.textOnBg,
    required this.glass,
  });

  static const easy = DifficultyTheme(
    nameAr: "مبتدئ",
    nameEn: "Beginner",
    bg: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFFF6A00), // strong orange
        Color(0xFFFFB347),
        Color(0xFFFFF1D6),
      ],
    ),
    primary: Color(0xFFF97316),
    textOnBg: Color(0xFF111827),
    glass: Color(0x33FFFFFF),
  );

  static const medium = DifficultyTheme(
    nameAr: "متوسط",
    nameEn: "Intermediate",
    bg: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF00B09B),
        Color(0xFF96C93D),
        Color(0xFFEFFFF6),
      ],
    ),
    primary: Color(0xFF16A34A),
    textOnBg: Color(0xFF08120D),
    glass: Color(0x2EFFFFFF),
  );

  static const hard = DifficultyTheme(
    nameAr: "متقدم",
    nameEn: "Advanced",
    bg: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF0F4CFF),
        Color(0xFF2D9CDB),
        Color(0xFFE8F2FF),
      ],
    ),
    primary: Color(0xFF2563EB),
    textOnBg: Colors.white,
    glass: Color(0x26FFFFFF),
  );

  static const expert = DifficultyTheme(
    nameAr: "متقدم جدًا",
    nameEn: "Expert",
    bg: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF8E2DE2),
        Color(0xFF4A00E0),
        Color(0xFF12002B),
      ],
    ),
    primary: Color(0xFFEF4444),
    textOnBg: Colors.white,
    glass: Color(0x22FFFFFF),
  );
}

/// Stage accent (different for Definition/Importance/Advantages/Tools)
class StageAccent {
  final Color accent;
  final IconData icon;
  const StageAccent(this.accent, this.icon);

  static StageAccent of(String stageId) {
    switch (stageId) {
      case 's1': // Definition
        return const StageAccent(Color(0xFFFFC107), Icons.lightbulb_rounded);
      case 's2': // Importance
        return const StageAccent(Color(0xFF22C55E), Icons.star_rounded);
      case 's3': // Advantages
        return const StageAccent(Color(0xFF06B6D4), Icons.auto_graph_rounded);
      case 's4': // Tools
        return const StageAccent(Color(0xFFA855F7), Icons.handyman_rounded);
      default:
        return const StageAccent(Color(0xFF2563EB), Icons.school_rounded);
    }
  }
}
