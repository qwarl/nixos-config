{ pkgs, inputs,... }:

{
  home.packages = with pkgs; [
    btop-rocm
    # calibre
    exiftool
    fastfetch
    ffmpeg
    file
    inputs.floorp.packages.${pkgs.stdenv.hostPlatform.system}.default
    # gamescope
    # gcc
    git-lfs
    gridcraft
    go # for hyprls installs
    hydra-check
    imagemagick
    jq
    lazygit
    lm_sensors
    # lutris
    mediainfo
    microsoft-edge
    ncdu
    nil
    nixd
    nixfmt
    nodejs
    # oversteer
    p7zip
    poppler
    python314
    rar
    resvg
    rustdesk-flutter
    rustup
    # steam
    telegram-desktop
    tldr
    tokei
    trash-cli
    tree-sitter
    unzip
    vlang
    wget
    wl-clipboard
    wordcraft
    yt-dlp
    zip
  ];
}
