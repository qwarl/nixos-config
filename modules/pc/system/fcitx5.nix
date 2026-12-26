{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{

  options = {
    fcitx5Mod = lib.mkEnableOption "enables fcitx5Mod";
  };

  config = lib.mkIf config.fcitx5Mod {
    i18n.inputMethod = {
      enable = true;
      fcitx5.addons = with pkgs; [
        fcitx5-gtk
        fcitx5-mozc
        inputs.ngosen.packages.${pkgs.stdenv.hostPlatform.system}.default
        qt6Packages.fcitx5-chinese-addons
      ];
      type = "fcitx5";
    };
  };
}
