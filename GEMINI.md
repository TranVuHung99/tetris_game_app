## Project Overview

This is a Flutter project for a Tetris application, initialized as `tetris_app`. Based on the file structure and initial content, it appears to be a new, unmodified project created with `flutter create`. The goal is to build a Tetris game.

The project follows the standard Flutter structure, with `lib` for Dart code, `test` for tests, and separate `android` and `ios` directories for platform-specific code.

The main application entry point is `lib/main.dart`, which currently contains the default Flutter counter demo application.

## Building and Running

### Prerequisites
- Flutter SDK
- A configured emulator/simulator or a physical device.

### Run the app
To run the application, use the following command from the project root:
```bash
flutter run
```

### Run tests
To run the widget tests, use:
```bash
flutter test
```

## Development Conventions

*   **Language:** Dart
*   **Framework:** Flutter
*   **Linting:** The project is set up with `flutter_lints` to encourage good coding practices. Linting rules are configured in `analysis_options.yaml`.
*   **Testing:** The project uses the `flutter_test` package for widget testing. The existing test `test/widget_test.dart` provides a basic example of how to write tests.
*   **Dependencies:** Dependencies are managed in `pubspec.yaml`. Use `flutter pub get` to fetch them.
