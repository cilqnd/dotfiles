local M = {}

function M.setup()
  vim.g.lastplace_ignore = 'gitcommit,gitrebase,svn,hgcommit'
  vim.g.lastplace_ignore_buftype = 'quickfix,nofile,help'
end

return M
