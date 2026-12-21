{
  flake.modules.homeManager.mail = { pkgs, ... }: {
    home.packages = with pkgs; [
      thunderbird
    ];
  };
}
