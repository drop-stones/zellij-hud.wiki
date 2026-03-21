# Configuration

All settings are optional. Place them inside the plugin block:

```kdl
plugins {
    zellij-hud location="https://github.com/drop-stones/zellij-hud/releases/latest/download/zellij-hud.wasm" {
        theme "catppuccin-mocha"
        format_left "{mode} | {session} | {tabs}"
        format_right "{cwd} | {date} | {time}"
        enable_status_bar true
        enable_tooltip true
        base_mode "auto"
    }
}

load_plugins {
    "zellij-hud"
}
```

## General

| Key | Default | Description |
|-----|---------|-------------|
| `theme` | `"system"` | Theme preset (`system`, `tokyonight`, `catppuccin-mocha`, `nord`, `gruvbox-dark`) |
| `format_left` | `"{session} \| {mode} \| {tabs}"` | Left side format string |
| `format_right` | `"{cwd} \| {memory} \| {date} \| {time}"` | Right side format string |
| `separator` | `"│"` | Separator character between segments |
| `timezone` | `0` | Timezone offset in hours (auto-detected at startup) |
| `enable_status_bar` | `true` | Show/hide the floating status bar |
| `enable_tooltip` | `true` | Show/hide the which-key tooltip |
| `base_mode` | `"auto"` | Base mode detection: `"auto"`, `"locked"`, or `"normal"` |

## Format Placeholders

| Placeholder | Description |
|-------------|-------------|
| `{session}` | Session name |
| `{mode}` | Current input mode with icon |
| `{tabs}` | Tab list (active tab highlighted) |
| `{cwd}` | Current working directory (basename) |
| `{date}` | Current date |
| `{time}` | Current time |
| `{memory}` | Memory usage percentage |

## Base Mode

The base mode determines when the HUD hides. Set to `"auto"` (default) to auto-detect from keybindings (the mode that other modes switch back to most frequently), or override explicitly:

```kdl
base_mode "locked"   // for locked-centric keybind setups
base_mode "normal"   // for normal-centric keybind setups
base_mode "auto"     // auto-detect from keybindings (default)
```

## Color Overrides

Colors accept hex values (`#RRGGBB`) or palette names (`fg`, `dim`, `red`, `green`, `yellow`, `blue`, `magenta`, `cyan`, `orange`).

### Priority

```
color_* override > palette_* override > theme preset > system default
```

### Status bar colors

| Key | Default (palette) |
|-----|-------------------|
| `color_session` | `cyan` |
| `color_mode` | `blue` |
| `color_tab_active` | `fg` |
| `color_tab_inactive` | `dim` |
| `color_cwd` | `cyan` |
| `color_date` | `magenta` |
| `color_time` | `blue` |
| `color_memory` | `green` |
| `color_separator` | `dim` |

### Tooltip colors

| Key | Default (palette) |
|-----|-------------------|
| `color_tooltip_key` | `cyan` |
| `color_tooltip_arrow` | `dim` |
| `color_tooltip_action` | `magenta` |
| `color_tooltip_mode` | `blue` |

### Per-mode colors

| Key | Default (palette) |
|-----|-------------------|
| `color_mode_normal` | `green` |
| `color_mode_locked` | `dim` |
| `color_mode_pane` | `orange` |
| `color_mode_tab` | `yellow` |
| `color_mode_resize` | `red` |
| `color_mode_move` | `magenta` |
| `color_mode_scroll` | `cyan` |
| `color_mode_session` | `magenta` |
| `color_mode_search` | `yellow` |
| `color_mode_rename_tab` | `yellow` |
| `color_mode_rename_pane` | `yellow` |
| `color_mode_enter_search` | `yellow` |
| `color_mode_tmux` | `orange` |
| `color_mode_prompt` | `blue` |

## Palette Overrides

Override individual palette colors without switching themes:

```kdl
plugins {
    zellij-hud location="https://github.com/drop-stones/zellij-hud/releases/latest/download/zellij-hud.wasm" {
        theme "tokyonight"
        palette_orange "#e0af68"
        palette_dim "#3b4261"
    }
}

load_plugins {
    "zellij-hud"
}
```

Available keys: `palette_fg`, `palette_dim`, `palette_red`, `palette_green`, `palette_yellow`, `palette_blue`, `palette_magenta`, `palette_cyan`, `palette_orange`.
