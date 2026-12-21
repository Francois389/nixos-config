# Outils en ligne de commande (utilisables sur tout host, y compris sans bureau).
{
  flake.modules.homeManager.cli-tools = { pkgs, ... }: {
    programs = {
      fzf.enable = true;
      zoxide = {
        enable = true;
        enableZshIntegration = true;
        options = [ "--cmd cd" ];
      };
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
      jq
      btop
      nmap
      unstable.pangolin-cli
    ];
  };
}
