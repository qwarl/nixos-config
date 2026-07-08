{ lib, config, info, ... }:
{
  options = {
    gitMod = lib.mkEnableOption "enables gitMod";
  };

  config = lib.mkIf config.gitMod {
    programs.git = {
      enable = true;
      settings = {
        user.email = "${info.email}";
        user.name = builtins.elemAt info.users 2;
        safe.directory = [
          config.my.flakePath
        ];
      };
    };
    programs.delta={
      enable = true;
      enableGitIntegration = true;
    };
  };
}
