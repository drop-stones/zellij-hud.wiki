# Themes

Themes provide the 12-color palette and mode accent colors. Style presets (which control layout and widget styles) are separate — see [Configuration](Configuration#style-presets).

## Presets

| Name | Description |
|------|-------------|
| `system` | Derives colors from your zellij theme automatically (default) |
| `tokyonight` | [Tokyo Night](https://github.com/folke/tokyonight.nvim) |
| `catppuccin-mocha` | [Catppuccin Mocha](https://github.com/catppuccin/catppuccin) |
| `nord` | [Nord](https://www.nordtheme.com/) |
| `gruvbox-dark` | [Gruvbox Dark](https://github.com/morhetz/gruvbox) |

```kdl
plugins {
    zellij-hud location="https://github.com/drop-stones/zellij-hud/releases/latest/download/zellij-hud.wasm" {
        theme "catppuccin-mocha"
    }
}

load_plugins {
    "zellij-hud"
}
```

## System theme

The default `system` theme automatically derives its palette from your zellij theme configuration. No additional setup is needed — it works with any zellij theme.

- `bg` is mapped from zellij's `ribbon_unselected.base` (which corresponds to `palette.black` in zellij config)
- `surface` and `surface_bright` are auto-computed from `bg` via lightness adjustment (+10 and +20 respectively)

## Palette

Each theme defines 12 colors:

| Color | Description |
|-------|-------------|
| `fg` | Primary foreground |
| `bg` | Background |
| `dim` | Muted/secondary text |
| `surface` | Widget background layer (`bg` < `surface` < `surface_bright`) |
| `surface_bright` | Active/highlighted widget background |
| `red` | |
| `green` | |
| `yellow` | |
| `blue` | |
| `magenta` | |
| `cyan` | |
| `orange` | |

## Palette overrides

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

Available keys: `palette_fg`, `palette_bg`, `palette_dim`, `palette_surface`, `palette_surface_bright`, `palette_red`, `palette_green`, `palette_yellow`, `palette_blue`, `palette_magenta`, `palette_cyan`, `palette_orange`.

### Priority

```
palette_* override > theme preset > system default
```

## Mode accent colors

Per-mode accent color. Widgets using `"accent"` in their fg/bg change color based on the current mode. See [Color values](Configuration#color-values) for all color types.

```kdl
mode_accent_normal "blue"
mode_accent_locked "red"
mode_accent_pane "cyan"
mode_accent_tab "green"
mode_accent_resize "yellow"
mode_accent_move "orange"
mode_accent_scroll "magenta"
mode_accent_search "magenta"
mode_accent_enter_search "magenta"
mode_accent_session "cyan"
mode_accent_rename_tab "yellow"
mode_accent_rename_pane "yellow"
mode_accent_prompt "green"
mode_accent_tmux "orange"
```
