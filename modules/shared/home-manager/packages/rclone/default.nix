{ lib, config, ... }: {

  options = {
    rcloneMod = lib.mkEnableOption "enables rcloneMod";
  };

  config = lib.mkIf config.rcloneMod {
    programs.rclone = {
      enable = true;
    };
    home.file.".config/rclone".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/shared/home-manager/packages/rclone/config";
  };
}
