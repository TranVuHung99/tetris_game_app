import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/game/game_controller.dart';

class ControlsWidget extends ConsumerWidget {
  const ControlsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameController = ref.read(gameControllerProvider.notifier);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        FloatingActionButton(
          onPressed: gameController.moveLeft,
          child: const Icon(Icons.arrow_left),
        ),
        FloatingActionButton(
          onPressed: gameController.rotate,
          child: const Icon(Icons.rotate_right),
        ),
        FloatingActionButton(
          onPressed: gameController.moveRight,
          child: const Icon(Icons.arrow_right),
        ),
      ],
    );
  }
}
