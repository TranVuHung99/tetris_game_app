import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

/// Initializes Hive for tests using a temporary directory and returns that
/// directory so the caller can clean it up in tearDown.
Future<Directory> initHiveForTests() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final directory = await Directory.systemTemp.createTemp('tetris_test');
  Hive.init(directory.path);
  return directory;
}

/// Closes Hive and deletes the provided temporary directory.
Future<void> cleanupHiveTestDirectory(Directory directory) async {
  try {
    await Hive.close();
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  } catch (_) {
    // Best-effort cleanup; ignore errors during teardown.
  }
}
