local obj = {}
obj.__index = obj

obj.name = "ListenHub"
obj.version = "0.1"
obj.author = "td"

obj.defaultHotkeys = {
  system = {{"cmd", "alt"}, "1"},
  daw1 = {{"cmd", "alt"}, "2"},
  daw34 = {{"cmd", "alt"}, "3"},
  toggle = {{"cmd", "alt"}, "/"},
}

local SYSTEM_TARGET = {
  key = "system",
  text = "   System       (",
  index = 9,
}

local DAW1_TARGET = {
  key = "daw1",
  text = "   DAW 1-2     (",
  index = 10,
}

local DAW34_TARGET = {
  text = "   DAW 3-4     (",
}

local function appleScriptString(text)
  return text:gsub("\\", "\\\\"):gsub('"', '\\"')
end

local function menuMarkCharScript()
  return [[
set markChar to ""
try
  set rawMarkChar to value of attribute "AXMenuItemMarkChar" of currentItem
  if rawMarkChar is not missing value then
    set markChar to rawMarkChar as text
  end if
end try
]]
end

local function runAppleScript(script)
  local ok, result, err = hs.osascript.applescript(script)
  if not ok then
    hs.alert.show("ListenHub switch failed")
    print(hs.inspect(err))
  end
  return ok, result, err
end

local function selectListenHubInputByIndex(targetIndex)
  local script = string.format([[
tell application "System Events"
  tell process "Sonnox ListenHub"
    tell (menu bar item 1 of menu bar 2)
      perform action "AXPress"

      set currentItem to menu item %d of menu 1
      set itemName to name of currentItem
      %s

      perform action "AXPress" of currentItem
      return "selected=" & itemName & ";index=" & (%d as text) & ";mark=" & markChar
    end tell
  end tell
end tell
]], targetIndex, menuMarkCharScript(), targetIndex)

  return runAppleScript(script)
end

local function selectListenHubInputByContains(targetText)
  local escapedTargetText = appleScriptString(targetText)
  local script = string.format([[
tell application "System Events"
  tell process "Sonnox ListenHub"
    tell (menu bar item 1 of menu bar 2)
      perform action "AXPress"

      repeat with i from 1 to count of menu items of menu 1
        try
          set currentItem to menu item i of menu 1
          set itemName to name of currentItem
          if itemName contains "%s" then
            %s

            perform action "AXPress" of currentItem
            return "selected=" & itemName & ";index=" & (i as text) & ";mark=" & markChar
          end if
        end try
      end repeat

      return "not_found target=%s"
    end tell
  end tell
end tell
]], escapedTargetText, menuMarkCharScript(), escapedTargetText)

  return runAppleScript(script)
end

local function syncSystemDawToggleTarget(self, targetKey)
  self._activeSystemDawToggleTarget = targetKey
end

local function selectTargetWithFastFallback(self, target)
  local ok, result, err = selectListenHubInputByIndex(target.index)
  if ok then
    if target.key then
      syncSystemDawToggleTarget(self, target.key)
    end
    return ok, result, err
  end

  ok, result, err = selectListenHubInputByContains(target.text)
  if ok and target.key and type(result) == "string" and not result:match("^not_found") then
    syncSystemDawToggleTarget(self, target.key)
  end
  return ok, result, err
end

local function mergedHotkeys(mapping)
  local hotkeys = {}

  for action, binding in pairs(obj.defaultHotkeys) do
    hotkeys[action] = binding
  end

  if mapping then
    for action, binding in pairs(mapping) do
      hotkeys[action] = binding
    end
  end

  return hotkeys
end

function obj:selectSystem()
  return selectTargetWithFastFallback(self, SYSTEM_TARGET)
end

function obj:selectDaw1()
  return selectTargetWithFastFallback(self, DAW1_TARGET)
end

function obj:selectDaw34()
  return selectListenHubInputByContains(DAW34_TARGET.text)
end

function obj:toggle()
  if self._activeSystemDawToggleTarget == "system" then
    return selectTargetWithFastFallback(self, DAW1_TARGET)
  end
  if self._activeSystemDawToggleTarget == "daw1" then
    return selectTargetWithFastFallback(self, SYSTEM_TARGET)
  end

  return selectTargetWithFastFallback(self, DAW1_TARGET)
end

function obj:unbindHotkeys()
  if not self._hotkeys then
    self._hotkeys = {}
    return self
  end

  for action, binding in pairs(self._hotkeys) do
    if binding then
      binding:delete()
    end
    self._hotkeys[action] = nil
  end

  return self
end

function obj:bindHotkeys(mapping)
  local hotkeys = mergedHotkeys(mapping)

  self:unbindHotkeys()

  self._hotkeys.system = hs.hotkey.bind(hotkeys.system[1], hotkeys.system[2], function()
    self:selectSystem()
  end)

  self._hotkeys.daw1 = hs.hotkey.bind(hotkeys.daw1[1], hotkeys.daw1[2], function()
    self:selectDaw1()
  end)

  self._hotkeys.daw34 = hs.hotkey.bind(hotkeys.daw34[1], hotkeys.daw34[2], function()
    self:selectDaw34()
  end)

  self._hotkeys.toggle = hs.hotkey.bind(hotkeys.toggle[1], hotkeys.toggle[2], function()
    self:toggle()
  end)

  return self
end

return obj
