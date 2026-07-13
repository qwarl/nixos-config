{ inputs, ... }:
final: prev: {
  # Fix flaky openldap tests blocking the build
  openldap = prev.openldap.overrideAttrs (old: {
    doCheck = !prev.stdenv.hostPlatform.isi686;
  });

  clipse = prev.callPackage ../pkgs/clipse/default.nix { clipse = prev.clipse; };

  waybar = prev.callPackage ../pkgs/waybar/default.nix { waybar = prev.waybar; };

  # vlang 0.5.1
  # vlang = prev.callPackage ../pkgs/vlang/default.nix { vlang = prev.vlang; };

  # Đây là nơi bạn sửa các package ĐÃ CÓ SẴN trong nixpkgs
}

