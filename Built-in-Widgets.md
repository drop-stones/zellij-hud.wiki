# Built-in Widgets

Built-in widgets follow the same [widget types](Widget-Types) as user-defined ones. This page documents each built-in widget's specific placeholders and defaults.

## mode

Displays the current input mode. Format placeholder `{content}` is replaced by the per-mode display text.

```kdl
// Defaults (simple)
mode_fg "accent"
mode_bg ""
mode_attr "bold"
mode_format " {content} "

// Per-mode display text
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
mode_content_rename_session "󰏫 RENAME SESSION"
mode_content_session "󱂬 SESSION"
mode_content_prompt "󰘥 PROMPT"
mode_content_tmux "󰰣 TMUX"
```

Style presets may override display text (e.g., minimal uses lowercase: `"󰍀 normal"`).

## session

Displays the zellij session name. Format placeholder: `{name}`.

```kdl
// Defaults (simple)
session_fg "cyan"
session_bg ""
session_attr ""
session_format " 󰆍 {name} "
```

## tabs

Renders the tab list. Each tab is rendered using the active or inactive format template.

### Tab format placeholders

- `{name}` — tab name
- `{index}` — tab index (1-based)
- `{sync_indicator}` — shown when tab input is synced
- `{fullscreen_indicator}` — shown when a pane is fullscreen

```kdl
// Defaults (simple)
tab_active_fg "fg"
tab_active_bg ""
tab_active_attr "bold"
tab_inactive_fg "dim"
tab_inactive_bg ""
tab_inactive_attr ""
tab_format " {name}{fullscreen_indicator}{sync_indicator}"
// tab_active_format   — overrides tab_format for active tabs
// tab_inactive_format — overrides tab_format for inactive tabs
tab_sync_indicator "🔗"
tab_fullscreen_indicator "⛶"
```

### Sub-widgets

The sub-placeholders (`{index}`, `{name}`, `{sync_indicator}`, `{fullscreen_indicator}`) are each [text widgets](Widget-Types#text-widget) with active/inactive variants. They use `{content}` as the format placeholder, where `{content}` is the resolved value of the parent placeholder.

Each sub-widget accepts `tab_{active,inactive}_{index,name,sync,fullscreen}_{fg,bg,attr,format}` (e.g. `tab_active_name_fg`). When a sub-widget has empty style fields, those fields **inherit from the parent tab style**.

```kdl
// Example: powerline-style tab index badge
tab_active_index_fg "bg"
tab_active_index_bg "blue"
tab_active_index_attr "bold"
tab_active_index_format "{content} "

tab_inactive_index_fg "bg"
tab_inactive_index_bg "dim"
tab_inactive_index_attr ""
tab_inactive_index_format "{content} "
```

Default sub-widget styles (simple):

```kdl
// Sync indicator — accent colored on active tabs
tab_active_sync_fg "accent"
tab_active_sync_bg ""
tab_active_sync_attr ""
tab_active_sync_format " {content} "
tab_inactive_sync_format " {content} "

// Fullscreen indicator — same pattern as sync
tab_active_fullscreen_fg "accent"
tab_active_fullscreen_bg ""
tab_active_fullscreen_attr ""
tab_active_fullscreen_format " {content} "
tab_inactive_fullscreen_format " {content} "
```

### Inter-tab separator

A [text widget](Widget-Types#text-widget) rendered between consecutive tabs.

```kdl
// Defaults (simple) — empty, so no separator
tab_separator_content ""
tab_separator_fg "dim"
tab_separator_bg ""
tab_separator_attr ""

// Example: minimal style uses dot separator
// tab_separator_content " • "
```

## cwd

Displays the current working directory (basename). Shows `~` when the directory is `$HOME`. Format placeholder: `{cwd}`.

```kdl
// Defaults (simple)
cwd_fg "cyan"
cwd_bg ""
cwd_attr ""
cwd_format " 󰉋 {cwd} "
```

## time

Displays the current time. Format placeholder: `{stdout}`.

```kdl
// Defaults
// command: date +%H:%M
// interval: 1
time_fg "blue"
time_bg ""
time_attr ""
time_format " 󰔛 {stdout} "
```

## date

Displays the current date. Format placeholder: `{stdout}`.

```kdl
// Defaults
// command: date +"%b %d"
// interval: 60
date_fg "magenta"
date_bg ""
date_attr ""
date_format " 󰃭 {stdout} "
```

## memory

Displays memory usage. Format placeholder: `{stdout}`.

```kdl
// Defaults
// command: free | awk '/Mem:/{printf "%.0f%%", $3/$2*100}'
// interval: 5
memory_fg "green"
memory_bg ""
memory_attr ""
memory_format " 󰍛 {stdout} "
```

## git_branch

Displays the current git branch. Hidden when not in a git repository. Format placeholder: `{stdout}`.

```kdl
// Defaults
// command: git rev-parse --abbrev-ref HEAD 2>/dev/null
// interval: 10
git_branch_fg "orange"
git_branch_bg ""
git_branch_attr ""
git_branch_format "  {stdout} "
```
