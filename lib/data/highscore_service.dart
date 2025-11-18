import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

final highscoreServiceProvider = Provider((ref) => HighscoreService());

class HighscoreService {
  static const String _boxName = 'highscores';
  static const String _highscoreKey = 'highscore';

  Future<Box> _openBox() async {
    return await Hive.openBox(_boxName);
  }

  Future<int> getHighscore() async {
    final box = await _openBox();
    return box.get(_highscoreKey, defaultValue: 0);
  }

  Future<void> saveHighscore(int score) async {
    final box = await _openBox();
    final currentHighscore = await getHighscore();
    if (score > currentHighscore) {
      await box.put(_highscoreKey, score);
    }
  }
}
