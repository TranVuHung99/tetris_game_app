class GameBoard {
  final int rows;
  final int columns;
  late List<List<int>> grid;

  GameBoard({required this.rows, required this.columns}) {
    grid = List.generate(rows, (_) => List.generate(columns, (_) => 0));
  }

  /// Returns a deep clone of this GameBoard.
  GameBoard clone() {
    final cloned = GameBoard(rows: rows, columns: columns);
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < columns; c++) {
        cloned.grid[r][c] = grid[r][c];
      }
    }
    return cloned;
  }

  void clear() {
    grid = List.generate(rows, (_) => List.generate(columns, (_) => 0));
  }

  bool isOccupied(int row, int col) {
    return grid[row][col] != 0;
  }

  void placePiece(int row, int col, int piece) {
    grid[row][col] = piece;
  }

  int clearLines() {
    int linesCleared = 0;
    for (int row = 0; row < rows; row++) {
      if (grid[row].every((cell) => cell != 0)) {
        linesCleared++;
        grid.removeAt(row);
        grid.insert(0, List.generate(columns, (_) => 0));
      }
    }
    return linesCleared;
  }
}
