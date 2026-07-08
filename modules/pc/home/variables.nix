{ config, ... }:
{
  home = {
    sessionVariables = {
      FLAKE_PATH = config.my.flakePath;
    };
  };
}
