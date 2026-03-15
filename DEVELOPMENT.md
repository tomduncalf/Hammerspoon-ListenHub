# Development

## Repo Layout

This repo is itself the installable Spoon bundle:

```text
ListenHub.spoon/
  init.lua
  README.md
  DEVELOPMENT.md
  package.sh
```

Users install it directly at:

```text
~/.hammerspoon/Spoons/ListenHub.spoon
```

## Local Development

- Edit files directly in this repo.
- Reload Hammerspoon to test changes.
- Your personal `~/.hammerspoon/init.lua` should load the Spoon with:

```lua
hs.loadSpoon("ListenHub")
spoon.ListenHub:bindHotkeys()
```

## Packaging

Build a release archive with:

```sh
sh package.sh
```

That creates:

```text
dist/ListenHub.spoon.zip
```

The archive should unpack to:

```text
ListenHub.spoon/
  init.lua
```

## Implementation Notes

- `System` and `DAW 1-2` use fixed ListenHub menu indices for speed.
- `DAW 3-4` still uses text matching.
- If direct index selection fails, the Spoon falls back to matching menu item text.
- The toggle assumes ListenHub is currently on `System` when its cached state is empty.
