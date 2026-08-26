{
  lib,
  fetchFromGitHub,
  waybar,
  catch2_3,
  stdenv,
  runTests ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
}:

let
  libcava = {
    version = "0.10.7";
    src = fetchFromGitHub {
      owner = "LukashonakV";
      repo = "cava";
      rev = "0.10.7";
      hash = "sha256-zkyj1vBzHtoypX4Bxdh1Vmwh967DKKxN751v79hzmgQ=";

    };
  };
in
waybar.overrideAttrs (oldAttrs: {
  pname = "waybar";
  version = "unstable-2026-06-17";

  src = fetchFromGitHub {
    owner = "Alexays";
    repo = "Waybar";
    rev = "05945748dccce28bf96d26d8f64a9e69a8dd49ba";
    sha256 = "09c6iqpyfi35g9ra9x0l7l58k9rsdzpskygmhxpv6w3wifc7fm77";
  };

  # The libcava.wrap file in Waybar master specifies 'directory = cava-0.10.7'
  postUnpack = ''
    pushd "$sourceRoot"
    mkdir -p subprojects
    cp -R --no-preserve=mode,ownership ${libcava.src} subprojects/cava-0.10.7
    patchShebangs .
    popd
  '';

  # doInstallCheck = false;
  doCheck = runTests;
  doInstallCheck = false;
  nativeCheckInputs = [ catch2_3 ];
})
