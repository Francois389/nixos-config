{ config, pkgs, ... }:

{
  home.username = "fsp";
  home.homeDirectory = "/home/fsp";
  home.stateVersion = "26.05";

  xdg.configFile."wezterm/wezterm.lua".source = ./config/wezterm/wezterm.lua;

  programs.zsh = {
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

  programs.git = {
    enable = true;
    settings = {
      user = {
        name  = "François SP";
        email = "francois-sp@gmx.fr";
      };
      init.defaultBranch = "main";
    };
  };
  programs = {
    fzf.enable = true;
    zoxide.enable = true;
    bat.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  home.packages = with pkgs; [
    ripgrep
    eza
    fastfetch
    fd
    dust
    lazygit
    pnpm
    python3
    
    affine
  ];

  # Theme KDE
  qt.style.package = with pkgs; [ darkly-qt5 darkly ];
  qt.platformTheme.name = "qtct";
}
