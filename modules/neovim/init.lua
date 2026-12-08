-- Basic setting
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.g.mapleader = " "

-- Theme
vim.cmd.colorscheme("tokyonight")

-- Statusline
require("lualine").setup()

-- Keymap Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})

-- Activate LSP
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostic = { globals = { "vim" } },
    },
  },
})

vim.lsp.enable({ "lua_ls", "nil_ls" })
