# Pac-Man in x86 Assembly

A fully playable Pac-Man game built in **x86 Assembly (MASM)** as a course project for Computer Organization and Assembly Language (COAL). Runs in the Windows console using the Irvine32 library.

## Demo

https://github.com/user-attachments/assets/your-video-id

> See `PACMAN_i221339_G.mp4` for a gameplay recording.

## Features

- **Start menu** with cursor navigation (W/S keys)
- **3 difficulty levels** selectable from the menu
- **20×120 tile game grid** rendered in the console
- **5 ghosts** with movement AI
- **Score tracking** and persistent **high scores** saved to `highscore.txt`
- **3 lives** per game
- **Pause** (P) and **Exit** (X) during gameplay
- Movement: **WASD**

## How to Build and Run

### Requirements

- [MASM32](http://www.masm32.com/) or Visual Studio with MASM support
- [Irvine32 library](http://asmirvine.com/) (include files and lib)
- Windows OS

### Build

1. Open the project in Visual Studio or your MASM-compatible IDE.
2. Ensure `Irvine32.inc`, `macros.inc`, `Irvine32.lib`, `Kernel32.lib`, and `User32.lib` are on the include/lib path.
3. Assemble and link `Main.asm`:

```
ml /c /coff Main.asm
link /subsystem:console Main.obj Irvine32.lib Kernel32.lib User32.lib
```

4. Run `Main.exe`.

## Controls

| Key | Action |
|-----|--------|
| W   | Move up / menu cursor up |
| S   | Move down / menu cursor down |
| A   | Move left |
| D   | Move right |
| P   | Pause |
| X   | Exit |
| Enter | Select menu option |

## Project Structure

```
Main.asm          — Full game source (grid, player, ghosts, menu, scoring)
highscore.txt     — Auto-generated high score file
PACMAN_i221339_G.mp4 — Gameplay demo video
```

## Course Info

**Course:** Computer Organization and Assembly Language (COAL)  
**Language:** x86 Assembly (MASM)  
**Platform:** Windows Console (Irvine32)
