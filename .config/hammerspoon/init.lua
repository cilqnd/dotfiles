-- =========================================
-- IME × JankyBorders 連携
-- 見つからない場合も Hammerspoon を落とさない版
-- =========================================

local IME_SOURCE_JA = "com.google.inputmethod.Japanese.base"

local COLORS = {
  ja = "0x00000000",  -- 日本語（無色）
  en = "0xff9a9ac2",  -- 英数（紫）
}

local function fileExists(path)
  if not path or path == "" then
    return false
  end
  local f = io.open(path, "r")
  if f then
    f:close()
    return true
  end
  return false
end

local function trim(s)
  return (s or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function commandOutput(cmd)
  local handle = io.popen(cmd)
  if not handle then
    return ""
  end
  local result = handle:read("*a")
  handle:close()
  return trim(result)
end

local function resolveBordersPath()
  local candidates = {
    -- os.getenv("BORDERS_PATH"),
    "/opt/homebrew/bin/borders",
    "/usr/local/bin/borders",
  }

  for _, path in ipairs(candidates) do
    if fileExists(path) then
      return path
    end
  end

  local whichPath = commandOutput("which borders 2>/dev/null")
  if fileExists(whichPath) then
    return whichPath
  end

  local brewPrefix = commandOutput("brew --prefix 2>/dev/null")
  if brewPrefix ~= "" then
    local brewPath = brewPrefix .. "/bin/borders"
    if fileExists(brewPath) then
      return brewPath
    end
  end

  return nil
end

local BORDERS_PATH = resolveBordersPath()

local function currentSourceID()
  return hs.keycodes.currentSourceID()
end

local function isJapanese()
  return currentSourceID() == IME_SOURCE_JA
end

local function applyBorderColor()
  if not BORDERS_PATH then
    return
  end

  local active = isJapanese() and COLORS.ja or COLORS.en

  hs.task.new(BORDERS_PATH, function() end, {
    "active_color=" .. active,
  }):start()
end

hs.keycodes.inputSourceChanged(function()
  applyBorderColor()
end)

hs.hotkey.bind({ "cmd", "alt", "ctrl" }, "R", function()
  hs.reload()
end)

if BORDERS_PATH then
  applyBorderColor()
  hs.alert.show("IME × borders ready")
else
  hs.alert.show("borders not found")
  print("[Hammerspoon] borders not found. Set BORDERS_PATH or install borders.")
end
