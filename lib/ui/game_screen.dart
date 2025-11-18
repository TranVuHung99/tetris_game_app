import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/data/highscore_service.dart';
import 'package:tetris_app/game/game_controller.dart';
import 'package:tetris_app/game/game_state.dart';
import 'package:tetris_app/ui/controls_widget.dart';
import 'package:tetris_app/ui/game_board_widget.dart';
import 'package:tetris_app/ui/main_control_button.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  late Future<int> _highscoreFuture;

  @override
  void initState() {
    super.initState();
    _highscoreFuture = ref.read(highscoreServiceProvider).getHighscore();
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    ref.listen(gameControllerProvider, (previous, next) {
      if (next.status == GameStatus.end) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return AlertDialog(
              title: const Text('Game Over'),
              content: Text('Your score: ${next.score}'),
              actions: [
                TextButton(
                  onPressed: () {
                    ref.read(gameControllerProvider.notifier).startGame();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Play Again'),
                ),
              ],
            );
          },
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tetris'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(gameControllerProvider.notifier).startGame();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GameBoardWidget(),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('Score: ${game.score}'),
                FutureBuilder<int>(
                  future: _highscoreFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Text('Highscore: ...');
                    }
                    return Text('Highscore: ${snapshot.data ?? 0}');
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ControlsWidget(),
          ),
          MainControlButton()
        ],
      ),
    );
  }
}
