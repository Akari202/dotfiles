{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "02.09.02.62",
  hash ? "sha256-vNi77EuV5nO62xVt5W/mqdhph0JafPfYmAd3E3OiAhM=",
  timestamp ? "20261124164959",
}:
stdenvNoCC.mkDerivation {
  pname = "bambu-studio";
  inherit version;

  src = fetchurl {
    url = "https://github.com/bambulab/BambuStudio/releases/download/v${version}/Bambu_Studio_mac-v${version}-${timestamp}.dmg";
    inherit hash;
  };

  nativeBuildInputs = [undmg];
  sourceRoot = ".";

  installPhase = ''
    mkdir -p "$out/Applications"
    cp -R BambuStudio.app "$out/Applications/"
  '';

  meta.platforms = ["aarch64-darwin"];
}
