import 'package:tetris_app/game/game_board.dart';
import 'package:tetris_app/game/tetromino.dart';

class GameState {
  final GameBoard gameBoard;
  final Tetromino? currentPiece;
  final int score;
  final bool isGameOver;

  GameState({
    required this.gameBoard,
    this.currentPiece,
    this.score = 0,
    this.isGameOver = false,
  });

  GameState copyWith({
    GameBoard? gameBoard,
    Tetromino? currentPiece,
    int? score,
    bool? isGameOver,
  }) {
    return GameState(
      gameBoard: gameBoard ?? this.gameBoard,
      currentPiece: currentPiece ?? this.currentPiece,
      score: score ?? this.score,
      isGameOver: isGameOver ?? this.isGameOver,
    );
  }
}
