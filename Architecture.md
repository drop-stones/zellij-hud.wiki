# Architecture

## Overview

zellij-hud is a single WASM binary (`zellij-tile = "0.46.0"`) that runs in three roles. The status bar (HUD) and the tooltip are zellij **info popups**: unfocused overlays that only the client who opened them can see.

```
┌──────────────────────────────────────────────────┐
│ zellij (one client)                              │
│                                                  │
│  ┌──────────┐   opens    ┌────────────────────┐  │
│  │  Daemon  │──────────→ │  Tooltip (popup)   │  │
│  │(background)──────┐    │  above the HUD     │  │
│  └──────────┘      │     └────────────────────┘  │
│                    └───→ ┌────────────────────┐  │
│                          │   HUD (popup)      │  │
│                          │   bottom row       │  │
│                          └────────────────────┘  │
└──────────────────────────────────────────────────┘
```

## Roles

### Daemon

Loaded via `load_plugins`. zellij runs one Daemon instance per connected client, in the background. When its client switches away from the base mode, the Daemon opens the tooltip and the HUD as popups through the `zellij-hud` alias. It also runs the command widgets (`time`, `git_branch`, ...) and forwards their output and the current directory to the HUD.

### HUD

An info popup on the bottom row that displays the status bar. Renders [widgets](Built-in-Widgets) according to [format strings](Styles#layout). Closes itself when its client returns to the base mode.

### Tooltip

An info popup with context-aware keybinding hints for the current mode, stacked right above the HUD. Resizes itself on mode changes and closes itself on the base mode.

## Why popups?

- **They never take focus**: `show_self(true)` would steal focus, which a passive display must not do.
- **They follow the client**: zellij carries info popups to whichever tab the client switches to. Floating panes, used before 0.3.0, belong to a single tab and had to move themselves after every tab switch, which flickered.
- **They are per client**: each client sees only its own HUD and tooltip in a shared session.

zellij's popup API cannot open "itself" by URL, so the Daemon opens its popups through the plugin alias. This is why the alias must be named `zellij-hud`.

## Permissions

The plugin requires `ReadApplicationState`, `ChangeApplicationState`, `MessageAndLaunchOtherPlugins` and `RunCommands`. zellij asks for them on first load; the popups reuse the same grant.
