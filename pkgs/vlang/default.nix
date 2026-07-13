{
  lib,
  stdenv,
  fetchFromGitHub,
  boehmgc,
  vlang,
}:

let
  markdown = fetchFromGitHub {
    owner = "vlang";
    repo = "markdown";
    rev = "6ecbf4c519de2ca4cb26432bb2653c9cb9f17309";
    hash = "sha256-tFOI9Dh1yvFtsWHr4JvFUonbI6la3aj47YmfuFt3unI=";
  };
  boehmgcStatic = boehmgc.override {
    enableStatic = true;
  };
in
vlang.overrideAttrs (old: {
  version = "0.5.1";

  src = fetchFromGitHub {
    owner = "vlang";
    repo = "v";
    rev = "0.5.1";
    hash = "sha256-f9YtL2+gWvFI/fX09CtQlPRLDZT7D6K8bRQvXApXByU=";
  };

  env = {
    VC = stdenv.mkDerivation {
      pname = "v.c";
      version = "0.5.1";
      src = fetchFromGitHub {
        owner = "vlang";
        repo = "vc";
        rev = "f461dfebcdfac3c75fdf28fec80c07f0a7a9a53d";
        hash = "sha256-GsciyAqCVbLpC6L+HFX90+1yX1Iq/GIBZIIzLVXbFN0=";
      };
      installPhase = ''
        mkdir -p $out
        cp v.c $out/
      '';
    };
  };

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib,share}
    cp -r examples $out/share
    cp -r {cmd,vlib,thirdparty} $out/lib
    cp v $out/lib
    ln -s $out/lib/v $out/bin/v
    wrapProgram $out/bin/v --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}

    rm $out/lib/cmd/tools/gen_vc.v

    mkdir -p $HOME/.vmodules;
    ln -sf ${markdown} $HOME/.vmodules/markdown
    $out/lib/v -v build-tools
    $out/lib/v -v $out/lib/cmd/tools/vdoc
    $out/lib/v -v $out/lib/cmd/tools/vast
    $out/lib/v -v $out/lib/cmd/tools/vvet
    $out/lib/v -v $out/lib/cmd/tools/vcreate

    runHook postInstall
  '';
})