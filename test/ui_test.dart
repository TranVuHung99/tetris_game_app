import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tetris_app/main.dart';

void main() {
  testWidgets('GameScreen has a title and a start button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('Tetris'), findsOneWidget);
    expect(find.text('Start Game'), findsOneWidget);
  });
}
