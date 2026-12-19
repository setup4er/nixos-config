return {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    confg = function()
        vim.cmd.colorscheme("tokyo-night")
    end,
}
