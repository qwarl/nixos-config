{ info, ... }:
{
  home = {
    sessionVariables = {
      USERS = builtins.concatStringsSep " " info.users;
    };
  };
}
