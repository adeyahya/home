{ pkgs, ... }:
{
  # Map ./lua folder to ~/.config/nvim/lua
  xdg.configFile."nvim/lua".source = ./lua;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # calling Lua config from separate file
    initLua = builtins.readFile ./init.lua;

    extraPackages = with pkgs; [
      lua-language-server
      nil # Nix LSP
      ripgrep # needed for telescope
      fd
      gcc # compile treesitter when needed
      nil
      nixfmt

      # Typescript / Javascript
      vtsls # faster TS LSP
      prettierd # Formatter daemon

      # Rust
      rust-analyzer
      rustfmt
    ];

    # Install plugin directly from nixpkgs
    plugins = with pkgs.vimPlugins; [
      gruvbox-nvim
      auto-dark-mode-nvim
      lualine-nvim
      telescope-nvim
      plenary-nvim
      gitsigns-nvim
      nvim-web-devicons
      lualine-nvim

      # Navigation
      oil-nvim
      flash-nvim

      # Coding, LSP
      nvim-lspconfig
      blink-cmp
      conform-nvim
      (nvim-treesitter.withAllGrammars) # Install all parser Treesitter

      # Decorations
      indent-blankline-nvim
    ];
  };
}
