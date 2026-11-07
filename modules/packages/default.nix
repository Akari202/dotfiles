{pkgs}: {
  ghidra = pkgs.callPackage ../../modules/packages/ghidra.nix {
    ghidra = pkgs.ghidra-bin;
  };
  freecad = pkgs.callPackage ../../modules/packages/freecad.nix {};
  freecad-weekly = pkgs.callPackage ../../modules/packages/freecad.nix {
    version = "weekly-2026.11.04";
    hash = "sha256-a0zTnxbkb/LWHmCxqhRi7HIRByRCVwK958CYL9ZzAVs=";
  };
  imager = pkgs.callPackage ../../modules/packages/imager.nix {};
  keepassxc = pkgs.callPackage ../../modules/packages/keepassxc.nix {};
  kicad = pkgs.callPackage ../../modules/packages/kicad.nix {};
  bambu-studio = pkgs.callPackage ../../modules/packages/bambu-studio.nix {};
}
