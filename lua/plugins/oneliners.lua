vim.pack.add({
  { src = "https://github.com/windwp/nvim-autopairs" },
  { src = "https://github.com/brenoprata10/nvim-highlight-colors" }
})

require("nvim-autopairs").setup()
require("nvim-highlight-colors").setup({
    render = "virtual",
    virtual_symbol = "●"
})
