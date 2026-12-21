{
  flake.modules.homeManager.gaming-apps = { pkgs, ... }: {
    home.packages = with pkgs; [
      prismlauncher
      unstable.vesktop
    ];
  };
}
