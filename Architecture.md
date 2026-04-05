# Architecture

## Overview

zellij-hud is a single WASM binary (`zellij-tile = "0.44.0"`) that runs in three roles simultaneously. The roles communicate via zellij's plugin messaging system.

```
┌──────────────────────────────────────────────────┐
│ zellij                                           │
│                                                  │
│  ┌──────────┐   spawns    ┌───────────────────┐  │
│  │  Daemon   │──────────→ │   HUD (floating)  │  │
│  │ (hidden)  │──────┐     │   borderless h=1  │  │
│  └──────────┘      │     └───────────────────┘  │
│                     │                            │
│                     └────→┌───────────────────┐  │
│                           │ Tooltip (floating) │  │
│                           │ bottom-right       │  │
│                           └───────────────────┘  │
└──────────────────────────────────────────────────┘
```

## Roles

### Daemon

Loaded by the user via `load_plugins`. Immediately hides itself and listens for mode changes. When the user switches away from the base mode, the Daemon spawns HUD and Tooltip panes. It never becomes visible.

### HUD

A borderless floating pane (height = 1 row) that displays the status bar. Renders [widgets](Built-in-Widgets) according to [format strings](Styles#layout). Follows the active tab via `break_panes_to_tab_with_index`. Closes itself when the user returns to the base mode.

### Tooltip

A floating pane that displays context-aware keybinding hints for the current mode. Dynamically resizes based on the number of keybindings. Closes itself on base mode.

## Why three roles?

zellij's plugin API has constraints that prevent a single pane from acting as a passive status bar:

- **`show_self(true)` steals focus** — unusable for passive display that shouldn't interrupt the user
- **`hide_self()` blocks event delivery** — a hidden plugin stops receiving mode changes, so the daemon must be a separate instance from the display panes
- **`pipe_message_to_plugin` with `zellij:OWN_URL`** spawns a new instance of the same plugin without stealing focus — this is how the Daemon creates HUD and Tooltip

## Base mode detection

The base mode (when HUD/Tooltip hide) is auto-detected from keybindings: the mode that is the most frequent target of `SwitchToMode` actions is treated as the home mode. For example, if most modes return to `Locked`, then `Locked` is the base mode.

## Rendering pipeline

The HUD uses a two-pass rendering pipeline (implemented in `src/spans.rs`):

**Pass 1 — Flatten**: Recursively expands format strings and widget references into a flat list of `Span` structs. Each span has text, foreground/background color, and text attributes. Widget references like `{mode}` or `{tabs}` are expanded into their rendered content.

**Pass 2 — Resolve & Emit**: Resolves positional color references (`prev_bg`, `next_bg`) by scanning the span list forward and backward. Then emits ANSI escape sequences for the final output.

## Source files

| File | Description |
|------|-------------|
| `src/main.rs` | Plugin state, `Role` enum, event handling, role dispatch |
| `src/config.rs` | Configuration parsing, `ThemePalette`, style presets, `StyleDefaults` |
| `src/render.rs` | HUD render entry point, `visible_len` |
| `src/spans.rs` | Two-pass rendering: flatten → resolve → emit |
| `src/tooltip.rs` | Tooltip rendering, dynamic resize |
| `src/keybinds.rs` | Keybinding extraction from `ModeInfo` |
| `src/action_types.rs` | `ActionType` categorization for tooltip icon colors |
| `src/spawn.rs` | HUD/Tooltip spawning via `pipe_message_to_plugin` |
| `src/commands.rs` | External command execution (git branch, etc.) |

## Permissions

Daemon and HUD both require: `ReadApplicationState`, `ChangeApplicationState`, `MessageAndLaunchOtherPlugins`, `RunCommands`.
