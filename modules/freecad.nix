{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.callPackage ./freecad-package.nix {
      # version = "weekly-2026.11.04";
      # hash = "sha256-a0zTnxbkb/LWHmCxqhRi7HIRByRCVwK958CYL9ZzAVs=";
    })
  ];
}
