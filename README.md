# ListenHub Spoon

This Spoon switches Sonnox ListenHub inputs with Hammerspoon hotkeys.

## Prerequisites

- Hammerspoon installed
- Hammerspoon granted macOS Accessibility access
- Sonnox ListenHub running

## Install

Copy or clone `ListenHub.spoon` into:

```text
~/.hammerspoon/Spoons/ListenHub.spoon
```

Then add this to your `~/.hammerspoon/init.lua` and reload Hammerspoon:

```lua
hs.loadSpoon("ListenHub")
spoon.ListenHub:bindHotkeys()
```

## Configure

`spoon.ListenHub:bindHotkeys()` with no arguments binds the default shortcuts:

- `cmd` + `alt` + `1` -> `System`
- `cmd` + `alt` + `2` -> `DAW 1-2`
- `cmd` + `alt` + `3` -> `DAW 3-4`
- `cmd` + `alt` + `/` -> toggle `System` / `DAW 1-2`

You can override any subset of the defaults:

```lua
hs.loadSpoon("ListenHub")
spoon.ListenHub:bindHotkeys({
  toggle = {{"cmd", "shift"}, "/"},
})
```

Unspecified actions keep their default bindings.

Supported mapping keys:

- `system`
- `daw1`
- `daw34`
- `toggle`

## Use

With the defaults installed:

- Press `cmd` + `alt` + `1` to switch ListenHub to `System`.
- Press `cmd` + `alt` + `2` to switch ListenHub to `DAW 1-2`.
- Press `cmd` + `alt` + `3` to switch ListenHub to `DAW 3-4`.
- Press `cmd` + `alt` + `/` to toggle between `System` and `DAW 1-2`.

## Notes

- `System` and `DAW 1-2` use fixed ListenHub menu indices for speed.
- If direct index selection fails, the Spoon falls back to matching the menu item text.
- The first toggle after a reload assumes ListenHub is currently on `System`.

Development and packaging notes live in `DEVELOPMENT.md`.
