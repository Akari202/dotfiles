{
  lib,
  stdenvNoCC,
  fetchurl,
  unar,
  version ? "271.3588.0",
  hash ? "sha256-23LwK0pwk2Ez1m/751QLvtHaN0CrSCLcZoTt0E5RspY=",
}:
stdenvNoCC.mkDerivation {
  pname = "kotlin-lsp";
  inherit version;

  src = fetchurl {
    url = "https://download.jetbrains.com/language-server/kotlin-server/${version}/kotlin-server-${version}-aarch64.sit";
    inherit hash;
  };

  dontUnpack = true;
  nativeBuildInputs = [unar];

  installPhase = ''
    runHook preInstall

    mkdir -p "$TMPDIR/unpacked" "$out"
    unar -o "$TMPDIR/unpacked" "$src"

    serverDir="$TMPDIR/unpacked/kotlin-server-${version}"
    test -f "$serverDir/bin/intellij-server"
    cp -R "$serverDir/." "$out/"
    chmod +x "$out/bin/intellij-server"

    runHook postInstall
  '';

  meta = {
    description = "JetBrains Kotlin Language Server";
    platforms = ["aarch64-darwin"];
  };
}
