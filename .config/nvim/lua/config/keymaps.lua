local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- 間違ってても閉じないように
keymap("n", "ZQ", "<Nop>", opts)
keymap("n", "ZZ", "<Nop>", opts)

-- buffer 移動
keymap("n", "[b", "<CMD>bprevious<CR>", opts)
keymap("n", "]b", "<CMD>bnext<CR>", opts)

-- quickfix 移動
keymap("n", "[Q", "<CMD>cfirst<CR>", opts)
keymap("n", "]Q", "<CMD>clast<CR>", opts)
-- locationlist 移動
keymap("n", "[L", "<CMD>lfirst<CR>", opts)
keymap("n", "]L", "<CMD>llast<CR>", opts)

-- diagnostic
keymap("n", "<Leader>dq", vim.diagnostic.setqflist, opts)
keymap("n", "<Leader>dl", vim.diagnostic.setloclist, opts)
keymap("n", "<Leader>e", function()
	vim.diagnostic.open_float({ border = "rounded", prefix = " ", source = "if_many" })
end, opts)
keymap("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, opts)
keymap("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, opts)

-- tab 移動
keymap("n", "[t", "<CMD>tabprevious<CR>", opts)
keymap("n", "]t", "<CMD>tabnext<CR>", opts)
keymap("n", "<Leader>1", "1gt", opts)
keymap("n", "<Leader>2", "2gt", opts)
keymap("n", "<Leader>3", "3gt", opts)
keymap("n", "<Leader>4", "4gt", opts)
keymap("n", "<Leader>5", "5gt", opts)
keymap("n", "<Leader>6", "6gt", opts)
keymap("n", "<Leader>7", "7gt", opts)
keymap("n", "<Leader>8", "8gt", opts)
keymap("n", "<Leader>9", "9gt", opts)
keymap("n", "<Leader>0", "0gt", opts)

keymap("n", "<Leader>dd", "<CMD>Oil<CR>", opts)

-- カレントバッファ以外閉じる
-- keymap("n", "<Leader>b", '<CMD>%bdelete | edit # | normal `"<CR>', opts)

-- visual mode でもリピートできるように
keymap("v", ".", ":normal.<CR>", opts)

vim.cmd([[
cnoremap <C-A> <Home>
cnoremap <C-F> <Right>
cnoremap <C-B> <Left>
]])

-- restart nvim (cquit returns exit code 1, detected by shell wrapper)
keymap("n", "<Leader>r", function()
	local modified = vim.tbl_filter(function(buf)
		return vim.bo[buf].modified
	end, vim.api.nvim_list_bufs())
	if #modified > 0 then
		local choice = vim.fn.confirm("Unsaved changes exist. Save all before restart?", "&Yes\n&No\n&Cancel")
		if choice == 1 then
			vim.cmd("wall")
		elseif choice == 3 or choice == 0 then
			return
		end
	end
	vim.cmd("cquit")
end, { desc = "Restart Neovim" })

local function tmux_move(vim_dir, tmux_dir)
	local win = vim.api.nvim_get_current_win()
	vim.cmd("wincmd " .. vim_dir)
	if vim.api.nvim_get_current_win() == win then
		vim.fn.system("tmux select-pane " .. tmux_dir)
	end
end

local function tmux_resize(dir, amount)
	if #vim.api.nvim_tabpage_list_wins(0) <= 1 then
		local tmux_flag = ({ h = "-L", j = "-D", k = "-U", l = "-R" })[dir]
		vim.fn.system("tmux resize-pane " .. tmux_flag .. " " .. amount)
		return
	end

	local vertical = dir == "h" or dir == "l"
	local pos = vim.api.nvim_win_get_position(0)

	if vertical then
		local at_right = pos[2] + vim.api.nvim_win_get_width(0) + 1 >= vim.o.columns
		local sign = ((dir == "l") ~= at_right) and "+" or "-"
		vim.cmd("vertical resize " .. sign .. amount)
	else
		local at_bottom = pos[1] + vim.api.nvim_win_get_height(0) + 1 >= vim.o.lines - vim.o.cmdheight
		local sign = ((dir == "j") ~= at_bottom) and "+" or "-"
		vim.cmd("resize " .. sign .. amount)
	end
end

keymap({ "n", "t" }, "<C-W>h", function()
	tmux_move("h", "-L")
end, opts)
keymap({ "n", "t" }, "<C-W>j", function()
	tmux_move("j", "-D")
end, opts)
keymap({ "n", "t" }, "<C-W>k", function()
	tmux_move("k", "-U")
end, opts)
keymap({ "n", "t" }, "<C-W>l", function()
	tmux_move("l", "-R")
end, opts)

local function tmux_resize_echo()
	vim.cmd("redraw")
	vim.api.nvim_echo({ { "-- RESIZE --", "ModeMsg" } }, false, {})
end

local function tmux_resize_mode(initial_dir)
	tmux_resize(initial_dir, 1)
	tmux_resize_echo()
	while true do
		local ok, char = pcall(vim.fn.getcharstr)
		if not ok then
			break
		end
		if char == "h" or char == "j" or char == "k" or char == "l" then
			tmux_resize(char, 1)
			tmux_resize_echo()
		else
			if char ~= "\27" then
				vim.api.nvim_feedkeys(char, "n", false)
			end
			break
		end
	end
	vim.api.nvim_echo({ { "", "" } }, false, {})
	vim.cmd("redraw")
end

keymap({ "n", "t" }, "<M-w>h", function()
	tmux_resize_mode("h")
end, opts)
keymap({ "n", "t" }, "<M-w>j", function()
	tmux_resize_mode("j")
end, opts)
keymap({ "n", "t" }, "<M-w>k", function()
	tmux_resize_mode("k")
end, opts)
keymap({ "n", "t" }, "<M-w>l", function()
	tmux_resize_mode("l")
end, opts)
