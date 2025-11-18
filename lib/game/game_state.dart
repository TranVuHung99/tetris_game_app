import 'package:tetris_app/game/game_board.dart';
import 'package:tetris_app/game/tetromino.dart';

enum GameStatus { idle, started, pause, end }

class GameState {
  final GameBoard gameBoard;
  final Tetromino? currentPiece;
  final int score;
  final GameStatus status;

  GameState({
    required this.gameBoard,
    this.currentPiece,
    this.score = 0,
    this.status = GameStatus.idle,
  });

  GameState copyWith(
      {GameBoard? gameBoard,
      Tetromino? currentPiece,
      int? score,
      GameStatus? status}) {
    return GameState(
      gameBoard: gameBoard ?? this.gameBoard,
      currentPiece: currentPiece ?? this.currentPiece,
      score: score ?? this.score,
      status: status ?? this.status,
    );
  }
}
