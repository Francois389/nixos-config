{
  flake.modules.homeManager.wezterm = { pkgs, ... }: {
    home.packages = [ pkgs.wezterm ];
    xdg.configFile."wezterm/wezterm.lua".source = ./wezterm.lua;
  };
}
