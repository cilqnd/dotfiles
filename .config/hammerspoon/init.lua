local IME_SOURCE_JA = "com.google.inputmethod.Japanese.base"

-- mode名に変更（色はset-mode.sh側で管理）
local MODES = {
  ja = "japanese_input",  -- 日本語
  en = "english_input",  -- 英数
}

local SET_MODE_PATH = os.getenv("HOME") .. "/.config/borders/set-mode.sh"

local lastState = nil

local function isJapanese()
  return hs.keycodes.currentSourceID() == IME_SOURCE_JA
end

local function applyBorderMode(force)
  local state = isJapanese() and "ja" or "en"

  -- 同じ状態なら何もしない（重要）
  if not force and state == lastState then
    return
  end

  lastState = state

  local mode = MODES[state]

  -- set-mode.sh を呼ぶ
  hs.task.new(SET_MODE_PATH, nil, { mode }):start()
end

-- IME変更時
hs.keycodes.inputSourceChanged(function()
  applyBorderMode(false)
end)

-- ウィンドウフォーカス時（補正）
hs.window.filter.default:subscribe(
  hs.window.filter.windowFocused,
  function()
    applyBorderMode(false)
  end
)

-- 起動時
applyBorderMode(true)
