{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "26.3rc2",
  appName ? "FreeCAD-${version}",
  hash ? "sha256-j7rAdV+AkoAiasY9kYIF5I30JNMfRY7eLyyjcmVkA4k=",
}:
stdenvNoCC.mkDerivation {
  pname = "freecad";
  inherit version;

  src = fetchurl {
    url = "https://github.com/FreeCAD/FreeCAD/releases/download/${version}/FreeCAD_${version}-macOS15-arm64.dmg";
    inherit hash;
  };

  nativeBuildInputs = [undmg];
  sourceRoot = ".";

  installPhase = ''
    mkdir -p "$out/Applications"
    cp -R FreeCAD.app "$out/Applications/${appName}.app"
  '';

  meta.platforms = ["aarch64-darwin"];
}
