{ pkgs, ... }:

{
  imports = [
    ./modules/git.nix
    ./modules/macos.nix
    ./modules/neovim
    ./modules/starship.nix
    ./modules/helix.nix
    ./modules/shell.nix
  ];

  home.username = "adeyahya";
  home.homeDirectory = "/Users/adeyahya";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    nerd-fonts.caskaydia-cove
  ];

  home.file."Library/Fonts/NixFonts" = {
    source = "${pkgs.nerd-fonts.caskaydia-cove}/share/fonts";
    recursive = true;
  };

  programs.home-manager.enable = true;
}
