{
  config,
  info,
  lib,
  osConfig,
  ...
}:
let
  username = config.home.username;
  hostname = osConfig.networking.hostName;

  flakePath =
    info.configPaths.${hostname}.${username} or (throw "No configPath for ${username}@${hostname}");
in
{
  options.my.flakePath = lib.mkOption {
    type = lib.types.str;
    readOnly = true;
    default = flakePath;
  };
  config.home.sessionVariables.FLAKE_PATH = flakePath;
}
