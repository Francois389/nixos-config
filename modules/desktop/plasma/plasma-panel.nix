{
  flake.modules.homeManager.plasma-panel =
    let
      # Barre commune à tous les écrans ; seul le systray varie
      mkPanel = screen: trayItems: {
        inherit screen;
        location = "bottom";
        height = 44;
        floating = true;
        widgets = [
          {
            pager.general = {
              displayedText = "desktopNumber";
              selectingCurrentVirtualDesktop = "showDesktop";
              navigationWrapsAround = true;
            };
          }
          "org.kde.plasma.panelspacer"
          "org.kde.plasma.kickoff"
          {
            iconTasks.launchers = [
              "preferred://browser"
              "preferred://filemanager"
              "applications:org.wezfurlong.wezterm.desktop"
              "applications:org.kde.kate.desktop"
              "applications:vesktop.desktop"
              "applications:thunderbird.desktop"
            ];
          }
          "org.kde.plasma.panelspacer"
          "org.kde.plasma.marginsseparator"
          { systemTray.items = trayItems; }
          { digitalClock.time.showSeconds = "always"; }
          "org.kde.plasma.showdesktop"
        ];
      };
    in
    {
      programs.plasma.panels = [
        # Écran principal
        (mkPanel 0 {
          shown = [
            "org.kde.plasma.bluetooth"
            "org.kde.plasma.volume"
            "org.kde.plasma.networkmanagement"
            "org.kde.plasma.clipboard"
          ];
          hidden = [
            "org.kde.kdeconnect"
            "org.kde.merkuro.contact.applet"
            "vesktop_status_icon_1"
          ];
        })
        # Autres écrans
        (mkPanel [ 1 3 ] { })
      ];
    };
}
