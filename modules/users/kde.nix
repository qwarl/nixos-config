{ info, pkgs, ... }:
{
  imports = [
    ../../modules/pc/home/packages.nix
    # ../../modules/de-wm/kde/plasma-manager.nix
  ];
  home = {
    homeDirectory = "/home/${builtins.elemAt info.users 1}";
    stateVersion = info.stateVersion;
    username = builtins.elemAt info.users 1;

    packages = with pkgs; [
      libsForQt5.qtstyleplugin-kvantum
    ];
  };

}
