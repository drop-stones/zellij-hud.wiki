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
| `style` | `"simple"` | Style preset: `"simple"`, `"minimal"`, `"powerline"`, `"bubble"` |
| `enable_status_bar` | `"true"` | Show/hide the floating status bar |
| `enable_tooltip` | `"true"` | Show/hide the which-key tooltip |

The base mode (when the HUD hides) is auto-detected from keybindings — the most frequent `SwitchToMode` target is treated as the home mode.

### Style presets

Style presets control format strings, widget styles, and default text widgets. All visual differences between styles are expressed purely through config — no rendering branches.

| Style | Description |
|-------|-------------|
| **simple** | Flat look with thin `\|` separators and icons |
| **minimal** | Dotbar style with mode left, tabs centered, time right |
| **powerline** | Triangle arrow separators with colored backgrounds |
| **bubble** | Rounded pill segments with two-tone icon badges |

![simple](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/simple.png)
![minimal](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/minimal.png)
![powerline](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/powerline.png)
![bubble](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/bubble.png)

See [`examples/`](https://github.com/drop-stones/zellij-hud/tree/main/examples) for fully explicit config files for each style.

## Layout

| Key | Default (simple) | Description |
|-----|-------------------|-------------|
| `format_left` | `"{mode}{sep}{session}{sep}{tabs}"` | Left section format string |
| `format_center` | `""` | Center section (absolute centering) |
| `format_right` | `"{cwd}{git_branch}{sep}{memory}{sep}{time}"` | Right section format string |
| `bar_bg` | `"bg"` | Status bar background color |

- `{NAME}` tokens reference built-in or user-defined widgets — see [Widgets](Widgets)
- Widgets can reference other widgets in their format templates (recursive, max depth 5)
- Spaces between tokens are literal
- `format_center` content is placed at the exact horizontal midpoint; left/right sections fill remaining space

## Color values

All color keys accept the following value types:

| Type | Example | Description |
|------|---------|-------------|
| Palette name | `"blue"`, `"dim"`, `"surface"` | One of the 12 palette colors — see [Themes](Themes#palette) |
| Hex | `"#7aa2f7"` | RGB hex color |
| 8-bit | `"8bit:123"` | 8-bit terminal color |
| `"accent"` | | Mode-dependent accent color — see [Themes](Themes#mode-accent-colors) |
| `"prev_bg"` | | Background color of preceding rendered text |
| `"next_bg"` | | Background color of following rendered text |
| `""` (empty) | | No color (inherits bar_bg for backgrounds) |

`prev_bg` and `next_bg` are positional color references — useful for powerline-style arrow separators that need to match adjacent widget backgrounds.
