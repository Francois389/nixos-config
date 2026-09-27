{
  programs.plasma = {
    enable = true;

    shortcuts = {
      kwin."Window Maximize" = "Meta+Up";
      kwin.view_actual_size = [ "Meta+À" "Meta+0" ];
      kwin.view_zoom_in = [ "Meta++" "Meta+=" ];
      kwin.view_zoom_out = "Meta+-";

      plasmashell."activate application launcher" = [ "Meta" "Alt+F1" ];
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

      # --- Dialogues de fichiers (kdeglobals) ---
      kdeglobals."KFileDialog Settings"."Allow Expansion" = false;
      kdeglobals."KFileDialog Settings"."Automatically select filename extension" = true;
      kdeglobals."KFileDialog Settings"."Breadcrumb Navigation" = true;
      kdeglobals."KFileDialog Settings"."Decoration position" = 2;
      kdeglobals."KFileDialog Settings"."Show Full Path" = false;
      kdeglobals."KFileDialog Settings"."Show Inline Previews" = true;
      kdeglobals."KFileDialog Settings"."Show Preview" = false;
      kdeglobals."KFileDialog Settings"."Show Speedbar" = true;
      kdeglobals."KFileDialog Settings"."Show hidden files" = true;
      kdeglobals."KFileDialog Settings"."Sort by" = "Name";
      kdeglobals."KFileDialog Settings"."Sort directories first" = true;
      kdeglobals."KFileDialog Settings"."Sort hidden files last" = false;
      kdeglobals."KFileDialog Settings"."Sort reversed" = false;
      kdeglobals."KFileDialog Settings"."Speedbar Width" = 175;
      kdeglobals."KFileDialog Settings"."View Style" = "Simple";

      kdeglobals.PreviewSettings.EnableRemoteFolderThumbnail = false;
      kdeglobals.PreviewSettings.MaximumRemoteSize = 0;

      # --- Dolphin ---
      dolphinrc.CompactMode.PreviewSize = 64;
      dolphinrc.ContextMenu.ShowCopyMoveMenu = true;
      dolphinrc.General.AlwaysShowTabBar = true;
      dolphinrc.General.RememberOpenedTabs = false;
      dolphinrc.General.ShowFullPathInTitlebar = true;
      dolphinrc."KFileDialog Settings"."Places Icons Auto-resize" = false;
      dolphinrc."KFileDialog Settings"."Places Icons Static Size" = 22;
      dolphinrc.PreviewSettings.Plugins = "appimagethumbnail,comicbookthumbnail,kraorathumbnail,opendocumentthumbnail,directorythumbnail,ebookthumbnail,windowsexethumbnail,audiothumbnail,blenderthumbnail,cursorthumbnail,fontthumbnail,ffmpegthumbs,djvuthumbnail,mobithumbnail,gsthumbnail,rawthumbnail,imagethumbnail,exrthumbnail,jpegthumbnail,windowsimagethumbnail,svgthumbnail";

      # --- Kate ---
      katerc.General."Days Meta Infos" = 30;
      katerc.General."Save Meta Infos" = true;
      katerc.General."Show Full Path in Title" = false;
      katerc.General."Show Menu Bar" = true;
      katerc.General."Show Status Bar" = true;
      katerc.General."Show Tab Bar" = true;
      katerc.General."Show Url Nav Bar" = true;

      katerc."KTextEditor Renderer"."Animate Bracket Matching" = false;
      katerc."KTextEditor Renderer"."Auto Color Theme Selection" = true;
      katerc."KTextEditor Renderer"."Color Theme" = "Breeze Dark";
      katerc."KTextEditor Renderer"."Line Height Multiplier" = 1;
      katerc."KTextEditor Renderer"."Show Indentation Lines" = false;
      katerc."KTextEditor Renderer"."Show Whole Bracket Expression" = false;
      katerc."KTextEditor Renderer"."Text Font" = "Hack,10,-1,7,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";

      katerc.filetree.editShade = "183,220,246";
      katerc.filetree.listMode = false;
      katerc.filetree.middleClickToClose = false;
      katerc.filetree.shadingEnabled = true;
      katerc.filetree.showCloseButton = false;
      katerc.filetree.showFullPathOnRoots = false;
      katerc.filetree.showToolbar = true;
      katerc.filetree.sortRole = 0;
      katerc.filetree.viewShade = "211,190,222";

      # --- Clavier / pavé tactile ---
      kcminputrc.Keyboard.NumLock = 0;

      # --- kded ---
      kded5rc.Module-browserintegrationreminder.autoload = false;
      kded5rc.Module-device_automounter.autoload = false;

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

      # --- Menus contextuels (services de fichiers) ---
      kservicemenurc.Show.compressfileitemaction = true;
      kservicemenurc.Show.extractfileitemaction = true;
      kservicemenurc.Show.forgetfileitemaction = true;
      kservicemenurc.Show.hidefileitemaction = false;
      kservicemenurc.Show.installFont = true;
      kservicemenurc.Show.kactivitymanagerd_fileitem_linking_plugin = true;
      kservicemenurc.Show.kdiff3fileitemaction = true;
      kservicemenurc.Show.kio-admin = true;
      kservicemenurc.Show.makefileactions = true;
      kservicemenurc.Show.mountisoaction = true;
      kservicemenurc.Show.movetonewfolderitemaction = true;
      kservicemenurc.Show.runInKonsole = true;
      kservicemenurc.Show.setfoldericonitemaction = true;
      kservicemenurc.Show.slideshowfileitemaction = true;
      kservicemenurc.Show.tagsfileitemaction = true;
      kservicemenurc.Show.wallpaperfileitemaction = true;

      # --- Spectacle (captures d'écran) ---
      spectaclerc.ImageSave.translatedScreenshotsFolder = "Copies d'écran";
      spectaclerc.VideoSave.translatedScreencastsFolder = "Copies d'écran";

      # --- System Settings ---
      systemsettingsrc.systemsettings_sidebar_mode.HighlightNonDefaultSettings = false;

      # --- Baloo (indexation de fichiers) ---
      baloofilerc.General.dbVersion = 2;
    };
  };
}
