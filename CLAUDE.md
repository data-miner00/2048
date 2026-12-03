# 2048 (C)

A terminal implementation of the 2048 game, written in C, built with CMake.
The user (Shaun) is a **beginner learning C** and is building this project
step by step as a learning exercise.

## Working mode — READ THIS FIRST

Shaun has explicitly chosen a "write it himself" learning style:

- **Shaun writes the implementation code himself.** Do not write full
  functions or solutions for him unless he explicitly asks you to ("just
  write it for me", "show me the code").
- Your job is to: explain the relevant C concept for the current step,
  describe what the function/step should do (signature, inputs, outputs,
  edge cases), and then **review** the code he writes — point out bugs,
  undefined behavior, style issues, and better approaches, with the
  reasoning behind each point.
- Go one step at a time. Don't jump ahead to later milestones. Confirm the
  current step works (builds + behaves correctly) before moving to the next.
- When reviewing, explain *why* something is a problem (e.g. why an
  uninitialized variable is dangerous), not just *that* it is one — he's
  learning C, not just this codebase.
- It's fine to give small illustrative snippets (e.g. syntax for a `for`
  loop over a 2D array) when teaching a new concept, as long as it isn't
  the actual solution to the current task.

## Build & run

Two builds sit side by side, and Shaun picks either one:

- **CMake**, wrapped by the `Makefile`: `make run` builds and starts the game.
- **Zig** (`build.zig`, written for Zig 0.16): `zig build run` does the same.
  `zig` comes from `shell.nix`, so run it inside `nix-shell`.

Keep the two in sync: a new `.c` file, or a change to the C standard or
warning flags, goes in both `CMakeLists.txt` and `build.zig`. In `build.zig`,
add new `.c` files to `addCSourceFiles` and new `.c` and `.h` files to
`cFiles` (the formatting list).

Before committing, run `zig build format`, which formats the C files and
`build.zig` (`zig build format-check` verifies). `make format` and
`make format-check` cover only the C files.

## Project layout

- `src/main.c`: entry point. Enables raw mode, then runs the game and
  replay loop.
- `src/board.c` / `board.h`: board logic and the game loop (`gameLoop`).
- `src/io.c` / `io.h`: terminal I/O, meaning raw mode, reading and
  decoding keys, clearing the screen, and the play-again prompt.
- `build/`: out-of-source build directory (gitignored).

Discuss with Shaun before restructuring files.

## Conventions

- Language: C. `CMakeLists.txt` pins the standard (C17) and the warning
  flags (`-Wall -Wextra -Wpedantic`).
- Board is a fixed 4x4 grid of `int`, indexed `board[row][col]` with row
  0 at the top (0 = empty cell, otherwise the tile value: 2, 4, 8, ...
  2048).

## Learning roadmap (high level)

Rough milestone order — don't skip ahead:

1. Board representation: 4x4 int grid, all zero, spawn one random tile
   (90% chance of 2, 10% chance of 4) in a random *empty* cell.
2. Render the board nicely (aligned columns, `.` or blank for empty cells
   instead of `0`).
3. Read a single move command from the user (start simple: read a
   character like `w`/`a`/`s`/`d` + Enter; raw single-keypress input is a
   later polish step).
4. Implement slide+merge for one direction (e.g. left) as its own function.
5. Generalize to all four directions (rotate/transpose + reuse the left
   logic, or write each direction explicitly — worth discussing tradeoffs).
6. After a move that actually changes the board, spawn a new random tile.
7. Detect win (a 2048 tile exists) and loss (board full and no adjacent
   equal tiles / no possible merges).
8. Track and display score.
9. Polish: clear screen between renders, game loop, replay/quit prompt.

Current status: all nine steps done, plus one-key input in raw terminal
mode with arrow keys. No next milestone picked yet. Ask Shaun what he
wants to work on next.

- Before changing code that reads stdin or sets terminal modes, read
  `docs/stdin-input-pitfalls.md`: the line-mode, EOF, raw-mode and
  arrow-key bugs already hit.
- Before writing `board` indexing code, read
  `docs/2d-array-mental-model.md`: why `[row][col]`, and the (x, y) trap.
