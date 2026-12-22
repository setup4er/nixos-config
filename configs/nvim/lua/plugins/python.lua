return {
  -- 1. Автоподхват виртуальных окружений (.venv от uv)
  {
    "linux-cultist/venv-selector.nvim",
    dependencies = {
      "neovim/nvim-lspconfig",
      { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    },
    ft = "python",
    opts = {
      settings = {
        search = {
          uv = {
            command = "fd /bin/python$ ~/.cache/uv /home/ivan-thecat --full-path",
          },
        },
      },
    },
    keys = {
      { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "Выбрать Python Venv" },
    },
  },

  -- 2. Нативный LSP для Neovim 0.11+ (Pyright + Ruff)
  {
    "neovim/nvim-lspconfig",
    ft = "python",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Pyright: автодополнение, типы, навигация
      vim.lsp.config("pyright", {
        capabilities = capabilities,
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace",
            },
          },
        },
      })

      -- Ruff: быстрый линтер и форматирование
      vim.lsp.config("ruff", {
        capabilities = capabilities,
      })

      -- Активация серверов
      vim.lsp.enable({ "pyright", "ruff" })

      -- Удобные хоткеи при подключении LSP к .py файлу
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)          -- перейти к определению (gd)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)                -- документация под курсором (Shift+K)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)      -- переименовать переменную
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- быстрые исправления
          vim.keymap.set("n", "<leader>f", function()
            vim.lsp.buf.format({ async = true })
          end, opts)                                                       -- отформатировать код
          vim.keymap.set("n", "<leader>r", ":!uv run %<CR>", opts)         -- запустить файл через uv
        end,
      })
    end,
  },
}
