-- Theme
require("gruvbox").setup({
  transparent_mode = true,
  contrast = "",
})
vim.cmd.colorscheme("gruvbox")

require("auto-dark-mode").setup({
  update_interval = 1000, -- in ms
  set_dark_mode = function()
    vim.api.nvim_set_option_value("background", "dark", {})
    vim.cmd.colorscheme("gruvbox")
  end,
  set_light_mode = function()
    vim.api.nvim_set_option_value("background", "light", {})
    vim.cmd.colorscheme("gruvbox")
  end,
})

-- Statusline
require("lualine").setup()
require("gitsigns").setup()

-- Navigation
require("oil").setup({
  view_options = { show_hidden = true },
})
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Buka folder saat ini" })

local flash = require("flash")
flash.setup({})

-- Pressing 's' in N / V
vim.keymap.set({ "n", "x", "o" }, "s", function()
  flash.jump()
end, { desc = "Flash Jump" })

-- Pressing 'S' for selecting block using Treesitter (function, if struct, etc)
vim.keymap.set({ "n", "x", "o" }, "S", function()
  flash.treesiter()
end, { desc = "Flash Treesitter" })

-- Keymap Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find oppen buffer" })
vim.keymap.set("n", "<leader>fs", builtin.lsp_document_symbols,
  { desc = "Find function and symbols in the current buffer " })

-- Autocomplete - blink.cmp
require("blink.cmp").setup({
  keymap = { preset = "default" }, -- ctrl+y to accept, ctrl+n/p to reject or navigate
  completion = { documentation = { auto_show = true } },
  sources = { default = { "lsp", "path", "buffer" } },
})

-- Auto Format On Save
require("conform").setup({
  formatters_by_ft = {
    typescript = { "prettierd" },
    typescriptreact = { "prettierd" },
    javascript = { "prettierd" },
    javascriptreact = { "prettierd" },
    json = { "prettierd" },
    rust = { "rustfmt" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
})

require("ibl").setup({})
