{
  lib,
  config,
  inputs,
  pkgs,
  ...
}:
{

  options = {
    yaziMod = lib.mkEnableOption "enables yaziMod";
  };

  config = lib.mkIf config.yaziMod {
    programs.yazi = {
      enable = true;
      package = inputs.yazi.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };
    home.file.".config/yazi".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/shared/home-manager/packages/yazi/config";
  };
}
