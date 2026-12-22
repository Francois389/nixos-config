{
  flake.modules.homeManager.wallpapers = {
    programs.plasma = {
      enable = true;
      workspace.wallpaper = "${./assets/jupiter-juno-mission.jpg}";
      kscreenlocker.appearance.wallpaper = "${./assets/croissant-jupiter-large.jpg}";
    };
  };
}
