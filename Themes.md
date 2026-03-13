# Themes

## Presets

| Name | Description |
|------|-------------|
| `tokyonight` | Tokyo Night (default) |
| `catppuccin-mocha` | Catppuccin Mocha |
| `nord` | Nord |
| `gruvbox-dark` | Gruvbox Dark |

Set via the `theme` key in the plugin block:

```kdl
load_plugins {
    "file:/path/to/zellij-hud.wasm" {
        theme "catppuccin-mocha"
    }
}
```

For fine-grained color customization, see [Color Overrides](Configuration#color-overrides) and [Palette Overrides](Configuration#palette-overrides).
