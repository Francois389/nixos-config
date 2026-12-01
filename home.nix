{ config, pkgs, lib, pkgs-unstable, plantapp, ... }:

{
  imports = [
    ./config/plasma/plasma-config.nix
  ];

  home.username = "fsp";
  home.homeDirectory = "/home/fsp";
  home.stateVersion = "26.05";

  xdg.configFile."wezterm/wezterm.lua".source = ./config/wezterm/wezterm.lua;

  # Charge la clé SSH dans l'agent à l'ouverture de session KDE
  # (nécessaire pour la signature des commits avec id_ed25519.pub)
  xdg.configFile."autostart/ssh-add.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=ssh-add
    Exec=sh -c 'SSH_ASKPASS_REQUIRE=prefer ssh-add ~/.ssh/id_ed25519 < /dev/null'
  '';

  services.kdeconnect = {
    enable = true;
    indicator = true;
  };

  # Tous les "programs.*" regroupés dans un seul bloc pour éviter
  # toute confusion sur la fusion des attributs.
  programs = {
    git = {
      enable = true;
      signing = {
        key = "~/.ssh/id_ed25519.pub";
        signByDefault = true;
      };
      settings = {
        gpg.format = "ssh";
        gpg.ssh.allowedSignersFile = "${config.xdg.configHome}/git/allowed_signers";
        user = {
          name  = "François SP";
          email = "francois-sp@gmx.fr";
        };
        init.defaultBranch = "main";
      };
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {
        update-nixos = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#fsp-hp";
      };

      oh-my-zsh = {
        enable = true;
        theme = "bira";
        plugins = [
          "git"
          "extract"
        ];
      };

      initContent = ''
        unalias ls 2>/dev/null

        ${builtins.readFile ./config/zsh/cli_aliases}
        ${builtins.readFile ./config/zsh/function_aliases}
      '';
    };

    fzf.enable = true;
    zoxide = {
      enable = true;
      enableZshIntegration = true;
      options = [
        "--cmd cd"
      ];
    };
    bat.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
      silent = true;
      config.global = {
        hide_env_diff = true;
      };
    };

    firefox.policies.Certificates.ImportEnterpriseRoots = true;
  };
  home.activation.allowedSigners = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -f "$HOME/.ssh/id_ed25519.pub" ]; then
      run mkdir -p "$HOME/.config/git"
      echo "${config.programs.git.settings.user.email} $(cat "$HOME/.ssh/id_ed25519.pub")" \
        > "$HOME/.config/git/allowed_signers"
    fi
  '';

  # Theme KDE
  qt.style.package = with pkgs; [ darkly-qt5 darkly ];
  qt.platformTheme.name = "qtct";

  programs.plasma = {
    enable = true;
    workspace.wallpaper = builtins.path {
      path = ./image/jupiter-juno-mission.jpg;
      name = "jupiter-juno-mission.jpg";
    };
    kscreenlocker.appearance.wallpaper = builtins.path {
      path = ./image/croissant-jupiter-large.jpg;
      name = "croissant-jupiter-large.jpg";
    };
  };

  home.file = {
    ".jdks/jdk17".source = pkgs.jdk17.home;
    ".jdks/jdk21".source = pkgs.jdk21.home;
    ".jdks/jdk25".source = pkgs.jdk25.home;
  };

  home.packages = with pkgs; [
    # CLI / outils système
    ripgrep
    eza
    fastfetch
    fd
    dust
    lazygit
    jq
    btop
    zenmap
    nmap
    zoxide

    # Dev
    pnpm
    python3
    jdk25
    (jetbrains.idea.override {
     vmopts = ''
     -Dawt.toolkit.name=XToolkit
     '';
    })
    bruno
    maven
    vscode
    eclipses.eclipse-modeling
    pv
    android-studio

    # Bureautique / productivité
    libreoffice
    affine
    kdePackages.kruler
    teams-for-linux

    # Multimédia / création
    gimp
    freecad
    vlc
    (pkgs.callPackage ./pkgs/tigertag-studio.nix { })

    # Loisirs
    prismlauncher
    deezer-desktop
  ] ++ [
    pkgs-unstable.pangolin-cli
    pkgs-unstable.vesktop
  ] ++ [
    plantapp.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
