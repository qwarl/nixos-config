{
  # 1. Giới hạn số lượng bản build hiển thị ở Menu Boot
  boot.loader.grub.configurationLimit = 3;

  # 2. Tự động dọn dẹp các bản build cũ ra khỏi ổ cứng định kỳ
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d"; # Hoặc dùng lệnh xóa các bản build không còn nằm trong menu boot
  };
}
