# Widget Types

Widgets are the building blocks of the status bar. They are referenced by `{name}` tokens in [format strings](Styles#layout). There are two types: **text** and **command**.

## Common structure

Every widget ([built-in](Built-in-Widgets) and [custom](Custom-Widgets)) has the following style keys:

| Key | Description |
|-----|-------------|
| `{name}_fg` | Foreground [color](Color-Values) |
| `{name}_bg` | Background [color](Color-Values). Empty = inherit `bar_bg` |
| `{name}_attr` | Text decoration: `"bold"`, `"italic"`, `"bold,italic"`, or `""` |
| `{name}_format` | Format template with widget-specific placeholders (see below) |

All format templates support `{widget_name}` references to embed other widgets inline (recursive, max depth 5).

## Text widget

Static text content. Identified by the presence of a `{name}_content` key.

| Key | Description |
|-----|-------------|
| `{name}_content` | The static text to display |

The default format is `"{content}"`, where `{content}` is replaced by the value of `_content`.

## Command widget

Executes a shell command and displays its output. Identified by the presence of a `{name}_command` key. Hidden when the command fails (exit_code != 0) or stdout is empty.

| Key | Description |
|-----|-------------|
| `{name}_command` | Shell command to run |
| `{name}_interval` | Execution interval in seconds (default: `10`) |

The default format is `"{stdout}"`. `{exit_code}` is also available.

## Widget name restrictions

Widget names must not match reserved names: `mode`, `session`, `tab_active`, `tab_inactive`, `tabs`, `cwd`, `bar`, `tooltip`, `palette`, `format`, `enable`, `theme`, `style`, `base_mode`, `mode_accent`, `mode_content`.
