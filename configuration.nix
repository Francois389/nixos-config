{ config, pkgs, ... }:

let
  sddmBackground = pkgs.runCommand "sddm-bg" {} ''
    mkdir -p $out
    cp ${./image/croissant-jupiter-large.jpg} $out/background.jpg
  '';
  sddmTheme = pkgs.writeTextDir "share/sddm/themes/breeze/theme.conf.user" ''
    [General]
    background=${sddmBackground}/background.jpg
  '';
in
{
  imports = [
    ./hardware-configuration.nix
    ./modules/desktop.nix
    ./modules/audio.nix
    ./modules/gaming.nix
    ./modules/users.nix
    ./modules/services.nix
  ];

  security.pki.caCertificateBlacklist = [
    "Comodo AAA Services root"
    "emSign ECC Root CA - G3"
  ];


  my.services.enable = true;
  # my.services.languagetool.enable = false;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.tmp.cleanOnBoot = true;
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  networking = {
    hostName = "fsp-hp";
    wireless.enable = true;
    networkmanager.enable = true;
    firewall = {
      allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
      allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];
    };
  };

  time.timeZone = "Europe/Paris";

  i18n.defaultLocale = "fr_FR.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nixpkgs.config.allowUnfree = true;

  virtualisation.docker.enable = true;
  virtualisation.virtualbox.host.enable = true;
  users.users.fsp.extraGroups = [ "vboxusers" ];

  environment.systemPackages = with pkgs; [
    sddmTheme

    vim
    wget
    git
    wezterm
    vlc

    kdePackages.kcalc # Calculatrice
    kdePackages.kcharselect # Table de caractères
    kdePackages.kclock # Horloge
    kdePackages.kcolorchooser # Sélecteur de couleur
    kdePackages.kolourpaint # Programme de dessin simple
    kdePackages.ksystemlog # Visionneuse de logs système
    kdePackages.sddm-kcm # Module de configuration SDDM
    kdiff3 # Comparaison de fichiers/dossiers
    kdePackages.isoimagewriter # Écriture d'ISO hybrides sur clé USB
    kdePackages.partitionmanager # Gestion des disques et partitions
    hardinfo2 # Benchmarks et infos matérielles
    wayland-utils # Outils de diagnostic Wayland
    wl-clipboard # Presse-papier Wayland
  ];

  programs.mtr.enable = true;

  services.openssh.enable = true;
  programs.ssh.startAgent = true;
  programs.ssh.extraConfig = ''
    AddKeysToAgent yes
  '';

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };

  # Imprimante
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  nix.settings.auto-optimise-store = true;
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/fsp/nixos-dotfiles";
  };
  programs.nix-ld.enable = true;

  # Ne pas modifier sans avoir lu la doc :
  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.05";
}
