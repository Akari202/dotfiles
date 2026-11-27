{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "26.3rc3",
  appName ? "FreeCAD-${version}",
  hash ? "sha256-dj/eY4KIQNKnXeqZq97h2PSHy/FS8zXDSlSxWYGUCvM=",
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
