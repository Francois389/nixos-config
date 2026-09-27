{ config, pkgs, ... }:

{
  users.users."fsp" = {
    isNormalUser = true;
    description = "François";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
      thunderbird
    ];
    shell = pkgs.zsh;
  };

  security.sudo.extraConfig = ''
    Defaults rootpw
  '';

  programs.firefox.enable = true;
  programs.zsh.enable = true;
}
