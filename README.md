# Wayland Compositor Comparison Demo (`wayland-demo`)

An isolated Nix flake development environment for demonstrating and comparing different Wayland window management paradigms—**Scrolling Tiling** (Niri), **Dynamic BSP Tiling** (Hyprland), and **Multi-Mode / Stacking** (Umbriel)—nested inside an active host compositor without touching `~/.config`.

## Overview

This repository was created to accompany a lightning talk comparing spatial window management models on Wayland:

1. **Traditional 2D / Stacking (Umbriel `stacking` mode):** Overlapping floating windows with title bars, drag-to-move, and edge/corner drop-zone snapping.
2. **Dynamic BSP Tiling (Hyprland):** Automatic binary space partitioning (`dwindle`) where opening additional windows recursively subdivides available screen space.
3. **Scrollable Tiling (Niri & Umbriel `scrolling` mode):** An infinite horizontal ribbon of fixed-width columns per workspace with vertical window stacking and spatial overview navigation.

## Directory Structure

```text
wayland-demo/
├── flake.nix          # Self-contained devShell setting XDG_CONFIG_HOME=$PWD
├── hypr/
│   └── hyprland.lua   # Minimal Hyprland Lua config (uses Alt as modifier)
├── umbriel/
│   └── config.toml    # Minimal Umbriel TOML config with live layout switching
└── README.md
```

## Prerequisites

- Nix with flakes enabled (`nix develop`)
- An active Wayland compositor session (such as Niri) to host the nested guest compositors

## Usage

Enter the development shell from the repository root:

```sh
nix develop
```

The `shellHook` sets `XDG_CONFIG_HOME` to the local `wayland-demo` directory so guest compositors read their configurations directly from `./hypr` and `./umbriel` without modifying your user `~/.config` directory.

### Launching Guest Compositors

Inside the devshell, use the provided helper functions:

- **Launch Hyprland (nested):**
  ```sh
  demo-hypr
  ```
- **Launch Umbriel (nested):**
  ```sh
  demo-umbriel
  ```
- **Validate Umbriel configuration:**
  ```sh
  umbriel config validate
  ```

## Keybindings

To prevent keybind collisions with a host compositor bound to `Super`, both guest configurations use **`Alt`** as the primary modifier key.

### Hyprland (`hypr/hyprland.lua`)

| Keybind | Action |
| :--- | :--- |
| `Alt + Return` | Spawn `alacritty` |
| `Alt + Shift + C` | Close focused window |
| `Alt + Shift + H/J/K/L` | Move window left / down / up / right |
| `Alt + V` | Toggle floating mode |
| `Alt + S` | Toggle dwindle split orientation |
| `Alt + 1..3` | Switch to workspace 1–3 |

### Umbriel (`umbriel/config.toml`)

| Keybind | Action |
| :--- | :--- |
| `Alt + Return` | Spawn `alacritty` |
| `Alt + Shift + C` | Close focused window |
| `Alt + H / L` | Focus left / right |
| `Alt + Shift + H / L` | Move column left / right |
| `Alt + Shift + J / K` | Move window down / up |
| `Alt + , / .` | Consume or expel window left / right |
| `Alt + F` | Set primary column extent to `1.0` |
| `Alt + Z` / `Alt + Shift + Z` | Snap window to region / clear region |
| `Alt + 1` | Switch workspace layout to **Scrolling** |
| `Alt + 2` | Switch workspace layout to **Dwindle** |
| `Alt + 3` | Switch workspace layout to **Stacking** (2D floating + drop zones) |
| `Alt + Left-Drag` | Move floating window / trigger edge drop-zone snapping (`stacking` mode) |
| `Alt + Right-Drag` | Resize window |