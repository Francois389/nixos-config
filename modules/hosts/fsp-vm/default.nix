# Host fsp-vm : machine virtuelle de test (aussi un modèle pour un futur host).
#
#   nixos-rebuild build-vm --flake .#fsp-vm
#   ./result/bin/run-fsp-vm-vm        # utilisateur fsp, mot de passe : fsp
#
# Différences avec fsp-hp : pas de matériel réel (bluetooth, impression, Steam,
# VirtualBox, KDE Connect), pas de `boot` ni de `sudo` (rootpw) — sudo utilise
# donc le mot de passe de fsp — et signature git désactivée (pas de clé SSH).
{ config, inputs, ... }:
{
  flake.nixosConfigurations.fsp-vm = inputs.nixpkgs.lib.nixosSystem {
    modules = [ config.flake.modules.nixos.host-fsp-vm ];
  };

  flake.modules.nixos.host-fsp-vm = { lib, ... }: {
    imports = with config.flake.modules.nixos; [
      nix-settings
      unstable-overlay
      nix-ld
      networking
      locale-fr
      ssh
      system-tools
      audio
      plasma
      fonts
      desktop-tools
      docker
      firefox
      zsh
      home-manager
      user-fsp
    ];

    nixpkgs.hostPlatform = "x86_64-linux";

    # Valeurs de remplacement pour que `nix flake check` puisse évaluer ce host.
    # `build-vm` les remplace par son propre disque et son propre démarrage.
    fileSystems."/" = lib.mkDefault {
      device = "/dev/vda";
      fsType = "ext4";
    };
    boot.loader.grub.enable = false;
    networking.hostName = "fsp-vm";
    system.stateVersion = "26.05";

    users.users.${config.my.user-fsp.name}.initialPassword = "fsp";

    virtualisation.vmVariant.virtualisation = {
      memorySize = 6144;
      cores = 4;
    };

    home-manager.users.${config.my.user-fsp.name} = {
      imports = with config.flake.modules.homeManager; [
        user-base
        zsh
        cli-tools
        git
        plasma-home
        plasma-apps
        qt-theme
        gtk-theme
        wallpapers
        wezterm
        desktop-tools
      ];

      my.git.signing.enable = false;
    };
  };
}
