class EmotionResult {
  final String label; // سعيد/حزين/محايد/متفاجئ/غير منتبه
  final double confidence; // 0..1
  final Map<String, double> signals; // smile/eyes/attention

  const EmotionResult({
    required this.label,
    required this.confidence,
    required this.signals,
  });
}