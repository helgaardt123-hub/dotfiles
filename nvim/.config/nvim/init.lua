vim.g.mapleader = " " -- Sets space as leader
vim.g.maplocalleader = " "

-- == CORE OPTIONS: PHP PSR-12 Strict Indentation ==
vim.opt.expandtab = true      -- Converts tabs to spaces
vim.opt.tabstop = 4           -- A tab counts as 4 spaces
vim.opt.shiftwidth = 4        -- Auto-indent uses 4 spaces
vim.opt.softtabstop = 4       -- Backspace deletes 4 spaces exactly like a tab

require("config.lazy")
require('mason').setup({})

require('mason-lspconfig').setup({
    -- Added 'intelephense' for enterprise PHP auto-completion and strict type checking
    ensure_installed = {'lua_ls', 'pyright', 'clangd', 'intelephense'}, 
    handlers = {
        function(server_name)
            require('lspconfig')[server_name].setup({})
        end,
    },
})
