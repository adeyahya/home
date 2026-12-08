{ ... }:
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true; # automatic integration with zsh
    presets = [ "jetpack" ];
    settings = {
      # the default 500ms mostly not enough especially working with git in large repo
      command_timeout = 1500;
    };
  };
}
