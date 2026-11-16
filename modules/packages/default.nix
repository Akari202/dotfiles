{pkgs}: {
  ghidra = pkgs.callPackage ../../modules/packages/ghidra.nix {
    ghidra = pkgs.ghidra-bin;
  };
  freecad = pkgs.callPackage ../../modules/packages/freecad.nix {
    appName = "FreeCAD";
  };
  freecad-weekly = pkgs.callPackage ../../modules/packages/freecad.nix {
    version = "weekly-2026.11.11";
    appName = "FreeCAD-weekly";
    hash = "sha256-Mku42FTLGi7aA8d7GTf7i2SfhUIMmTt0tP7MhS7H8dM=";
  };
  imager = pkgs.callPackage ../../modules/packages/imager.nix {};
  keepassxc = pkgs.callPackage ../../modules/packages/keepassxc.nix {};
  kicad = pkgs.callPackage ../../modules/packages/kicad.nix {};
  bambu-studio = pkgs.callPackage ../../modules/packages/bambu-studio.nix {};
}
