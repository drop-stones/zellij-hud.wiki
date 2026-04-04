# Built-in Widgets

All widgets share a common set of style keys. [Color values](Color-Values) are accepted for `_fg` and `_bg` keys.

```
{widget}_fg "{color}"          // foreground color
{widget}_bg "{color}"          // background color (empty = inherit bar_bg)
{widget}_attr "{decorations}"  // "bold", "italic", "bold,italic", or ""
```

Some widgets also have a `_format` key — a template string with placeholders specific to that widget.

## mode

| Key | Default (simple) | Description |
|-----|-------------------|-------------|
| `mode_fg` | `"accent"` | Foreground color |
| `mode_bg` | `""` | Background color |
| `mode_attr` | `"bold"` | Text decoration |
| `mode_format` | `" {content} "` | Format template (`{content}` placeholder) |

Per-mode display text (overridable per mode):

```kdl
mode_content_normal "󰍀 NORMAL"
mode_content_locked "󰌾 LOCKED"
mode_content_pane "󰘖 PANE"
mode_content_tab "󰓩 TAB"
mode_content_resize "󰩨 RESIZE"
mode_content_move "󰆾 MOVE"
mode_content_scroll "󰠶 SCROLL"
mode_content_search "󰍉 SEARCH"
mode_content_enter_search "󰍉 SEARCH"
mode_content_rename_tab "󰏫 RENAME TAB"
mode_content_rename_pane "󰏫 RENAME PANE"
mode_content_session "󱂬 SESSION"
mode_content_prompt "󰘥 PROMPT"
mode_content_tmux "󰰣 TMUX"
```

Style presets may override these (e.g., minimal uses lowercase: `"󰍀 normal"`).

## session

| Key | Default (simple) | Description |
|-----|-------------------|-------------|
| `session_fg` | `"cyan"` | Foreground color |
| `session_bg` | `""` | Background color |
| `session_attr` | `""` | Text decoration |
| `session_format` | `" 󰆍 {name} "` | Format template (`{name}` placeholder) |

## tabs

| Key | Default (simple) | Description |
|-----|-------------------|-------------|
| `tab_active_fg` | `"fg"` | Active tab foreground |
| `tab_active_bg` | `""` | Active tab background |
| `tab_active_attr` | `"bold"` | Active tab decoration |
| `tab_inactive_fg` | `"dim"` | Inactive tab foreground |
| `tab_inactive_bg` | `""` | Inactive tab background |
| `tab_inactive_attr` | `""` | Inactive tab decoration |
| `tab_format` | `" {name}"` | Tab format (fallback for both active/inactive) |
| `tab_active_format` | | Overrides `tab_format` for active tabs |
| `tab_inactive_format` | | Overrides `tab_format` for inactive tabs |
| `tab_sync_indicator` | `"🔗"` | Sync indicator character |
| `tab_fullscreen_indicator` | `"⛶"` | Fullscreen indicator character |

**Inter-tab separator** (rendered between consecutive tabs):

| Key | Default | Description |
|-----|---------|-------------|
| `tab_separator` | `""` | Separator text (e.g., `" • "` for minimal) |
| `tab_separator_fg` | `"dim"` | Separator foreground |
| `tab_separator_bg` | `""` | Separator background |
| `tab_separator_attr` | `""` | Separator decoration |

**Tab format placeholders**: `{name}`, `{index}`, `{sync_indicator}`, `{fullscreen_indicator}`, plus `{WIDGET_NAME}` references for powerline arrows.

### Tab sub-placeholder styles

Each tab sub-placeholder (index, name, sync, fullscreen) can have its own style override and format template. When a style override has empty fields, those fields inherit from the parent tab style.

**Index**:

| Key | Default | Description |
|-----|---------|-------------|
| `tab_active_index_fg` | | Active index foreground |
| `tab_active_index_bg` | | Active index background |
| `tab_active_index_attr` | | Active index decoration |
| `tab_active_index_format` | | Active index format (`{content}` placeholder) |
| `tab_inactive_index_fg` | | Inactive index foreground |
| `tab_inactive_index_bg` | | Inactive index background |
| `tab_inactive_index_attr` | | Inactive index decoration |
| `tab_inactive_index_format` | | Inactive index format |

**Name**:

| Key | Default | Description |
|-----|---------|-------------|
| `tab_active_name_format` | | Active name format (`{content}` placeholder) |
| `tab_inactive_name_format` | | Inactive name format |

**Sync indicator**:

| Key | Default | Description |
|-----|---------|-------------|
| `tab_active_sync_fg` | `"accent"` | Active sync foreground |
| `tab_active_sync_bg` | `""` | Active sync background |
| `tab_active_sync_attr` | `""` | Active sync decoration |
| `tab_active_sync_format` | `" {content} "` | Active sync format (`{content}` placeholder) |
| `tab_inactive_sync_format` | `" {content} "` | Inactive sync format |

**Fullscreen indicator**:

| Key | Default | Description |
|-----|---------|-------------|
| `tab_active_fullscreen_fg` | `"accent"` | Active fullscreen foreground |
| `tab_active_fullscreen_bg` | `""` | Active fullscreen background |
| `tab_active_fullscreen_attr` | `""` | Active fullscreen decoration |
| `tab_active_fullscreen_format` | `" {content} "` | Active fullscreen format (`{content}` placeholder) |
| `tab_inactive_fullscreen_format` | `" {content} "` | Inactive fullscreen format |

## cwd

| Key | Default (simple) | Description |
|-----|-------------------|-------------|
| `cwd_fg` | `"cyan"` | Foreground color |
| `cwd_bg` | `""` | Background color |
| `cwd_attr` | `""` | Text decoration |
| `cwd_format` | `" 󰉋 {cwd} "` | Format template (`{cwd}` placeholder) |

When the current directory is `$HOME`, it is displayed as `~`.
