# rbx-inspector

A modular Roblox asset and instance inspector for PC and mobile executors, split into `ui.lua` and `core.lua`.

## Architecture

- `ui.lua`: Responsive interface (`ViewportFrame` + `WorldModel`, 2D GUI preview holder, `•••` action modal, toasts, and compact mobile layout).
- `core.lua`: Tree navigation, search, selection highlight, audio/animation preview, hybrid VFX burst simulation, script source/decompile viewer, and export helpers.

## Run

```lua
local BASE = "https://raw.githubusercontent.com/xgg-2/rbx-inspector/main/"
local q = "?v=" .. tostring(os.time())
local ui = loadstring(game:HttpGet(BASE .. "ui.lua" .. q))()
local core = loadstring(game:HttpGet(BASE .. "core.lua" .. q))()
core(ui)
```
