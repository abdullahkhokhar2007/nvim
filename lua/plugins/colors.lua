vim.pack.add { { src = "https://github.com/olimorris/onedarkpro.nvim" } }
vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim'
})

vim.cmd.colorscheme "onedark"
require("lualine").setup({
    options = { theme = "onedark" }
})
