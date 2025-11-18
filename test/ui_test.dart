import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:tetris_app/main.dart';
import 'package:tetris_app/ui/main_control_button.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    Hive.init('test');
  });

  testWidgets('GameScreen has a title and a start button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await tester.pumpAndSettle();

    expect(find.text('Tetris'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);
    expect(find.byType(MainControlButton), findsOneWidget);
    expect(find.text('Start game'), findsOneWidget);
  });
}
