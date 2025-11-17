import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tetris_app/game/game_board.dart';
import 'package:tetris_app/game/tetromino.dart';

final gameControllerProvider =
    StateNotifierProvider<GameController, GameState>((ref) {
  return GameController();
});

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

class GameController extends StateNotifier<GameState>
    with WidgetsBindingObserver {
  Timer? _timer;

  GameController()
      : super(GameState(gameBoard: GameBoard(rows: 20, columns: 10))) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      pauseGame();
    } else if (state == AppLifecycleState.resumed) {
      resumeGame();
    }
  }

  void startGame() {
    state = GameState(gameBoard: GameBoard(rows: 20, columns: 10));
    _spawnNewPiece();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      _moveDown();
    });
  }

  void pauseGame() {
    _timer?.cancel();
  }

  void resumeGame() {
    if (!state.isGameOver) {
      _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
        _moveDown();
      });
    }
  }

  void _spawnNewPiece() {
    final random = Random();
    final type =
        TetrominoType.values[random.nextInt(TetrominoType.values.length)];
    final newPiece = Tetromino(type);
    state = state.copyWith(currentPiece: newPiece);
  }

  void _moveDown() {
    if (state.currentPiece == null) return;

    final piece = state.currentPiece!;
    if (_isValidPosition(piece.row + 1, piece.col, piece.shape)) {
      piece.moveDown();
      state = state.copyWith(currentPiece: piece);
    } else {
      _placePiece();
    }
  }

  void moveLeft() {
    if (state.currentPiece == null) return;

    final piece = state.currentPiece!;
    if (_isValidPosition(piece.row, piece.col - 1, piece.shape)) {
      piece.moveLeft();
      state = state.copyWith(currentPiece: piece);
    }
  }

  void moveRight() {
    if (state.currentPiece == null) return;

    final piece = state.currentPiece!;
    if (_isValidPosition(piece.row, piece.col + 1, piece.shape)) {
      piece.moveRight();
      state = state.copyWith(currentPiece: piece);
    }
  }

  void rotate() {
    if (state.currentPiece == null) return;

    final piece = state.currentPiece!;
    final rotatedShape = piece.shape; // This needs to be improved
    if (_isValidPosition(piece.row, piece.col, rotatedShape)) {
      piece.rotate();
      state = state.copyWith(currentPiece: piece);
    }
  }

  bool _isValidPosition(int row, int col, List<List<int>> shape) {
    for (int i = 0; i < shape.length; i++) {
      for (int j = 0; j < shape[i].length; j++) {
        if (shape[i][j] == 1) {
          final newRow = row + i;
          final newCol = col + j;
          if (newRow >= state.gameBoard.rows ||
              newCol < 0 ||
              newCol >= state.gameBoard.columns ||
              state.gameBoard.isOccupied(newRow, newCol)) {
            return false;
          }
        }
      }
    }
    return true;
  }

  void _placePiece() {
    if (state.currentPiece == null) return;

    final piece = state.currentPiece!;
    for (int i = 0; i < piece.shape.length; i++) {
      for (int j = 0; j < piece.shape[i].length; j++) {
        if (piece.shape[i][j] == 1) {
          state.gameBoard.placePiece(piece.row + i, piece.col + j, 1);
        }
      }
    }

    final linesCleared = state.gameBoard.clearLines();
    if (linesCleared > 0) {
      state = state.copyWith(score: state.score + linesCleared * 100);
    }

    if (piece.row == 0) {
      state = state.copyWith(isGameOver: true);
      _timer?.cancel();
    } else {
      _spawnNewPiece();
    }
  }
}
