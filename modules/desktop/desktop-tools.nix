{
  flake.modules.nixos.desktop-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      hardinfo2 # Benchmarks et infos matérielles
      wayland-utils # Outils de diagnostic Wayland
      wl-clipboard # Presse-papier Wayland

      kdePackages.kcalc # Calculatrice
      kdePackages.kcharselect # Table de caractères
      kdePackages.kclock # Horloge
      kdePackages.kcolorchooser # Sélecteur de couleur
      kdePackages.kolourpaint # Programme de dessin simple
      kdePackages.ksystemlog # Visionneuse de logs système
      kdePackages.sddm-kcm # Module de configuration SDDM
      kdePackages.isoimagewriter # Écriture d'ISO hybrides sur clé USB
      kdePackages.partitionmanager # Gestion des disques et partitions
      kdiff3 # Comparaison de fichiers/dossiers
    ];
  };

  flake.modules.homeManager.desktop-tools = { pkgs, ... }: {
    home.packages = [ pkgs.zenmap ];
    # Alias dépendant de wl-clipboard
    programs.zsh.shellAliases.copy = "wl-copy";
  };
}
