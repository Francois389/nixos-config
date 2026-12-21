{
  flake.modules.homeManager.office = { pkgs, ... }: {
    home.packages = with pkgs; [
      libreoffice
      affine
      teams-for-linux
      kdePackages.kruler
      kdePackages.kate
    ];
  };
}
