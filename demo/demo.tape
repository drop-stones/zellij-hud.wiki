# VHS tape for zellij-hud demo
# Records mode switching: HUD and Tooltip appear/disappear on mode change
#
# Prerequisites:
#   - zellij-hud configured in your zellij config.kdl via load_plugins
#   - vhs installed (nix-config includes it in dev/vhs)
#
# Usage:
#   vhs demo/demo.tape

Output demo/demo.gif

Set Shell "bash"
Set FontSize 14
Set Width 1200
Set Height 600
Set Theme "TokyoNight"
Set Padding 0

# Start zellij (hidden from recording)
Hide
Type "zellij --layout demo/layout.kdl"
Enter
Sleep 3s
Show

# Start in locked mode — HUD is hidden
Sleep 1s

# Ctrl+g → normal mode: HUD and Tooltip appear
Ctrl+g
Sleep 1s

# p → pane mode, v → split right (auto returns to locked)
Type "p"
Sleep 1s
Type "v"
Sleep 1.5s

# Ctrl+g → normal, p → pane mode, s → split down (auto returns to locked)
Ctrl+g
Sleep 0.5s
Type "p"
Sleep 1s
Type "s"
Sleep 1.5s

# Ctrl+g → normal, move focus between panes
Ctrl+g
Sleep 0.5s
Type "h"
Sleep 0.5s
Type "l"
Sleep 0.5s
Type "j"
Sleep 0.5s
Escape
Sleep 1s

# Ctrl+g → normal, t → tab mode, n → new tab (auto returns to locked)
Ctrl+g
Sleep 0.5s
Type "t"
Sleep 1s
Type "n"
Sleep 1.5s

# Ctrl+g → normal, H/L → switch tabs
Ctrl+g
Sleep 0.5s
Type "H"
Sleep 0.5s
Type "L"
Sleep 0.5s
Escape
Sleep 1s
