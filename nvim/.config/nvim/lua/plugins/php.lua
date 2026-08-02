return {
  -- 1. Tell Mason to automatically install the PHP heavy-lifters
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "intelephense",
        "php-cs-fixer",
        "php-debug-adapter",
      })
    end,
  },

  -- 2. Lock in Intelephense for LSP Autocompletion
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {},
      },
    },
  },

  -- 3. The Formatting Pipeline (Instant PSR-12 on save)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        php = { "php_cs_fixer" },
      },
    },
  },

  -- 4. The Xdebug Arsenal (DAP)
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")
      
      -- Point DAP to the adapter Mason just installed
      dap.adapters.php = {
        type = "executable",
        command = "node",
        args = { vim.fn.stdpath("data") .. "/mason/packages/php-debug-adapter/extension/out/phpDebug.js" },
      }

      -- Configure the actual Xdebug listener
      dap.configurations.php = {
        {
          type = "php",
          request = "launch",
          name = "Listen for Xdebug",
          port = 9003, -- Default Xdebug 3 port
          pathMappings = {
            ["${workspaceFolder}"] = "${workspaceFolder}",
          },
        },
      }
    end,
  },
}
