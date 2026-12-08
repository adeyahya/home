-- Basic setting
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.signcolumn = "yes"
vim.opt.clipboard = "unnamedplus"
vim.g.mapleader = " "

-- Theme
vim.cmd.colorscheme("tokyonight")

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


-- LSP

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Rust LSP: runs clippy for better warning
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" },
    },
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      -- Remove warning "Undefined global 'vim'"
      diagnostics = { globals = { "vim" } },
    },
    workspace = {
      -- Ativate autocomplete for vim.opt, vim.keymap, etc.
      library = { vim.env.VIMRUNTIME },
      checkThirdParty = false,
    },
  },
})

vim.lsp.config("nil_ls", {
  comd = { "nil" },
  filetypes = { "nix" },
  root_markers = { "flakes.nix", ".git" },
  settings = {
    ["nil"] = {
      formatting = {
        command = { "nixfmt" },
      },
    },
  },
})

vim.lsp.enable({ "vtsls", "rust_analyzer", "lua_ls", "nil_ls" })

-- auto indent for nix file
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "nix" },
  callback = function()
    vim.treesitter.start()
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
})

-- auto format on save for nix
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.nix",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

-- LSP Keymap
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local opts = { buffer = event.buf }
    vim.keymap.set("n", "gd", builtin.lsp_definitions, opts)
    vim.keymap.set("n", "gr", builtin.lsp_references, opts)
    vim.keymap.set("n", "gi", builtin.lsp_implementations, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
  end,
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

-- plugins
require("ibl").setup({
  -- scope = {
  --   enabled = true,
  --   show_start = false,
  --   show_end = false,
  -- },
  -- exclude = {
  --   filetypes = { "help", "oil", "TelescopePrompt" },
  -- },
})
