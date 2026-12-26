{
  flake.modules.homeManager.mindustry = { pkgs, ... }: {
    home.packages = with pkgs; [
      mindustry
    ];
  };
}
