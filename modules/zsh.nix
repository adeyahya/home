{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;

    shellAliases = {
      vim = "nvim";
      ll = "ls -la";
      hms = "home-manager switch --flake ~/dev/home#adeyahya";
    };

    initContent = ''
      export PATH="$HOME/.nix-profile/bin:$PATH"

      # Load dirty file :p
      [ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
    '';
  };
}
