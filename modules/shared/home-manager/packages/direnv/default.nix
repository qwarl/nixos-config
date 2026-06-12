{ lib, config, ... }:{

  options = {
    direnvMod = lib.mkEnableOption "enables direnvMod";
  };

  config = lib.mkIf config.direnvMod {
    programs.direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
