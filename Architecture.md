# Architecture

Single WASM binary, three roles:

1. **Daemon** — loaded by the user, hides itself. Spawns HUD and Tooltip panes on mode change.
2. **HUD** — floating status bar at the bottom. Closes itself when returning to base mode.
3. **Tooltip** — floating which-key hints at the bottom-right. Dynamically resizes on mode change.
