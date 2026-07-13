{ pkgs, ... }:
{
  environment = {
    plasma6.excludePackages = with pkgs.kdePackages; [
      discover
      elisa
      kate
      khelpcenter
      konsole
      okular
      plasma-systemmonitor
    ];
    systemPackages = with pkgs; [
    ];
  };
  services.power-profiles-daemon.enable = false;
}
