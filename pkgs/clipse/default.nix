{
  lib,
  buildGoModule,
  fetchFromGitHub,
  stdenv,
  pkg-config,
  libX11,
  libXtst,
  libXi,
  clipse,
}:

buildGoModule rec {
  pname = "clipse";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "savedra1";
    repo = "clipse";
    rev = "v${version}";
    hash = "sha256-iDMHEhYuxspBYG54WivnVj2GfMxAc5dcrjNxtAMhsck=";
  };

  vendorHash = "sha256-LxwST4Zjxq6Fwc47VeOdv19J3g/DHZ7Fywp2ZvVR06I=";

  proxyVendor = true;

  # Build for Wayland by default as per project usage in Hyprland
  # Note: auto-paste often needs CGO even on Wayland for certain system interactions
  tags = [ "wayland" ];

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [
    libX11
    libXtst
    libXi
  ];

  ldflags = [
    "-s"
    "-w"
  ];

  env = {
    CGO_ENABLED = "1";
  };

  meta = with lib; {
    description = "Useful clipboard manager TUI for Unix";
    homepage = "https://github.com/savedra1/clipse";
    license = licenses.mit;
    mainProgram = "clipse";
    maintainers = [ ];
  };
}
