{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "10.0.8",
  hash ? "sha256-UB0+KTOjhfGDNJdGn1UyZmLffl1AQBI5gmxA1vpYPxY=",
}:
stdenvNoCC.mkDerivation {
  pname = "kicad";
  inherit version;

  src = fetchurl {
    url = "https://github.com/KiCad/kicad-source-mirror/releases/download/${version}/kicad-unified-universal-${version}.dmg";
    inherit hash;
  };

  nativeBuildInputs = [undmg];
  sourceRoot = ".";

  installPhase = ''
    mkdir -p "$out/Applications"
    cp -R KiCad "$out/Applications/"
  '';

  meta.platforms = ["aarch64-darwin"];
}
