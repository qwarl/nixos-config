{ lib, config, ... }:

let
  cfg = config.userCustom.modules.btrfs;
in
{
  options.userCustom.modules.btrfs = {
    enable = lib.mkEnableOption "Enable btrfs compression on root filesystem";

    device = lib.mkOption {
      type = lib.types.str;
      default = "/dev/disk/by-uuid/0b73fe34-8331-4b05-a9e9-052523531a34";
      description = "UUID or device path of the btrfs root partition";
    };

    fsType = lib.mkOption {
      type = lib.types.str;
      default = "btrfs";
      description = "Filesystem type";
    };

    options = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "compress=zstd:3" "noatime" ];
      description = "Mount options for the root filesystem";
      example = [ "compress=zstd:1" "noatime" "subvol=root" ];
    };
  };

  config = lib.mkIf cfg.enable {
    fileSystems."/" = {
      device = cfg.device;
      fsType = cfg.fsType;
      options = cfg.options;
    };
  };
}
