{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;


    extraPackages = with pkgs; [
      lua-language-server
      nil # Nix LSP
      ripgrep # needed for telescope
      fd
      gcc # compile treesitter when needed
    ];

    # Install plugin directly from nixpkgs
    plugins = with pkgs.vimPlugins; [
      tokyonight-nvim
      telescope-nvim
      nvim-lspconfig
      lualine-nvim
      (nvim-treesitter.withAllGrammars) # Install all parser Treesitter
    ];

    # calling Lua config from separate file
    initLua = builtins.readFile ./init.lua;
  };
}
