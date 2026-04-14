# Tic Tac Toe — Project Spec

## Overview

Build a command-line Tic Tac Toe (井字遊戲) game in Ruby, supporting two human players taking turns, with the board displayed after each move.

---

## Functional Requirements

- Two human players can play against each other via the command line.
- The game board (3×3 grid) is displayed after each turn.
- Players alternate turns, placing their marker (`X` or `O`) on the board.
- The game detects and announces a **win** when a player completes a row, column, or diagonal.
- The game detects and announces a **draw** when all cells are filled with no winner.
- Invalid moves (e.g., selecting an already-occupied cell or out-of-range input) are rejected, and the player is prompted to try again.
- The game ends after a win or draw and displays the result.

---

## OOP Design Guidelines

- Use **classes** to model distinct game concepts (e.g., `Game`, `Board`, `Player`).
- Use **instance variables** to maintain state within each object.
- Minimize information sharing between classes — follow encapsulation principles.
- Each class should have a single, clear responsibility.

### Suggested Classes

| Class | Responsibility |
|-------|---------------|
| `Board` | Manages the 3×3 grid, renders the board, checks win/draw conditions |
| `Player` | Stores player name and marker (`X` / `O`), handles input |
| `Game` | Controls the game loop, alternates turns, declares the result |

---

## Example Board Display
```
 1 | 2 | 3
-----------
 4 | 5 | 6
-----------
 7 | 8 | 9
```

---

## Win Conditions

A player wins if they occupy any of the following combinations:

- **Rows:** `[1,2,3]`, `[4,5,6]`, `[7,8,9]`
- **Columns:** `[1,4,7]`, `[2,5,8]`, `[3,6,9]`
- **Diagonals:** `[1,5,9]`, `[3,5,7]`

---

## Non-Functional Requirements

- Written in **Ruby**.
- Runs entirely on the **command line** (no GUI or web interface).
- Code should be clean, readable, and follow Ruby conventions.

---

## Out of Scope

- AI / computer opponent
- Persistent score tracking across multiple games
- Web or GUI interface