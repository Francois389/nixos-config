{
  flake.modules.nixos.plasma =
    { pkgs, ... }:
    let
      sddmBackground = pkgs.runCommand "sddm-bg" { } ''
        mkdir -p $out
        cp ${../theme/assets/croissant-jupiter-large.jpg} $out/background.jpg
      '';
      sddmTheme = pkgs.writeTextDir "share/sddm/themes/breeze/theme.conf.user" ''
        [General]
        background=${sddmBackground}/background.jpg
      '';
    in
    {
      services.xserver.enable = true;
      services.displayManager.sddm.enable = true;
      services.desktopManager.plasma6.enable = true;
      services.libinput.enable = true;

      programs.dconf.enable = true;

      environment.systemPackages = [ sddmTheme ];
    };
}
