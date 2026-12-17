# Configuration

zellij-hud requires **zellij 0.46.0+**. All settings are optional. Place them inside the plugin block:

```kdl
plugins {
    zellij-hud location="https://github.com/drop-stones/zellij-hud/releases/latest/download/zellij-hud.wasm" {
        style "powerline"
        theme "catppuccin-mocha"
    }
}

load_plugins {
    "zellij-hud"
}
```

> [!IMPORTANT]
> Keep the alias name `zellij-hud`: the plugin opens its status bar and tooltip popups through this alias.

## Global

| Key | Default | Description |
|-----|---------|-------------|
| `theme` | `"system"` | Theme preset — see [Themes](Themes) |
| `style` | `"simple"` | Style preset — see [Styles](Styles) |
| `enable_status_bar` | `"true"` | Show/hide the status bar |
| `enable_tooltip` | `"true"` | Show/hide the which-key tooltip |

The base mode (when the HUD hides) is zellij's own base mode (`default_mode`, e.g. `Locked` with unlock-first keybindings).

### Zellij's built-in mode hints

When some bars are hidden with `hide-bars`, zellij shows its own keybinding popup in the bottom-right corner, which stacks with zellij-hud's tooltip. Set `mode_hints_when_bars_hidden false` in your zellij config to use only zellij-hud's tooltip, or `enable_tooltip "false"` to keep zellij's hints and use zellij-hud as a status bar only.

## Pages

- [Colors](Colors) — color system and theming
  - [Color Values](Color-Values) — accepted color value types
  - [Themes](Themes) — theme presets, palette, palette overrides, mode accent colors
- [Status Bar](Status-Bar) — status bar configuration
  - [Styles](Styles) — style presets, layout format strings
  - [Widget Types](Widget-Types) — text and command widget type definitions
  - [Built-in Widgets](Built-in-Widgets) — mode, session, tabs, cwd, time, date, memory, git_branch
  - [Custom Widgets](Custom-Widgets) — define your own widgets
- [Tooltip](Tooltip) — which-key tooltip configuration
