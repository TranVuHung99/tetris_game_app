import 'package:flutter_test/flutter_test.dart';
import 'package:tetris_app/data/highscore_service.dart';
import 'dart:io';
import 'test_utils.dart';

void main() {
  late Directory testDirectory;

  setUp(() async {
    testDirectory = await initHiveForTests();
  });

  tearDown(() async {
    await cleanupHiveTestDirectory(testDirectory);
  });

  test('HighscoreService saves and retrieves highscore', () async {
    final highscoreService = HighscoreService();
    await highscoreService.saveHighscore(100);
    final highscore = await highscoreService.getHighscore();
    expect(highscore, 100);
  });
}
