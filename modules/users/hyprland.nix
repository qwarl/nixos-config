{ info, ... }:
{
  imports = [ ../de-wm/hyprland ];
  home = {
    homeDirectory = "/home/${builtins.elemAt info.users 0}";
    stateVersion = info.stateVersion;
    username = builtins.elemAt info.users 0;
  };

  waybarMod = false;
  noctaliaMod = true;
}
