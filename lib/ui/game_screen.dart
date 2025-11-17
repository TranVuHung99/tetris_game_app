import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/game/game_controller.dart';
import 'package:tetris_app/ui/controls_widget.dart';
import 'package:tetris_app/ui/game_board_widget.dart';

class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider);
    final gameController = ref.read(gameControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tetris'),
      ),
      body: Column(
        children: [
          Expanded(
            child: GameBoardWidget(),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Score: ${game.score}'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ControlsWidget(),
          ),
          ElevatedButton(
            onPressed: gameController.startGame,
            child: const Text('Start Game'),
          )
        ],
      ),
    );
  }
}
