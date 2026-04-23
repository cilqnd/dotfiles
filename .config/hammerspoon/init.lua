local IME_SOURCE_JA = "com.google.inputmethod.Japanese.base"
local IME_SOURCE_EN = "com.google.inputmethod.Japanese.Roman"

-- mode名に変更（色はset-mode.sh側で管理）
local MODES = {
	ja = "japanese_input", -- 日本語
	en = "english_input", -- 英数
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

-- IME変更時（遅延で切り替え完了後の状態を取得）
hs.keycodes.inputSourceChanged(function()
	hs.timer.doAfter(0.05, function()
		applyBorderMode(false)
	end)
end)

-- ウィンドウフォーカス時（補正）
hs.window.filter.default:subscribe(hs.window.filter.windowFocused, function()
	applyBorderMode(false)
end)

local function forceEnglish()
	hs.keycodes.currentSourceID(IME_SOURCE_EN)
end

local function forceEnglishSafely()
	hs.timer.doAfter(1, function()
		forceEnglish()
		applyBorderMode(true)
	end)

	hs.timer.doAfter(3, function()
		forceEnglish()
		applyBorderMode(true)
	end)
end

-- 復帰・ロック解除・ログイン時
hs.caffeinate.watcher
	.new(function(event)
		if
			event == hs.caffeinate.watcher.systemDidWake
			or event == hs.caffeinate.watcher.screensDidUnlock
			or event == hs.caffeinate.watcher.sessionDidBecomeActive
		then
			forceEnglishSafely()
		end
	end)
	:start()

-- 起動時（Hammerspoon初回ロード時）
forceEnglishSafely()
