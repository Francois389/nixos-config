{
  flake.modules.homeManager.multimedia = { pkgs, ... }: {
    home.packages = with pkgs; [
      gimp
      freecad
      vlc
      deezer-desktop
      qbittorrent
    ];
  };
}
