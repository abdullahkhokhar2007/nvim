vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name = ev.data.spec.name
    local kind = ev.data.kind

    if name == "nvim-treesitter"
        and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})
vim.pack.add({
  { src = "https://github.com/windwp/nvim-ts-autotag" }, 
})

require("nvim-ts-autotag").setup({
    opts = {
	enable_close = true,
	enable_rename = true,
	enable_close_on_slash = true
  },
})

local langs = {
  "lua",
  "c",
  "cpp",
  "html",
  "css",
  "javascript"
}

require("nvim-treesitter").setup()
require("nvim-treesitter").install(langs)

vim.api.nvim_create_autocmd('FileType', {
  pattern = langs,
  callback = function()
    vim.treesitter.start()
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
