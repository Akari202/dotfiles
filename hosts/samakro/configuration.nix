{
  inputs,
  self,
  pkgs,
  ...
}: let
  localPkgs = import ../../modules/packages {inherit pkgs;};
in {
  environment.systemPackages = with pkgs; [
    # Graphical applications
    unstable.kitty
    unstable.ladybird
    mpv
    firefox-bin-unwrapped
    (prismlauncher.override {
      jdks = [
        zulu25
      ];
    })
    unstable.qbittorrent
    neovide
    localPkgs.freecad
    localPkgs.freecad-weekly
    localPkgs.imager
    localPkgs.keepassxc
    localPkgs.kicad
    localPkgs.bambu-studio

    # Cli tools
    pinentry_mac
    darwin.trash
    unstable.typst
    unstable.devenv
    sops
    zsh-patina

    # Installed outside of Nix:
    # Calibre
    # mullvad-vpn
    # steam

    # Installed from app store
    # Affinity Designer
    # Affinity Photo

    # Not installed
    # ghidra
    # matlab
    # nerd-fonts.symbols-only
    # (octave.withPackages (octavePkgs:
    #   with octavePkgs; [
    #     symbolic
    #   ]))
  ];

  imports = [
    inputs.nixvim.nixDarwinModules.nixvim
    ../common/configuration.nix
    ./settings.nix
  ];

  # nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePackages = [
    "firefox-bin-unwrapped"
  ];
  system.configurationRevision = self.rev or self.dirtyRev or null;
  system.stateVersion = 7;
  nix.settings.trusted-users = ["root" "akari"];
}
