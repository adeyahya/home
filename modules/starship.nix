{ ... }:
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true; # automatic integration with zsh
    presets = [ "jetpack" ];
  };
}
