import 'package:flutter/material.dart';

enum TetrominoType { I, L, J, O, S, T, Z }

class Tetromino {
  final TetrominoType type;
  late List<List<int>> shape;
  late Color color;
  int row = 0;
  int col = 0;
  int _rotation = 0;

  Tetromino(this.type) {
    _init();
  }

  void _init() {
    switch (type) {
      case TetrominoType.I:
        shape = [
          [1, 1, 1, 1]
        ];
        color = Colors.cyan;
        break;
      case TetrominoType.L:
        shape = [
          [0, 0, 1],
          [1, 1, 1]
        ];
        color = Colors.orange;
        break;
      case TetrominoType.J:
        shape = [
          [1, 0, 0],
          [1, 1, 1]
        ];
        color = Colors.blue;
        break;
      case TetrominoType.O:
        shape = [
          [1, 1],
          [1, 1]
        ];
        color = Colors.yellow;
        break;
      case TetrominoType.S:
        shape = [
          [0, 1, 1],
          [1, 1, 0]
        ];
        color = Colors.green;
        break;
      case TetrominoType.T:
        shape = [
          [0, 1, 0],
          [1, 1, 1]
        ];
        color = Colors.purple;
        break;
      case TetrominoType.Z:
        shape = [
          [1, 1, 0],
          [0, 1, 1]
        ];
        color = Colors.red;
        break;
    }
  }

  void moveDown() {
    row++;
  }

  void moveLeft() {
    col--;
  }

  void moveRight() {
    col++;
  }

  void rotate() {
    _rotation = (_rotation + 1) % 4;
    shape = _getRotation(shape);
  }

  List<List<int>> _getRotation(List<List<int>> matrix) {
    final int rows = matrix.length;
    final int cols = matrix[0].length;
    List<List<int>> rotatedMatrix =
        List.generate(cols, (_) => List.generate(rows, (_) => 0));
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        rotatedMatrix[j][rows - 1 - i] = matrix[i][j];
      }
    }
    return rotatedMatrix;
  }
}
