local lualine = require('lualine')
local gps = require('nvim-gps')

-- local colors = {
--   bg = "#202328",
--   fg = "#bbc2cf",
--   yellow = "#ECBE7B",
--   cyan = "#008080",
--   darkblue = "#081633",
--   green = "#98be65",
--   orange = "#FF8800",
--   violet = "#a9a1e1",
--   magenta = "#c678dd",
--   blue = "#51afef",
--   red = "#ec5f67",
-- }

-- local function separator()
--   return '%='
-- end

-- local function lsp_client()
--   local buf_clients = vim.lsp.buf_get_clients()
--   if next(buf_clients) == nil then
--     return ""
--   end
--   local buf_client_names = {}
--   for _, client in pairs(buf_clients) do
--     if client.name ~= "null-ls" then
--       table.insert(buf_client_names, client.name)
--     end
--   end
--   return "[" .. table.concat(buf_client_names, ", ") .. "]"
-- end

-- local function lsp_progress(_, is_active)
--   if not is_active then
--     return
--   end
--   local messages = vim.lsp.util.get_progress_messages()
--   if #messages == 0 then
--     return ""
--   end
--   local status = {}
--   for _, msg in pairs(messages) do
--     local title = ""
--     if msg.title then
--       title = msg.title
--     end
--     table.insert(status, (msg.percentage or 0) .. "%% " .. title)
--   end
--   local spinners = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
--   local ms = vim.loop.hrtime() / 1000000
--   local frame = math.floor(ms / 120) % #spinners
--   return table.concat(status, "  ") .. " " .. spinners[frame + 1]
-- end

lualine.setup({
  options = {
    icons_enabled = true,
    theme = 'nord',
    component_separators = { left = '', right = '' },
    section_separators = { left = '', right = '' },
    disabled_filetypes = {},
    always_divide_middle = true,
  },
  sections = {
    lualine_a = {
      { 'mode', separator = { left = '' }, right_padding = 2 },
    },
    lualine_b = { 'filename', 'diff', 'diagnostics' },
    lualine_c = {
      -- { separator },
      { gps.get_location, cond = gps.is_available },
    },
    lualine_x = {
      -- { lsp_client, icon = " ", color = { fg = colors.violet, gui = "bold" } },
      -- { lsp_progress },
    },
    lualine_y = { 'filetype', 'progress' },
    lualine_z = {
      { 'location', separator = { right = '' }, left_padding = 2 },
    },
  },
  inactive_sections = {
    lualine_a = { 'filetype', 'filename' },
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = { 'location' },
  },
  tabline = {},
  extensions = {},
})
