import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/game/game_controller.dart';

class GameBoardWidget extends ConsumerStatefulWidget {
  const GameBoardWidget({super.key});

  @override
  ConsumerState<GameBoardWidget> createState() => _GameBoardWidgetState();
}

class _GameBoardWidgetState extends ConsumerState<GameBoardWidget> {
  late final ScrollController scrollController;
  bool _scrolledOnce = false;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrolledOnce && mounted && scrollController.hasClients) {
        scrollController.jumpTo(scrollController.position.maxScrollExtent);
        _scrolledOnce = true;
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    final gameBoard = game.gameBoard;
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      controller: scrollController,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gameBoard.columns,
      ),
      itemBuilder: (context, index) {
        final row = index ~/ gameBoard.columns;
        final col = index % gameBoard.columns;
        final cell = gameBoard.grid[row][col];
        final piece = game.currentPiece;
        late final Color color;
        if (piece != null && piece.checkIsCell(row, col)) {
          color = piece.color;
        } else {
          color = cell == 1 ? Colors.grey : Colors.white;
        }
        return Container(
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.black12),
          ),
        );
      },
      itemCount: gameBoard.rows * gameBoard.columns,
    );
  }
}
