{ pkgs, ... }:
{
  home.packages = with pkgs; [
    clipse
    dragon-drop
    grim
    hyprshot
    kdePackages.ark
    kdePackages.polkit-kde-agent-1
    kdePackages.qtsvg
    kdePackages.ffmpegthumbs
    kdePackages.kdegraphics-thumbnailers
    luciole
    pulseaudio
    pavucontrol
    slurp
    wf-recorder
    xdg-user-dirs
    xdg-utils

    swaynotificationcenter
    nvd
    libnotify
  ];

  dolphinMod = false;
  # hyprpanelMod = true;
}
