import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/game/game_controller.dart';
import 'package:tetris_app/game/game_state.dart';

class MainControlButton extends ConsumerWidget {
  const MainControlButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider);
    final gameController = ref.read(gameControllerProvider.notifier);
    final status = game.status;

    late final VoidCallback onAction;
    late final String label;

    switch (status) {
      case GameStatus.idle:
        onAction = gameController.startGame;
        label = "Start game";
      case GameStatus.started:
        onAction = gameController.pauseGame;
        label = "Pause game";
      case GameStatus.pause:
        onAction = gameController.resumeGame;
        label = "Resume game";
      case GameStatus.end:
        onAction = gameController.startGame;
        label = "Restart game";
    }

    return ElevatedButton(
      onPressed: onAction,
      child: Text(label),
    );
  }
}
