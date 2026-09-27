{ config, pkgs, ... }:

{
  services.xserver.enable = true;

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.xserver.xkb = {
    layout = "fr";
    variant = "oss_nodeadkeys";
  };

  console.keyMap = "fr";

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  services.printing.enable = true;
  services.libinput.enable = true;
}
