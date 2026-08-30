{
  lib,
  config,
  pkgs,
  ...
}:
{

  options = {
    sopsMod = lib.mkEnableOption "enables sopsMod";
  };

  config = lib.mkIf config.sopsMod {
    home.packages = [ pkgs.sops ];

    home.file.".ssh/config".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE_PATH}/modules/shared/home-manager/packages/sops/config/ssh_config";

    sops = {
      defaultSopsFile = ../../../secrets.yaml;
      age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
      secrets = {
        ssh_github_key = {
          path = "${config.home.homeDirectory}/.ssh/id_ed25519_github";
        };
        ssh_server_key = {
          path = "${config.home.homeDirectory}/.ssh/id_ed25519_server";
        };
        ssh_laplei_key = {
          path = "${config.home.homeDirectory}/.ssh/id_ed25519_laplei";
        };
      };
    };
  };
}
