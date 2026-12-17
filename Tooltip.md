# Tooltip

The which-key tooltip displays context-aware keybinding hints. It appears alongside the [status bar](Status-Bar) when you switch modes and dynamically resizes based on the number of keybindings.

With a bottom `tooltip_position` the tooltip sits right above the status bar; with a top position it sits in that top corner. It stays visible in text input modes (renaming a tab, pane or session, entering a search term) and lists the few keys available there. When back keys lead to different modes they are shown separately, e.g. `⎋ +tab  ⏎ +locked`.

See [Color Values](Color-Values) for accepted color types.

| Key | Default | Description |
|-----|---------|-------------|
| `tooltip_key_color` | `"cyan"` | Keybinding color |
| `tooltip_separator_color` | `"dim"` | Separator arrow color |
| `tooltip_description_color` | `"fg"` | Action description color |
| `tooltip_mode_color` | `"accent"` | Mode name color |
| `tooltip_bg` | `""` | Tooltip background |
| `tooltip_border_color` | `"dim"` | Border color |
| `tooltip_separator` | `"➜"` | Separator character between key and description |
| `tooltip_position` | `"bottom-right"` | Position: `"bottom-right"`, `"bottom-left"`, `"top-right"`, `"top-left"` |
| `tooltip_title` | `"{mode}"` | Title text |
| `tooltip_border` | `"true"` | Show border |
