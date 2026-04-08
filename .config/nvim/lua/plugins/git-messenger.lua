return {
  'rhysd/git-messenger.vim',
  cmd = 'GitMessenger',
  keys = { '<Leader>gm' },
  config = function()
    vim.api.nvim_exec([[
    " let g:git_messenger_no_default_mappings = v:true
    let g:git_messenger_floating_win_opts = { 'border': 'single' }
  ]], false)
  end
}
