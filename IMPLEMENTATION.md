# Implementation Plan

This document outlines the steps to implement the Tetris game as described in the `DESIGN.md` file.

## Journal

- **Phase 1 (2025-11-17):** Initialized the project, added dependencies (`flutter_riverpod`, `riverpod_generator`, `hive`, `hive_flutter`, `build_runner`), and cleaned up the boilerplate code. The project is now ready for the game logic implementation.
- **Phase 2 (2025-11-17):** Implemented the core game logic, including the `GameBoard`, `Tetromino`, and `GameController` classes. The `GameController` was updated to use the latest Riverpod API (`Notifier` and `NotifierProvider`). Unit tests for the game logic have been added.
- **Phase 3 (2025-11-17):** Implemented the UI, including the `GameScreen`, `GameBoardWidget`, and `ControlsWidget`. The UI is connected to the `GameController` using Riverpod.

*Chronological log will be added here as development progresses.*

## Phase 1: Project Setup and Initialization

- [x] Add `flutter_riverpod`, `riverpod_generator`, `hive`, `hive_flutter`, and `build_runner` dependencies.
- [x] Remove the boilerplate counter app code from `lib/main.dart`.
- [x] Update the `pubspec.yaml` description to "A Tetris-like game built with Flutter." and set the version to `0.1.0`.
- [x] Create a placeholder `README.md` with a short description of the package.
- [x] Create a `CHANGELOG.md` file with the initial version `0.1.0`.
- [x] Commit the initial project structure to the `feature/flutter-tetris` branch.

After completing a task, if you added any TODOs to the code or didn't fully implement anything, make sure to add new tasks so that you can come back and complete them later.

After this phase, I will:
- [x] Run `dart fix --apply` to clean up the code.
- [x] Run `dart format .` to ensure correct formatting.
- [x] Use `git diff` to verify the changes and create a suitable commit message for your approval.
- [x] Wait for your approval before committing the changes and moving to the next phase.

## Phase 2: Game Logic Implementation

- [x] Create the `GameBoard` class to manage the game grid.
- [x] Create the `Tetromino` class to represent the Tetris pieces.
- [x] Create the `GameController` class with the game loop, using Riverpod for state management.
- [x] Implement the pause and resume functionality in the `GameController` using `WidgetsBindingObserver`.

After this phase, I will:
- [x] Create/modify unit tests for the game logic.
- [x] Run `dart fix --apply` and `dart format .`.
- [x] Run tests to ensure they all pass.
- [x] Use `git diff` to verify changes and create a commit message for your approval.
- [x] Wait for your approval before committing and moving on.

## Phase 3: UI Implementation

- [x] Create the `GameScreen` widget to display the game.
- [x] Create the `GameBoardWidget` to render the game board.
- [x] Create the `ControlsWidget` for the user controls.
- [x] Connect the UI to the `GameController` using Riverpod.

After this phase, I will:
- [x] Create/modify widget tests for the UI components.
- [x] Run `dart fix --apply` and `dart format .`.
- [x] Run tests to ensure they all pass.
- [x] Use `git diff` to verify changes and create a commit message for your approval.
- [x] Wait for your approval before committing and moving on.

## Phase 4: Scoring and Data Persistence

- [x] Implement the scoring system in the `GameController`.
- [x] Initialize Hive in `main.dart`.
- [x] Create a service to save and retrieve high scores using Hive.
- [x] Display the high score on the `GameScreen`.

After this phase, I will:
- [x] Create/modify unit tests for the scoring and data persistence logic. (Added `test/data_test.dart` which verifies `HighscoreService` behavior.)
- [x] Run `dart fix --apply` and `dart format .`.
- [ ] Run full test suite to ensure everything passes (little remaining work may be needed for platform-specific tests).
- [x] Use `git diff` to verify changes and create a commit message for your approval.
- [x] Wait for your approval before committing and moving on.

### Notes on Phase 4 work (2025-11-17)

- Implemented line-clear scoring in `GameController` — score increases by 100 per cleared line.
- Game over handling saves high score via `HighscoreService`.
- Hive is initialized in `main.dart` using `Hive.initFlutter()` for the app runtime.
- `HighscoreService` was created to open a Hive box and save/get the highscore.
- Added `test/data_test.dart` to verify `HighscoreService` saves and retrieves scores. The test was updated to initialize Hive with a temporary directory to avoid depending on `path_provider` during unit tests.


## Phase 5: Finalization

- [ ] Create a comprehensive `README.md` file for the package.
- [ ] Create a `GEMINI.md` file in the project directory that describes the app, its purpose, and implementation details.
- [ ] Ask you to inspect the app and the code and say if you are satisfied with it, or if any modifications are needed.
