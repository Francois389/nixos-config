{
  flake.modules.nixos.zsh = {
    programs.zsh.enable = true;
  };

  flake.modules.homeManager.zsh = { lib, osConfig, ... }: {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {
        update-nixos = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#$(hostname)";
      };

      oh-my-zsh = {
        enable = true;
        theme = "bira";
        plugins = [
          "git"
          "extract"
        ]
        ++ lib.optional (osConfig.virtualisation.docker.enable or false) "docker";
      };

      initContent = ''
        unalias ls 2>/dev/null

        ${builtins.readFile ./cli_aliases}
        ${builtins.readFile ./function_aliases}
      '';
    };
  };
}
