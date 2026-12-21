{ inputs, ... }:
{
  flake.modules.homeManager.plantapp = { pkgs, ... }: {
    home.packages = [
      inputs.plantapp.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
