{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "2.0.12",
  hash ? "sha256-FbGpTHEsADJ1CFVlPCvxKdzrQBMp+84Kg9fPBdxYpCE=",
}:
stdenvNoCC.mkDerivation {
  pname = "rpi-imager";
  inherit version;

  src = fetchurl {
    url = "https://downloads.raspberrypi.com/imager/imager_${version}.dmg";
    inherit hash;
  };

  nativeBuildInputs = [undmg];
  sourceRoot = ".";

  installPhase = ''
    mkdir -p "$out/Applications"
    cp -R "Raspberry Pi Imager.app" "$out/Applications/"
  '';

  meta.platforms = ["aarch64-darwin"];
}
