{
  flake.modules.homeManager.plasma-home = { pkgs, ... }: {
    home.packages = [ pkgs.papirus-icon-theme ];

    programs.plasma = {
      enable = true;

      workspace.colorScheme = "BreezeDark";

      shortcuts = {
        kwin."Window Maximize" = "Meta+Up";
        kwin.view_actual_size = [
          "Meta+À"
          "Meta+0"
        ];
        kwin.view_zoom_in = [
          "Meta++"
          "Meta+="
        ];
        kwin.view_zoom_out = "Meta+-";

        plasmashell."activate application launcher" = [
          "Meta"
          "Alt+F1"
        ];
        plasmashell."activate task manager entry 1" = "Meta+&";
        plasmashell."activate task manager entry 2" = "Meta+É";
        plasmashell."activate task manager entry 3" = "Meta+\"";
        plasmashell."activate task manager entry 4" = "Meta+'";
        plasmashell."activate task manager entry 5" = "Meta+(";
        plasmashell.show-on-mouse-pos = "Meta+V";
      };

      configFile = {
        # --- Apparence globale ---
        kdeglobals.Icons.Theme = "Papirus-Dark";
        kdeglobals.KDE.widgetStyle = "Darkly";
        kdeglobals.KDE.contrast = 4;
        kdeglobals.KDE.frameContrast = 0.2;
        kdeglobals.KDE.ShowDeleteCommand = false;
        kdeglobals.General.UseSystemBell = true;

        kdeglobals.WM.activeBackground = "39,44,49";
        kdeglobals.WM.activeBlend = "252,252,252";
        kdeglobals.WM.activeForeground = "252,252,252";
        kdeglobals.WM.inactiveBackground = "32,36,40";
        kdeglobals.WM.inactiveBlend = "161,169,177";
        kdeglobals.WM.inactiveForeground = "161,169,177";

        plasmarc.Theme.name = "breeze-dark";
        ksplashrc.KSplash.Theme = "org.kde.breeze.desktop";
        plasma-localerc.Formats.LANG = "fr_FR.UTF-8";

        # --- Terminal par défaut (wezterm) ---
        kdeglobals.General.TerminalApplication = "wezterm start --cwd .";
        kdeglobals.General.TerminalService = "org.wezfurlong.wezterm.desktop";

        # --- Clavier / pavé tactile ---
        kcminputrc.Keyboard.NumLock = 0;

        # --- Confirmations / IO ---
        kiorc.Confirmations.ConfirmDelete = true;
        kiorc.Confirmations.ConfirmEmptyTrash = true;
        kiorc.Confirmations.ConfirmTrash = false;
        kiorc."Executable scripts".behaviourOnLaunch = "alwaysAsk";

        # --- KRunner ---
        krunnerrc.General.FreeFloating = true;

        # --- Portefeuille KDE ---
        kwalletrc.Wallet."First Use" = false;

        # --- KWin (effets, comportement, déco) ---
        kwinrc.Desktops.Number = 3;
        kwinrc.Desktops.Rows = 1;
        kwinrc.Desktops.Name_1 = "Alice";
        kwinrc.Desktops.Name_2 = "Bob";
        kwinrc.Desktops.Name_3 = "Charle";

        kwinrc.Effect-mousemark.Arrowdrawalt = true;
        kwinrc.Effect-mousemark.Arrowdrawcontrol = false;
        kwinrc.Effect-mousemark.Freedrawcontrol = true;
        kwinrc.Effect-shakecursor.Magnification = 10;
        kwinrc.Plugins.mousemarkEnabled = true;

        kwinrc.MouseBindings.CommandTitlebarWheel = "Change Opacity";
        kwinrc.Windows.RollOverDesktops = true;
        kwinrc.Xwayland.Scale = 1;
        kwinrc."org.kde.kdecoration2".theme = "Darkly";

        # --- Spectacle (captures d'écran) ---
        spectaclerc.ImageSave.translatedScreenshotsFolder = "Copies d'écran";
        spectaclerc.VideoSave.translatedScreencastsFolder = "Copies d'écran";

        # --- System Settings ---
        systemsettingsrc.systemsettings_sidebar_mode.HighlightNonDefaultSettings = false;

        # --- Baloo (indexation de fichiers) ---
        baloofilerc.General.dbVersion = 2;
      };
    };
  };
}
