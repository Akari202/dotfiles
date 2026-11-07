{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version ? "2.8.0",
  hash ? "sha256-hfDnXiWO9RPw/H9b9HDK0JQ7fX6BkbIXH5iYrTLmK5w=",
}:
stdenvNoCC.mkDerivation {
  pname = "keepassxc";
  inherit version;

  src = fetchurl {
    url = "https://github.com/keepassxreboot/keepassxc/releases/download/${version}/KeePassXC-${version}-1-arm64.dmg";
    inherit hash;
  };

  nativeBuildInputs = [undmg];
  sourceRoot = ".";

  installPhase = ''
    mkdir -p "$out/Applications"
    cp -R KeePassXC.app "$out/Applications/"
  '';

  meta.platforms = ["aarch64-darwin"];
}
