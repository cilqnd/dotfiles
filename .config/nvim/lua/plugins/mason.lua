return {
  "mason-org/mason.nvim",
  config = function()
    require('mason').setup({
      ui = {
        border = 'rounded',
      },
    })

    local registry = require('mason-registry')
    local ensure_installed = {
      -- linter
      -- formatter
      "stylua",
      "biome",
      "shfmt",
    }
    for _, name in ipairs(ensure_installed) do
      local pkg = registry.get_package(name)
      if not pkg:is_installed() then
        pkg:install()
      end
    end
  end
}
