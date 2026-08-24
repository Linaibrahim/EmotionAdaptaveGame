import 'package:flutter/foundation.dart';

import '../i18n/strings.dart';
import '../models/report_event.dart';
import '../services/progress_repository.dart';

class ReportsController extends ChangeNotifier {
  final ProgressRepository _repo;

  ReportsController(this._repo);

  bool loading = false;
  List<ReportEvent> events = [];

  Future<void> load() async {
    loading = true;
    notifyListeners();
    try {
      events = await _repo.loadRecentEvents(limit: 200);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => load();

  String lastEmotionLabel(Strings s) {
    if (events.isEmpty) return s.isAr ? "لا يوجد" : "None";
    final code = events.first.emotionCode;
    return _emotionName(code, s);
  }

  String _emotionName(int code, Strings s) {
    // 1 سعيد 2 حزين 3 ملل 4 متفاجئ
    if (s.isAr) {
      switch (code) {
        case 1:
          return "سعيد";
        case 2:
          return "حزين";
        case 3:
          return "ملل";
        case 4:
          return "متفاجئ";
        default:
          return "غير معروف";
      }
    } else {
      switch (code) {
        case 1:
          return "Happy";
        case 2:
          return "Sad";
        case 3:
          return "Bored";
        case 4:
          return "Surprised";
        default:
          return "Unknown";
      }
    }
  }

  // توزيع الانفعالات (لـ charts لو حبيتي)
  Map<int, int> emotionCounts() {
    final m = <int, int>{};
    for (final e in events) {
      m[e.emotionCode] = (m[e.emotionCode] ?? 0) + 1;
    }
    return m;
  }
}