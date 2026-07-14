{
  lib,
  pkgs,
  config,
  ...
}:
{

  options = {
    fzfMod = lib.mkEnableOption "enables fzfMod";
  };

  config = lib.mkIf config.fzfMod {
    home.packages = [ pkgs.chafa ];

    programs.fzf = {
      enable = true;
      # alt c
      changeDirWidget.command = "fd --hidden --type d --strip-cwd-prefix";
      changeDirWidget.options = [ "--preview 'eza --tree --level=4 --color=always {} | head -200'" ];
      # default fzf
      defaultCommand = "fd --hidden --strip-cwd-prefix";
      defaultOptions = [
        "--layout reverse"
        "--border"
        "--preview '~/Documents/bin/fzf-preview.sh {}'"
      ];
      # ctrl t
      fileWidget.command = "fd --hidden --type f --strip-cwd-prefix";
      fileWidget.options = [ "--preview '~/Documents/bin/fzf-preview.sh {}'" ];
    };
  };
}
