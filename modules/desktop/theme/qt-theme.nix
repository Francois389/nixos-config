{
  flake.modules.homeManager.qt-theme = { pkgs, ... }: {
    qt.style.package = with pkgs; [
      darkly-qt5
      darkly
    ];
    qt.platformTheme.name = "qtct";
  };
}
