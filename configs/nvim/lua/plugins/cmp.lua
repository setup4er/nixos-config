return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- источник подсказок от LSP (Pyright)
    "hrsh7th/cmp-buffer",   -- слова из текущего файла
    "hrsh7th/cmp-path",     -- пути к файлам
  },
  config = function()
    local cmp = require("cmp")

    cmp.setup({
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),            -- вызвать меню принудительно
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- подтвердить выбор по Enter
        ["<Tab>"] = cmp.mapping.select_next_item(),        -- листать вниз по Tab
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),      -- листать вверх по Shift+Tab
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "path" },
        { name = "buffer" },
      }),
    })
  end,
}

