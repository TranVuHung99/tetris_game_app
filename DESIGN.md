# Tetris Game Design Document

## Overview

This document outlines the design for a Tetris-like game built with Flutter. The game will feature classic Tetris gameplay, a user-friendly and colorful interface, and on-screen controls. High scores will be saved locally on the device.

## Detailed Analysis

The goal is to create a simple, intuitive, and visually appealing Tetris game. The user should be able to control the falling blocks (tetrominos) by moving them left, right, and rotating them. When a horizontal line is completely filled with blocks, the line is cleared, and the player scores points. The game gets progressively faster, and the game ends when the blocks stack up to the top of the screen.

### Core Components

- **Game Board:** A 2D grid that represents the playing field.
- **Tetrominos:** The seven different shapes of the blocks that fall from the top of the screen.
- **Game Loop:** The central mechanism that controls the flow of the game, including the falling of the tetrominos, user input, and game state updates.
- **Scoring System:** A system to track the player's score based on cleared lines.
- **Controls:** Floating action buttons for moving the tetrominos left, right, and rotating them.
- **Data Persistence:** A mechanism to save and retrieve high scores.

## Alternatives Considered

### State Management

- **Provider:** A simple and widely used state management solution. It's easy to learn and use, but can be less performant for high-frequency updates like in a game.
- **BLoC (Business Logic Component):** A more robust and scalable state management pattern. It separates business logic from the UI, which is great for testing and maintainability. However, it can be more verbose than other solutions.
- **Riverpod:** A modern and flexible state management library that is considered a successor to Provider. It offers compile-safe state management and is highly performant.
- **ChangeNotifier with ListenableBuilder:** A simple and effective way to manage state for this type of game. It provides a good balance between simplicity and performance.

For this project, we will use **Riverpod** for seperate logic from UI code and ensuring your code is testable, scalable and reusable.

### Data Persistence

- **shared_preferences:** A simple key-value store for persisting data. It's easy to use but not ideal for storing structured data.
- **Hive:** A lightweight and fast NoSQL database for Flutter. It's great for storing structured data and is more performant than `shared_preferences`.

We will use **Hive** for its performance and ability to store structured data, which will be useful for storing high scores.

## Detailed Design

### Game Logic

- **`GameBoard`:** A class that manages the state of the game board. It will be represented by a 2D array of integers, where `0` represents an empty cell and other integers represent different colored blocks.
- **`Tetromino`:** A class that represents a single Tetris piece. It will have properties for its shape, color, and current position and rotation on the board. It will also have methods for moving and rotating.
- **`GameController`:** The main controller for the game. It will contain the game loop, which will be driven by a `Timer.periodic`. The controller will manage the current falling tetromino, handle user input, detect collisions, clear lines, and update the score.

### UI

- **`GameScreen`:** The main screen of the game. It will display the game board, the player's score, and the controls.
- **`GameBoardWidget`:** A widget that renders the game board based on the state of the `GameBoard` class. It will be a `GridView` of colored containers.
- **`ControlsWidget`:** A widget that contains the three floating action buttons for user input.

### Diagrams

#### Component Diagram

```mermaid
graph TD
    A[GameScreen] --> B[GameBoardWidget]
    A --> C[ScoreDisplay]
    A --> D[ControlsWidget]
    D --> E[GameController]
    B --> F[GameBoard]
    E --> F
    E --> G[Tetromino]
```

#### State Flow Diagram

```mermaid
graph TD
    subgraph Game Loop
        A(Start) --> B{Is there a falling piece?};
        B -- No --> C(Create new piece);
        C --> D{Move piece down};
        B -- Yes --> D;
        D --> E{Collision?};
        E -- Yes --> F(Place piece on board);
        F --> G{Line clear?};
        G -- Yes --> H(Clear line and update score);
        H --> I{Game over?};
        G -- No --> I;
        I -- No --> B;
        I -- Yes --> J(End);
        E -- No --> K{User input?};
        K -- Yes --> L(Move/Rotate piece);
        L --> D;
        K -- No --> D;
    end
```

## Summary

The proposed design provides a solid foundation for building a Tetris game in Flutter. It uses a simple and effective state management solution, a performant local database for high scores, and a clear separation of concerns between the game logic and the UI.

## References

- [Building a Simple Game in Flutter](https://flutter.dev/docs/development/ui/layout/tutorial)
- [Hive Database](https://pub.dev/packages/hive)
- [ChangeNotifier class](https://api.flutter.dev/flutter/foundation/ChangeNotifier-class.html)
