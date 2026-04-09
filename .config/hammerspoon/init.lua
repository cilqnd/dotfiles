-- =========================================
-- IME × JankyBorders 連携（最終版）
-- =========================================

-- ===== 設定 =====
local IME_SOURCE_JA = "com.google.inputmethod.Japanese.base"

local COLORS = {
  ja = "0xffff5555",  -- 日本語（赤）
  en = "0xff4da3ff",  -- 英数（青）
  inactive = "0xff494d64"
}

local BORDER_CONFIG = {
  width = "6.0",
  style = "round"
}

-- ===== borders パス解決 =====
local function fileExists(path)
  if not path then return false end
  local f = io.open(path, "r")
  if f then f:close() return true end
  return false
end

local function resolveBordersPath()
  local candidates = {
    os.getenv("BORDERS_PATH"),
    "/opt/homebrew/bin/borders",
    "/usr/local/bin/borders"
  }

  for _, path in ipairs(candidates) do
    if fileExists(path) then
      return path
    end
  end

  -- fallback: which
  local handle = io.popen("which borders 2>/dev/null")
  if handle then
    local result = handle:read("*a")
    handle:close()
    local path = result:gsub("%s+", "")
    if path ~= "" then
      return path
    end
  end

  error("❌ borders not found")
end

local BORDERS_PATH = resolveBordersPath()

-- ===== IME判定 =====
local function currentSourceID()
  return hs.keycodes.currentSourceID()
end

local function isJapanese()
  return currentSourceID() == IME_SOURCE_JA
end

-- ===== borders適用 =====
local function applyBorderColor()
  local active = isJapanese() and COLORS.ja or COLORS.en

  hs.task.new(BORDERS_PATH, nil, {
    "active_color=" .. active,
    "inactive_color=" .. COLORS.inactive,
    "width=" .. BORDER_CONFIG.width,
    "style=" .. BORDER_CONFIG.style,
  }):start()
end

-- ===== イベント =====

-- IME切替時
hs.keycodes.inputSourceChanged(function()
  applyBorderColor()
end)

-- 起動時にも反映
applyBorderColor()

-- 手動リロード
hs.hotkey.bind({ "cmd", "alt", "ctrl" }, "R", function()
  hs.reload()
end)

hs.alert.show("IME × borders ready")
