{ ... }:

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

  programs.home-manager.enable = true;
}
