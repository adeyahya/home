-- LSP

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Rust LSP: runs clippy for better warning
vim.lsp.config("rust_analyzer", {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_dir = function(bufnr, on_dir)
    local cargo_root = vim.fs.root(bufnr, { "Cargo.toml", "rust-project.json" })
    if cargo_root then
      local workspace_root = vim.fs.root(vim.fs.dirname(cargo_root), { "Cargo.toml" })
      on_dir(workspace_root or cargo_root)
    end
  end,
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = true,
      },
      check = { command = "clippy" },
    },
  },
})

-- vtsls for monorepo
vim.lsp.config("vtsls", {
  cmd = { "vtsls", "--stdio" },
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
  },
  -- prioritize root monorepo soo cross-package import red as single instances
  root_dir = function(bufnr, on_dir)
    local monorepo_root = vim.fs.root(bufnr, {
      "pnpm-workspace.yaml",
      "turbo.json",
      "yarn.lock",
      "package-lock.json",
      "bun.lockb",
      "bun.lock",
    })
    local fallback_root = vim.fs.root(bufnr, { "tsconfig.json", "package.json", ".git" })
    on_dir(monorepo_root or fallback_root)
  end,
  settings = {
    typescript = {
      preferences = {
        -- make sure auto-import uses workspace package name, not relative path
        importModuleSpecifier = "non-relative",
      },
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
