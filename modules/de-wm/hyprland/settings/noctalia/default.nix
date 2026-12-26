{
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.noctalia.homeModules.default ];

  options.noctaliaMod = lib.mkEnableOption "enables noctaliaMod";

  config = lib.mkIf config.noctaliaMod {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };

    xdg.configFile."noctalia/config.toml".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/settings/noctalia/config/config.toml";
  };
}
