{ pkgs, ... }:
{
  # Bật daemon service cho warp
  services.cloudflare-warp.enable = true;

  # Cài đặt gói cloudflare-warp và jq
  environment.systemPackages = [
    pkgs.cloudflare-warp
  ];
}
