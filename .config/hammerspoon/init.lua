local IME_SOURCE_JA = "com.google.inputmethod.Japanese.base"

local COLORS = {
  ja = "0xffffb3c1",  -- 日本語（無色）
  en = "0xff9a9ac2",  -- 英数（紫）
}

local BORDERS_PATH = "/opt/homebrew/bin/borders"

local lastState = nil

local function isJapanese()
  return hs.keycodes.currentSourceID() == IME_SOURCE_JA
end

local function applyBorderColor(force)
  local state = isJapanese() and "ja" or "en"

  -- 同じ状態なら何もしない（超重要）
  if not force and state == lastState then
    return
  end

  lastState = state

  local active = COLORS[state]

  hs.task.new(BORDERS_PATH, nil, {
    "active_color=" .. active,
  }):start()
end

-- IME変更時（保険）
hs.keycodes.inputSourceChanged(function()
  applyBorderColor(false)
end)

-- ウィンドウ切替時にも補正（これが効く）
hs.window.filter.default:subscribe(
  hs.window.filter.windowFocused,
  function()
    applyBorderColor(false)
  end
)

-- 起動時
applyBorderColor(true)

-- hs.alert.show("IME × borders ready")
