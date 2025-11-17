import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/game/game_controller.dart';

class GameBoardWidget extends ConsumerWidget {
  const GameBoardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider);
    final gameBoard = game.gameBoard;

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gameBoard.columns,
      ),
      itemBuilder: (context, index) {
        final row = index ~/ gameBoard.columns;
        final col = index % gameBoard.columns;
        final cell = gameBoard.grid[row][col];

        return Container(
          decoration: BoxDecoration(
            color: cell == 1 ? Colors.grey : Colors.white,
            border: Border.all(color: Colors.black12),
          ),
        );
      },
      itemCount: gameBoard.rows * gameBoard.columns,
    );
  }
}
