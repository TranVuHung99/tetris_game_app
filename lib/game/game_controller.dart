import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tetris_app/data/highscore_service.dart';
import 'package:tetris_app/game/game_board.dart';
import 'package:tetris_app/game/game_state.dart';
import 'package:tetris_app/game/tetromino.dart';

part 'game_controller.g.dart';


@riverpod
class GameController extends _$GameController with WidgetsBindingObserver {
  Timer? _timer;
  late final HighscoreService _highscoreService;

  @override
  GameState build() {
    _highscoreService = ref.read(highscoreServiceProvider);
    ref.onDispose(() {
      WidgetsBinding.instance.removeObserver(this);
      _timer?.cancel();
    });
    WidgetsBinding.instance.addObserver(this);
    return GameState(
        gameBoard: GameBoard(rows: 15, columns: 10));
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
    _timer?.cancel();
    state =
        GameState(gameBoard: GameBoard(rows: 15, columns: 10), status: GameStatus.started);

    _spawnNewPiece();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      _moveDown();
    });
  }

  void pauseGame() {
    state = state.copyWith(status: GameStatus.pause);
    _timer?.cancel();
  }

  void resumeGame() {
    if (state.status == GameStatus.pause) {
      state = state.copyWith(status: GameStatus.started);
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
    final rotatedShape = piece.getRotation(piece.shape);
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
    final clonedBoard = state.gameBoard.clone();
    state = state.copyWith(gameBoard: clonedBoard);
    if (linesCleared > 0) {
      state = state.copyWith(score: state.score + linesCleared * 100);
    }

    if (piece.row == 0) {
      state = state.copyWith(status: GameStatus.end);
      _timer?.cancel();
      _highscoreService.saveHighscore(state.score);
    } else {
      // The board was mutated in-place above. Clone the board so the
      // new GameState references a different GameBoard instance. This
      // ensures Riverpod/Flutter detect the change and rebuild UI.

      _spawnNewPiece();
    }
  }
}
