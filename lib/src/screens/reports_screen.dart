import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.dart';
import '../models/report_event.dart';
import '../services/emotion_heuristic.dart';
import '../state/reports_controller.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    final r = context.watch<ReportsController>();

    final data = r.emotionCounts();
    final total = data.values.fold<int>(0, (a, b) => a + b);

    String emoLabel(int code) =>
        s.isAr ? EmotionHeuristic.labelAr(code) : EmotionHeuristic.labelEn(code);

    Color emoColor(int code) {
      switch (code) {
        case 1:
          return const Color(0xFF22C55E);
        case 2:
          return const Color(0xFF3B82F6);
        case 3:
          return const Color(0xFFF59E0B);
        case 4:
          return const Color(0xFFA855F7);
        default:
          return const Color(0xFF64748B);
      }
    }

    double pct(int code) {
      if (total == 0) return 0;
      return ((data[code] ?? 0) / total).clamp(0.0, 1.0);
    }

    final sections = <PieChartSectionData>[
      for (final code in [1, 2, 3, 4])
        if ((data[code] ?? 0) > 0)
          PieChartSectionData(
            value: (data[code] ?? 0).toDouble(),
            radius: 64,
            showTitle: false,
            color: emoColor(code),
          ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(s.t('reports'))),
      body: r.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeaderCard(
            title: s.isAr ? "لوحة تقارير المتعلم" : "Learner Reports Dashboard",
            subtitle: s.isAr
                ? "ملخص الانفعالات وسجل آخر الأحداث."
                : "Emotion summary and latest event log.",
          ),
          const SizedBox(height: 14),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.flag_rounded),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      s.isAr
                          ? "عدد الأحداث: ${r.events.length} • آخر انفعال: ${r.lastEmotionLabel(s)}"
                          : "Events: ${r.events.length} • Last emotion: ${r.lastEmotionLabel(s)}",
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.pie_chart_rounded),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s.isAr ? "توزيع المشاعر" : "Emotion Distribution",
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 240,
                    child: total == 0
                        ? Center(
                      child: Text(
                        s.isAr ? "لا توجد بيانات بعد" : "No data yet",
                      ),
                    )
                        : PieChart(
                      PieChartData(
                        sections: sections,
                        centerSpaceRadius: 48,
                        sectionsSpace: 3,
                        borderData: FlBorderData(show: false),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _LegendRow(
                    color: emoColor(1),
                    title: emoLabel(1),
                    value: "${data[1] ?? 0}",
                    percent: pct(1),
                  ),
                  const SizedBox(height: 10),
                  _LegendRow(
                    color: emoColor(2),
                    title: emoLabel(2),
                    value: "${data[2] ?? 0}",
                    percent: pct(2),
                  ),
                  const SizedBox(height: 10),
                  _LegendRow(
                    color: emoColor(3),
                    title: emoLabel(3),
                    value: "${data[3] ?? 0}",
                    percent: pct(3),
                  ),
                  const SizedBox(height: 10),
                  _LegendRow(
                    color: emoColor(4),
                    title: emoLabel(4),
                    value: "${data[4] ?? 0}",
                    percent: pct(4),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.isAr ? "آخر 20 حدث" : "Last 20 Events",
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (r.events.isEmpty)
                    Text(s.isAr ? "لا توجد أحداث بعد." : "No events yet.")
                  else
                    ...r.events.take(20).map(
                          (e) => _EventTile(
                        e: e,
                        emoLabel: emoLabel,
                        emoColor: emoColor,
                        s: s,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  final ReportEvent e;
  final String Function(int) emoLabel;
  final Color Function(int) emoColor;
  final Strings s;

  const _EventTile({
    required this.e,
    required this.emoLabel,
    required this.emoColor,
    required this.s,
  });

  String _diffLabel(int d) {
    if (s.isAr) {
      switch (d) {
        case 0:
          return "مبتدئ";
        case 1:
          return "متوسط";
        case 2:
          return "متقدم";
        default:
          return "متقدم جدًا";
      }
    } else {
      switch (d) {
        case 0:
          return "Beginner";
        case 1:
          return "Intermediate";
        case 2:
          return "Advanced";
        default:
          return "Expert";
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final up = e.afterDifficulty > e.beforeDifficulty;
    final down = e.afterDifficulty < e.beforeDifficulty;

    final tag = up
        ? (s.isAr ? "تصعيب" : "Level Up")
        : down
        ? (s.isAr ? "تسهيل" : "Level Down")
        : (s.isAr ? "ثبات" : "No change");

    final tagColor = up
        ? const Color(0xFF16A34A)
        : down
        ? const Color(0xFFF59E0B)
        : const Color(0xFF64748B);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 56,
            decoration: BoxDecoration(
              color: emoColor(e.emotionCode),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.isAr
                      ? "Stage ${e.stageId} • سؤال ${e.questionIndex + 1} • ${e.correct ? "صح ✅" : "غلط ❌"}"
                      : "Stage ${e.stageId} • Q ${e.questionIndex + 1} • ${e.correct ? "Correct ✅" : "Wrong ❌"}",
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Text(
                  s.isAr
                      ? "مشاعر: ${emoLabel(e.emotionCode)} • ${_diffLabel(e.beforeDifficulty)} → ${_diffLabel(e.afterDifficulty)} • ${e.scoreTotal}/${e.scorePossible}"
                      : "Emotion: ${emoLabel(e.emotionCode)} • ${_diffLabel(e.beforeDifficulty)} → ${_diffLabel(e.afterDifficulty)} • ${e.scoreTotal}/${e.scorePossible}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Colors.black54,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: tagColor.withOpacity(0.14),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: tagColor.withOpacity(0.35)),
            ),
            child: Text(
              tag,
              style: TextStyle(color: tagColor, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const _HeaderCard({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF111827),
            Color(0xFF1F2937),
            Color(0xFF0B1220),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.16),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.18)),
            ),
            child: const Icon(Icons.dashboard_rounded, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String title;
  final String value;
  final double percent;

  const _LegendRow({
    required this.color,
    required this.title,
    required this.value,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    final p = (percent * 100).clamp(0, 100).toStringAsFixed(0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w900),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
            const SizedBox(width: 8),
            Text(
              "$p%",
              style: const TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: percent.clamp(0.0, 1.0),
            minHeight: 9,
            backgroundColor: const Color(0xFFE5E7EB),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}