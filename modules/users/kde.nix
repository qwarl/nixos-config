{ info, pkgs, ... }:
{
  imports = [
    ../../modules/pc/home/packages.nix
    ../../modules/de-wm/kde/plasma-manager.nix
  ];
  home = {
    homeDirectory = "/home/${builtins.elemAt info.users 1}";
    stateVersion = info.stateVersion;
    username = builtins.elemAt info.users 1;

    packages = with pkgs; [
      libsForQt5.qtstyleplugin-kvantum
    ];

    file = {
      ".local/share/xkb/symbols/vn-custom".source = ../../modules/custom-keyboard-layout/vn-optimize-v4_3;

      ".config/kxkbrc".text = ''
        [Layout]
        LayoutList=us,vn-custom
        Options=grp:rctrl_ralt_toggle
      '';
    };
  };

}
