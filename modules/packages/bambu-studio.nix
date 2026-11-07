{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "02.09.01.70",
  hash ? "sha256-5PQqwVQssQfLIcv5hxfeexfnNb20b9KhgknjCSnjMQ0=",
  timestamp ? "20261103183404",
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
