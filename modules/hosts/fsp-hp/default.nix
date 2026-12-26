{ config, inputs, ... }:
{
  flake.nixosConfigurations.fsp-hp = inputs.nixpkgs.lib.nixosSystem {
    modules = [ config.flake.modules.nixos.host-fsp-hp ];
  };

  flake.modules.nixos.host-fsp-hp = {
    imports =
      (with config.flake.modules.nixos; [
        nix-settings
        unstable-overlay
        nix-ld
        boot
        networking
        locale-fr
        ssh
        sudo
        system-tools

        bluetooth
        audio
        printing

        plasma
        fonts
        desktop-tools
        kdeconnect

        docker
        virtualbox
        steam
        mindustry-server

        firefox
        zsh
        home-manager
        user-fsp
      ])
      ++ [ ./_hardware-configuration.nix ];

    networking.hostName = "fsp-hp";
    system.stateVersion = "26.05";

    home-manager.users.${config.my.user-fsp.name} = {
      imports = with config.flake.modules.homeManager; [
        user-base

        zsh
        cli-tools
        git
        ssh-agent

        plasma-home
        plasma-apps
        plasma-panel
        qt-theme
        gtk-theme
        wallpapers
        wezterm
        kdeconnect
        desktop-tools

        java
        ide
        dev-tools

        mail
        office
        multimedia
        gaming-apps
        plantapp

        mindustry
      ];

      my.git.signing.enable = true;
      my.git.signing.allowedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPq8uDeoYFBCiZUbfKS+y3ud9gDm7ZU+SU5VOy66W4PO francois-sp@gmx.fr"
      ];
    };
  };
}
