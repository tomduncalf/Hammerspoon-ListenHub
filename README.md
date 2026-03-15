# ListenHub Spoon

This Spoon switches Sonnox ListenHub inputs with Hammerspoon hotkeys.

## Prerequisites

- Hammerspoon installed
- Hammerspoon granted macOS Accessibility access
- Sonnox ListenHub running

## Install

Clone or copy this repo directly into:

```text
~/.hammerspoon/Spoons/ListenHub.spoon
```

Then add this to your `~/.hammerspoon/init.lua`:

```lua
hs.loadSpoon("ListenHub")
spoon.ListenHub:bindHotkeys()
```

## Default Hotkeys

- `cmd` + `alt` + `1` -> `System`
- `cmd` + `alt` + `2` -> `DAW 1-2`
- `cmd` + `alt` + `3` -> `DAW 3-4`
- `cmd` + `alt` + `/` -> toggle `System` / `DAW 1-2`

## Custom Hotkeys

You can override any subset of the defaults:

```lua
hs.loadSpoon("ListenHub")
spoon.ListenHub:bindHotkeys({
  toggle = {{"cmd", "shift"}, "/"},
})
```

Unspecified actions keep their default bindings.

## Package for Sharing

Build a zip you can attach to a release or send directly:

```sh
sh package.sh
```

That creates:

```text
dist/ListenHub.spoon.zip
```

Recipients should unzip it so they end up with:

```text
~/.hammerspoon/Spoons/ListenHub.spoon/init.lua
```

## Notes

- `System` and `DAW 1-2` use fixed ListenHub menu indices for speed.
- If direct index selection fails, the Spoon falls back to matching the menu item text.
- The first toggle after a reload assumes ListenHub is currently on `System`.
