{
  flake.modules.homeManager.plasma-apps = {
    programs.plasma = {
      enable = true;

      configFile = {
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
      };
    };
  };
}
