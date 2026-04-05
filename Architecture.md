# Architecture

## Overview

zellij-hud is a single WASM binary (`zellij-tile = "0.44.0"`) that runs in three roles simultaneously. The roles communicate via zellij's plugin messaging system.

```
┌──────────────────────────────────────────────────┐
│ zellij                                           │
│                                                  │
│  ┌──────────┐   spawns   ┌────────────────────┐  │
│  │  Daemon  │──────────→ │   HUD (floating)   │  │
│  │ (hidden) │──────┐     │   borderless h=1   │  │
│  └──────────┘      │     └────────────────────┘  │
│                    │                             │
│                    └───→ ┌────────────────────┐  │
│                          │ Tooltip (floating) │  │
│                          │ bottom-right       │  │
│                          └────────────────────┘  │
└──────────────────────────────────────────────────┘
```

## Roles

### Daemon

Loaded by the user via `load_plugins`. Immediately hides itself and listens for mode changes. When the user switches away from the base mode, the Daemon spawns HUD and Tooltip panes. It never becomes visible.

### HUD

A borderless floating pane (height = 1 row) that displays the status bar. Renders [widgets](Built-in-Widgets) according to [format strings](Styles#layout). Automatically follows the active tab. Closes itself when the user returns to the base mode.

### Tooltip

A floating pane that displays context-aware keybinding hints for the current mode. Dynamically resizes based on the number of keybindings. Closes itself on base mode.

## Why three roles?

zellij's plugin API has constraints that prevent a single pane from acting as a passive status bar:

- **`show_self(true)` steals focus** — unusable for passive display that shouldn't interrupt the user
- **`hide_self()` blocks event delivery** — a hidden plugin stops receiving mode changes, so the daemon must be a separate instance from the display panes
- **`pipe_message_to_plugin` with `zellij:OWN_URL`** spawns a new instance of the same plugin without stealing focus — this is how the Daemon creates HUD and Tooltip

## Permissions

The plugin requires: `ReadApplicationState`, `ChangeApplicationState`, `MessageAndLaunchOtherPlugins`, `RunCommands`. These are requested automatically on first load.
