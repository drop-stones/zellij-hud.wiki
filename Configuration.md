# Configuration

All settings are optional. Place them inside the plugin block:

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

## Global

| Key | Default | Description |
|-----|---------|-------------|
| `theme` | `"system"` | Theme preset — see [Themes](Themes) |
| `style` | `"simple"` | Style preset — see [Styles](Styles) |
| `enable_status_bar` | `"true"` | Show/hide the floating status bar |
| `enable_tooltip` | `"true"` | Show/hide the which-key tooltip |

The base mode (when the HUD hides) is auto-detected from keybindings — the most frequent `SwitchToMode` target is treated as the home mode.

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
