{ ... }:
{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Ade Yahya";
        email = "adeyahyaprasetyo@gmail.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";

      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        lg = "log --oneline --graph --decorate";
      };
    };

    # Global .gitignore
    ignores = [
      ".DS_Store"
      "*.swp"
      ".direnv/"
      "node_modules"
    ];

    signing = {
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
    settings.gpg.format = "ssh";

    includes = [
      {
        condition = "gitdir:~/work/";
        contents = {
          user = {
            name = "Ade Yahya";
            email = "adeyahya@tepia.app";
          };
        };
      }
    ];
  };
}
