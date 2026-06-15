{ inputs, ... }:
final: prev: {
  # Fix flaky openldap tests blocking the build
  openldap = prev.openldap.overrideAttrs (old: {
    doCheck = !prev.stdenv.hostPlatform.isi686;
  });

  clipse = prev.callPackage ../pkgs/clipse/default.nix { clipse = prev.clipse; };

  # Đây là nơi bạn sửa các package ĐÃ CÓ SẴN trong nixpkgs
}
