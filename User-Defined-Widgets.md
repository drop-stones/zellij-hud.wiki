# User-Defined Widgets

You can define custom widgets and reference them by `{NAME}` in [format strings](Styles#layout). See [Color Values](Color-Values) for accepted color types.

## Command widget

Runs a shell command and displays its output.

```kdl
NAME_command "..."          // shell command to run
NAME_fg "..."
NAME_bg ""
NAME_attr ""
NAME_format "{stdout}"      // template with {stdout}, {exit_code} placeholders
NAME_interval "10"          // execution interval in seconds
```

Hidden when the command fails (exit_code != 0) or stdout is empty.

Legacy `command_NAME_*` prefix is also accepted.

**Preset command widgets** (defined by style preset, overridable): `time`, `date`, `memory`, `git_branch`

## Text widget

Displays static text.

```kdl
NAME_content "..."          // static content string
NAME_fg "..."
NAME_bg ""
NAME_attr ""
NAME_format "{content}"     // template with {content} placeholder
```

Legacy `text_NAME_*` prefix is also accepted.

**Preset text widgets** (defined by style preset, overridable):

| Style | Widgets |
|-------|---------|
| simple | `sep` (thin `\|` divider) |
| powerline | `pl_right`, `pl_left`, `pl_thin` (arrow separators), `ta_in`, `ta_out`, `ti_in`, `ti_out` (tab arrows) |
| bubble | `pill_left`, `pill_right` (pill edges), `gap` (spacer), `sess_icon`, `cwd_icon`, `git_icon`, `mem_icon`, `time_icon`, `date_icon` (icon badges) |
| minimal | *(none)* |

## Widget type detection

- `NAME_command` key present → command widget
- `NAME_content` key present → text widget
- Widget names must not match reserved prefixes: `mode`, `session`, `tab_active`, `tab_inactive`, `tabs`, `cwd`, `bar`, `tooltip`, `palette`, `format`, `enable`, `theme`, `style`, `base_mode`, `mode_accent`, `mode_content`
