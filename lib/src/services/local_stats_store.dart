import 'package:shared_preferences/shared_preferences.dart';

class LocalStatsStore {
  late SharedPreferences _prefs;
  final ready = Future<void>.value();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static const _kAttempts = 'attempts';
  static const _kCompletedStages = 'completedStages';
  static const _kE1 = 'e1';
  static const _kE2 = 'e2';
  static const _kE3 = 'e3';
  static const _kE4 = 'e4';

  int getAttempts() => _prefs.getInt(_kAttempts) ?? 0;

  int getCompletedStages() => _prefs.getInt(_kCompletedStages) ?? 0;

  Map<int, int> getEmotionCounts() =>
      {
        1: _prefs.getInt(_kE1) ?? 0,
        2: _prefs.getInt(_kE2) ?? 0,
        3: _prefs.getInt(_kE3) ?? 0,
        4: _prefs.getInt(_kE4) ?? 0,
      };

  Future<void> incAttempts() async =>
      _prefs.setInt(_kAttempts, getAttempts() + 1);

  Future<void> incCompletedStages() async =>
      _prefs.setInt(_kCompletedStages, getCompletedStages() + 1);

  Future<void> addEmotionCode(int code) async {
    switch (code) {
      case 1:
        await _prefs.setInt(_kE1, (_prefs.getInt(_kE1) ?? 0) + 1);
        break;
      case 2:
        await _prefs.setInt(_kE2, (_prefs.getInt(_kE2) ?? 0) + 1);
        break;
      case 3:
        await _prefs.setInt(_kE3, (_prefs.getInt(_kE3) ?? 0) + 1);
        break;
      case 4:
        await _prefs.setInt(_kE4, (_prefs.getInt(_kE4) ?? 0) + 1);
        break;
    }
  }
}