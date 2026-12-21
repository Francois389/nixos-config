{
  flake.modules.homeManager.wallpapers = {
    programs.plasma = {
      enable = true;
      workspace.wallpaper = ./assets/jupiter-juno-mission.jpg;
      kscreenlocker.appearance.wallpaper = ./assets/croissant-jupiter-large.jpg;
    };

    # Contournement : `workspace.wallpaper` de plasma-manager ne s'applique pas toujours
    # (bug connu, voir issues #577/#583). `plasma-apply-wallpaperimage` exige une session
    # Plasma en cours : on l'exécute donc à l'ouverture de session, avec un court délai
    # pour laisser plasmashell démarrer.
    xdg.configFile."autostart/set-wallpaper.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Fond d'écran
      Exec=sh -c 'sleep 5; plasma-apply-wallpaperimage ${./assets/jupiter-juno-mission.jpg}'
    '';
  };
}
