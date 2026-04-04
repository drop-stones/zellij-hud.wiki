# Color Values

All color keys across [widgets](Status-Bar), [themes](Themes), and the [tooltip](Tooltip) accept the following value types:

| Type | Example | Description |
|------|---------|-------------|
| Palette name | `"blue"`, `"dim"`, `"surface"` | One of the 12 [palette](Themes#palette) colors |
| Hex | `"#7aa2f7"` | RGB hex color |
| 8-bit | `"8bit:123"` | 8-bit terminal color |
| `"accent"` | | Mode-dependent accent color — see [Mode accent colors](Themes#mode-accent-colors) |
| `"prev_bg"` | | Background color of preceding rendered text |
| `"next_bg"` | | Background color of following rendered text |
| `""` (empty) | | No color (inherits `bar_bg` for backgrounds) |

## Positional color references

`prev_bg` and `next_bg` resolve to the background color of the adjacent rendered text. These are primarily useful for powerline-style arrow separators that need to match the background of neighboring widgets.

For example, a right-pointing arrow separator between two widgets:

```kdl
// Arrow takes prev widget's bg as its fg, next widget's bg as its bg
pl_right_content ""
pl_right_fg "prev_bg"
pl_right_bg "next_bg"
```
