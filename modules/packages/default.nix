{pkgs}: {
  ghidra = pkgs.callPackage ../../modules/packages/ghidra.nix {
    ghidra = pkgs.ghidra-bin;
  };
  freecad = pkgs.callPackage ../../modules/packages/freecad.nix {
    appName = "FreeCAD";
  };
  freecad-weekly = pkgs.callPackage ../../modules/packages/freecad.nix {
    version = "weekly-2026.12.09";
    appName = "FreeCAD-weekly";
    hash = "sha256-6H0zRx2QWFYdB+JCz08tQQTTAxi7EL0oeRnszDJcKqk=";
  };
  imager = pkgs.callPackage ../../modules/packages/imager.nix {};
  kotlin-lsp = pkgs.callPackage ../../modules/packages/kotlin-lsp.nix {};
  keepassxc = pkgs.callPackage ../../modules/packages/keepassxc.nix {};
  kicad = pkgs.callPackage ../../modules/packages/kicad.nix {};
  bambu-studio = pkgs.callPackage ../../modules/packages/bambu-studio.nix {};
}
