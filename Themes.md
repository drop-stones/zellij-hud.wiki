# Themes

## Presets

| Name | Description |
|------|-------------|
| `system` | Uses zellij's theme palette colors automatically (default) |
| `tokyonight` | Tokyo Night |
| `catppuccin-mocha` | Catppuccin Mocha |
| `nord` | Nord |
| `gruvbox-dark` | Gruvbox Dark |

Set via the `theme` key in the plugin block:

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

When using the `system` theme (default), zellij-hud automatically derives its color palette from your zellij theme configuration. No additional setup is needed — it works with any zellij theme.

For fine-grained color customization, see [Color Overrides](Configuration#color-overrides) and [Palette Overrides](Configuration#palette-overrides).
