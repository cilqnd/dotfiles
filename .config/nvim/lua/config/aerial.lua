local M = {}

function M.setup()
  require('aerial').setup({
    backends = { 'treesitter', 'lsp', 'markdown' },
    close_behavior = 'close',
    default_direction = 'float',
    default_bindings = true,
    filter_kind = {
      'Array',
      'Boolean',
      'Class',
      'Constant',
      'Constructor',
      'Enum',
      'EnumMember',
      'Event',
      'Field',
      'File',
      'Function',
      'Interface',
      'Key',
      'Method',
      'Module',
      'Namespace',
      'Null',
      'Number',
      'Object',
      'Operator',
      'Package',
      'Property',
      'String',
      'Struct',
      'TypeParameter',
      'Variable',
      'Class',
      'Constructor',
      'Enum',
      'Function',
      'Interface',
      'Module',
      'Method',
      'Struct',
    },
    float = {
      border = 'none',
      relative = 'win',
      -- max_height = 0.9,
      -- height = nil,
      -- min_height = { 8, 0.1 },
      -- override = function(conf)
      --   -- This is the config that will be passed to nvim_open_win.
      --   -- Change values here to customize the layout
      --   return conf
      -- end,
    },
    highlight_on_hover = true,
    lsp = {
      diagnostics_trigger_update = true,
      -- update_when_errors = true,
      -- update_delay = 300,
    },
    show_guides = true,
  })
end

return M
