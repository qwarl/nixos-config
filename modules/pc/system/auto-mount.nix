{ lib, config, ... }:
{
  options = {
    autoMountDrives = lib.mkEnableOption "enables automatic mounting of external drives";
    enableExtraSwap = lib.mkEnableOption "enables extra swap partition";
  };

  config = lib.mkMerge [
    # Cấu hình cho việc tự động mount ổ cứng
    (lib.mkIf config.autoMountDrives {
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
    })

    # Cấu hình riêng cho Extra Swap
    (lib.mkIf config.enableExtraSwap {
      swapDevices = [
        {
          device = "/var/lib/swapfile";
          size = 8 * 1024;
        }
      ];
    })
  ];
}
