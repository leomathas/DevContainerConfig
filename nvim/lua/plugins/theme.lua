return {
    "olimorris/onedarkpro.nvim",
    --"folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
    init = function()
        --    vim.cmd.colorscheme "tokyonight-night"
        vim.cmd.colorscheme "onedark"
    end,
}
