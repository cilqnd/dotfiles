return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  branch = 'main',
  build = ':TSUpdate', -- プラグイン更新時にパーサーも更新する
  config = function()
    -- インストールしたいパーサーのリスト
    local langs = { "typescript", "javascript", "python", "lua", "vim", "vimdoc", "rust" }

    -- 1. パーサーをインストールする
    -- buildステップで自動化されるが、手動実行も可能
    require("nvim-treesitter").install(langs)

    -- 2. 機能の有効化 (ここが最重要ポイント！)
    -- autocmdでファイルタイプごとにTreesitterの機能を起動する
    local group = vim.api.nvim_create_augroup('MyTreesitterSetup', { clear = true })
    vim.api.nvim_create_autocmd('FileType', {
      group = group,
      pattern = langs,
      callback = function(args)
        -- ハイライトを有効にする
        vim.treesitter.start(args.buf)

        -- インデントを有効にする
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
