# `top` donne accès à la config flake-parts (le `config` interne est celui de NixOS).
{ config, ... }@top:
{
  flake.modules.nixos.user-fsp =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      users.users.${top.config.my.user-fsp.name} = {
        isNormalUser = true;
        description = top.config.my.user-fsp.description;
        extraGroups = [
          "networkmanager"
          "wheel"
        ]
        ++ lib.optional config.virtualisation.docker.enable "docker"
        ++ lib.optional config.virtualisation.virtualbox.host.enable "vboxusers";
        shell = pkgs.zsh;
      };

      programs.nh.flake = "/home/${top.config.my.user-fsp.name}/nixos-dotfiles";
    };

  flake.modules.homeManager.user-base = {
    home.username = config.my.user-fsp.name;
    home.homeDirectory = "/home/${config.my.user-fsp.name}";
    home.stateVersion = "26.05";
  };
}
