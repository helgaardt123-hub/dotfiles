-- ==========================================
-- 1. CORE LEADER & GLOBAL OPTIONS
-- ==========================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Strict PSR-12 PHP Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.updatetime = 50

-- Native Wayland Clipboard Integration
vim.opt.clipboard = "unnamedplus"

-- ==========================================
-- 2. PLUGIN BOOTSTRAP (LAZY.NVIM)
-- ==========================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

if not vim.g.vscode then
    require("lazy").setup({
        -- Dracula Colorscheme
        {
            "Mofiqul/dracula.nvim",
            lazy = false,
            priority = 1000,
            config = function()
                vim.cmd([[colorscheme dracula]])
            end,
        },

        -- LSP & Language Tools
        { "neovim/nvim-lspconfig" },
        { "williamboman/mason.nvim", config = true },
        { "williamboman/mason-lspconfig.nvim" },

        -- Syntax Highlighting (Deferred Load)
        {
            "nvim-treesitter/nvim-treesitter",
            build = ":TSUpdate",
            event = { "BufReadPost", "BufNewFile" },
            config = function()
                local ok, treesitter = pcall(require, "nvim-treesitter.configs")
                if ok then
                    treesitter.setup({
                        ensure_installed = { "php", "lua", "python", "c", "rust", "bash", "json", "yaml", "xml" },
                        highlight = { enable = true },
                        indent = { enable = true },
                    })
                end
            end,
        },
    })

    -- ==========================================
    -- 3. LSP & INTELEPHENSE SETUP
    -- ==========================================
    require("mason").setup({})
    require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "pyright", "clangd", "intelephense" },
        handlers = {
            function(server_name)
                require("lspconfig")[server_name].setup({})
            end,
            ["intelephense"] = function()
                require("lspconfig").intelephense.setup({
                    settings = {
                        intelephense = {
                            files = {
                                maxSize = 5000000,
                            },
                            environment = {
                                phpVersion = "8.2.0",
                            },
                        },
                    },
                })
            end,
        },
    })
else
    -- ==========================================
    -- 4. VS CODE INTEGRATION
    -- ==========================================
    local vscode = require("vscode")
    vim.keymap.set("n", "<leader>ff", function() vscode.action("workbench.action.quickOpen") end)
    vim.keymap.set("n", "<leader>fs", function() vscode.action("workbench.action.findInFiles") end)
    vim.keymap.set("n", "<leader>e", function() vscode.action("workbench.action.toggleSidebarVisibility") end)
    vim.keymap.set("n", "<leader>ca", function() vscode.action("editor.action.quickFix") end)
end
