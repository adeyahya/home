{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;

    shellAliases = {
      vim = "nvim";
      hms = "home-manager switch --flake ~/dev/home#adeyahya";
    };

    initContent = ''
      export PATH="$HOME/.nix-profile/bin:$PATH"

      # Activate Vi-mode in zsh prompt (esc to switch to normal mode)
      bindkey -v

      # Case-insensitive tab completion
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

      # Load dirty file :p
      [ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

      # Suffix aliases
      alias -s md="bat"
      alias -s json="jq ."
    '';
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
    git = true;
  };

  programs.bat = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true; # must for nix so devShell cached
  };
}
