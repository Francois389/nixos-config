# Host serveur-vm : serveur en ligne de commande (sans bureau), pour tester en VM.
#
#   nixos-rebuild build-vm --flake .#serveur-vm
#   ./result/bin/run-serveur-vm-vm        # console dans le terminal
#   ssh -p 2222 alice@localhost           # SSH redirigé vers la VM
#
# Les utilisateurs sont définis dans modules/flake/meta-other.nix.
{ config, inputs, ... }:
{
  flake.nixosConfigurations.serveur-vm = inputs.nixpkgs.lib.nixosSystem {
    modules = [ config.flake.modules.nixos.host-serveur-vm ];
  };

  flake.modules.nixos.host-serveur-vm = { lib, ... }: {
    imports = with config.flake.modules.nixos; [
      nix-settings
      unstable-overlay
      networking
      locale-fr
      ssh
      system-tools
      docker
      users-other # comptes de my.users-other (pas de fsp ici)
    ];

    nixpkgs.hostPlatform = "x86_64-linux";
    networking.hostName = "serveur-vm";
    system.stateVersion = "26.05";

    # Valeurs de remplacement pour `nix flake check` (build-vm les remplace).
    fileSystems."/" = lib.mkDefault {
      device = "/dev/vda";
      fsType = "ext4";
    };
    boot.loader.grub.enable = false;

    virtualisation.vmVariant.virtualisation = {
      memorySize = 2048;
      cores = 2;
      graphics = false; # pas de fenêtre : console dans le terminal
      forwardPorts = [
        {
          from = "host";
          host.port = 2222;
          guest.port = 22;
        }
      ];
    };
  };
}
