
{ pkgs, ...}:

{
  imports = [
    ./modules/neovim
    ./modules/starship.nix
    ./modules/helix.nix
    ./modules/zsh.nix
  ];

  home.username = "adeyahya";
  home.homeDirectory = "/Users/adeyahya";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
