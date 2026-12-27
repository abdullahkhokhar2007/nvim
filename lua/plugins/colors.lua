vim.pack.add { { src = "https://github.com/catppuccin/nvim" } }
vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim'
})

vim.cmd.colorscheme "catppuccin-nvim"
require("lualine").setup({
    options = { theme = "catppuccin-nvim" }
})
