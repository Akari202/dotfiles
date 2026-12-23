{pkgs}: {
  ghidra = pkgs.callPackage ../../modules/packages/ghidra.nix {
    ghidra = pkgs.ghidra-bin;
  };
  freecad = pkgs.callPackage ../../modules/packages/freecad.nix {
    appName = "FreeCAD";
  };
  freecad-weekly = pkgs.callPackage ../../modules/packages/freecad.nix {
    version = "weekly-2026.12.23";
    appName = "FreeCAD-weekly";
    hash = "sha256-TvdjevmidSKH3irP2k4+v2a4QRt/UxIw/tNnerHDBdk=";
  };
  imager = pkgs.callPackage ../../modules/packages/imager.nix {};
  kotlin-lsp = pkgs.callPackage ../../modules/packages/kotlin-lsp.nix {};
  keepassxc = pkgs.callPackage ../../modules/packages/keepassxc.nix {};
  kicad = pkgs.callPackage ../../modules/packages/kicad.nix {};
  bambu-studio = pkgs.callPackage ../../modules/packages/bambu-studio.nix {};
}
