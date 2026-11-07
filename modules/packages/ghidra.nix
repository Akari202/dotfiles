{
  stdenvNoCC,
  makeWrapper,
  ghidra,
  libicns,
}:
stdenvNoCC.mkDerivation {
  pname = "ghidra-app";
  version = ghidra.version or "wrapped";

  dontUnpack = true;
  nativeBuildInputs = [makeWrapper libicns];

  installPhase = ''
    runHook preInstall

    app="$out/Applications/Ghidra.app"
    mkdir -p "$app/Contents/MacOS" \
             "$app/Contents/Resources" \
             "$out/bin"

    makeWrapper ${ghidra}/bin/ghidra \
      "$app/Contents/MacOS/Ghidra"

    ln -s "$app/Contents/MacOS/Ghidra" "$out/bin/ghidra"

    png2icns \
      "$app/Contents/Resources/ghidra.icns" \
      "${ghidra}/share/icons/hicolor/128x128/apps/ghidra.png"

    cat > "$app/Contents/Info.plist" <<'PLIST'
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
      "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0">
    <dict>
      <key>CFBundleExecutable</key>
      <string>Ghidra</string>
      <key>CFBundleIdentifier</key>
      <string>org.nsa.ghidra.nix</string>
      <key>CFBundleName</key>
      <string>Ghidra</string>
      <key>CFBundlePackageType</key>
      <string>APPL</string>
      <key>CFBundleIconFile</key>
      <string>ghidra.icns</string>
    </dict>
    </plist>
    PLIST

    runHook postInstall
  '';
}
