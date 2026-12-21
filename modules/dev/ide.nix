{
  flake.modules.homeManager.ide = { pkgs, ... }: {
    home.packages = with pkgs; [
      intellij-idea
      vscode
      eclipses.eclipse-modeling
    ];
  };
}
