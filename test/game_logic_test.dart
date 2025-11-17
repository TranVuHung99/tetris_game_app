import 'package:flutter_test/flutter_test.dart';
import 'package:tetris_app/game/game_board.dart';
import 'package:tetris_app/game/tetromino.dart';

void main() {
  group('GameBoard', () {
    test('GameBoard initializes with correct dimensions', () {
      final gameBoard = GameBoard(rows: 20, columns: 10);
      expect(gameBoard.grid.length, 20);
      expect(gameBoard.grid[0].length, 10);
    });

    test('clearLines clears a full line', () {
      final gameBoard = GameBoard(rows: 20, columns: 10);
      for (int i = 0; i < 10; i++) {
        gameBoard.placePiece(19, i, 1);
      }
      final linesCleared = gameBoard.clearLines();
      expect(linesCleared, 1);
      expect(gameBoard.grid[19].every((cell) => cell == 0), isTrue);
    });
  });

  group('Tetromino', () {
    test('Tetromino initializes with correct shape and color', () {
      final tetromino = Tetromino(TetrominoType.I);
      expect(tetromino.shape, [
        [1, 1, 1, 1]
      ]);
      expect(tetromino.color, isNotNull);
    });

    test('Tetromino rotates correctly', () {
      final tetromino = Tetromino(TetrominoType.I);
      tetromino.rotate();
      expect(tetromino.shape, [
        [1],
        [1],
        [1],
        [1]
      ]);
    });
  });
}
