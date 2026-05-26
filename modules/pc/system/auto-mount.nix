{ lib, config, ... }:
{

  options = {
    autoMountDrives = lib.mkEnableOption "enables automatic mounting of external drives";
    enableExtraSwap = lib.mkEnableOption "enables extra swap partition";
  };

  config = lib.mkIf config.autoMountDrives {
    # Mount external drives automatically
    fileSystems."/mnt/common" = {
      device = "/dev/disk/by-uuid/712CC9052F07546A";
      fsType = "ntfs3";
      options = [
        "rw"
        "umask=000"
        "nofail"
        "force"
      ];
    };
    swapDevices = lib.mkIf config.enableExtraSwap [
      { device = "/dev/disk/by-uuid/c6e99826-d05b-477d-81a7-4a60a32f1a71"; }
    ];
  };
}
