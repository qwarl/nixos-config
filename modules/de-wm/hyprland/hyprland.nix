{
  pkgs,
  config,
  ...
}:
{
  wayland = {
    windowManager = {
      hyprland = {
        enable = true;
        package = null;
        portalPackage = null;
      };
    };
  };

  xdg.configFile."hypr/nix_paths.lua".text = ''
    return {
      polkit_agent = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1",
    }
  '';
  xdg.configFile."hypr/keybinds.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/keybinds.lua";
  xdg.configFile."hypr/workspaces.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/workspaces.lua";
  xdg.configFile."hypr/general.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/general.lua";
  xdg.configFile."hypr/startup.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/startup.lua";
  xdg.configFile."hypr/windowrules.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/windowrules.lua";
  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/hyprland.lua";
  xdg.configFile."hypr/hyprpaper.conf".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/hyprpaper.conf";
  xdg.configFile."hypr/hyprlock.conf".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/de-wm/hyprland/hypr/hyprlock.conf";
}
