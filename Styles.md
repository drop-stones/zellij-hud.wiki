# Styles

Style presets control format strings, widget styles, and default text widgets. All visual differences between styles are expressed purely through config — no rendering branches.

## Presets

| Style | Description |
|-------|-------------|
| **simple** (default) | Flat look with thin `\|` separators and icons |
| **minimal** | Dotbar style with mode left, tabs centered, time right |
| **powerline** | Triangle arrow separators with colored backgrounds |
| **bubble** | Rounded pill segments with two-tone icon badges |
| **custom** | Blank slate — empty format strings, no decorative text widgets. Only [built-in widgets](Built-in-Widgets) are available. Build your layout from scratch |

![simple](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/simple.png)
![minimal](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/minimal.png)
![powerline](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/powerline.png)
![bubble](https://raw.githubusercontent.com/wiki/drop-stones/zellij-hud/screenshots/bubble.png)

See [`examples/`](https://github.com/drop-stones/zellij-hud/tree/main/examples) for fully explicit config files for each style.

## Layout

Format strings define what appears in each section of the status bar. `{NAME}` tokens reference [built-in](Built-in-Widgets) or [user-defined](User-Defined-Widgets) widgets.

| Key | Default (simple) | Description |
|-----|-------------------|-------------|
| `format_left` | `"{mode}{sep}{session}{sep}{tabs}"` | Left section format string |
| `format_center` | `""` | Center section (absolute centering) |
| `format_right` | `"{cwd}{git_branch}{sep}{memory}{sep}{time}"` | Right section format string |
| `bar_bg` | `"bg"` | Status bar background [color](Color-Values) |

- Widgets can reference other widgets in their format templates (recursive, max depth 5)
- Spaces between tokens are literal
- `format_center` content is placed at the exact horizontal midpoint; left/right sections fill remaining space
