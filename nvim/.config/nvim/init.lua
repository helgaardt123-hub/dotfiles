vim.g.mapleader = " " -- Sets space as leader
vim.g.maplocalleader = " "
require("config.lazy")
require('mason').setup({})
require('mason-lspconfig').setup({
  ensure_installed = {'lua_ls', 'pyright', 'clangd'}, -- Add your languages here!
  handlers = {
    function(server_name)
      require('lspconfig')[server_name].setup({})
    end,
  },
})
