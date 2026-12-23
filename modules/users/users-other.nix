{ config, lib, ... }:
{
  flake.modules.nixos.users-other = { pkgs, ... }: {
    users.users = lib.listToAttrs (
      map (
        u:
        lib.nameValuePair u.name {
          isNormalUser = true;
          description = u.description;
          extraGroups = u.extraGroups;
          shell = pkgs.${u.shell};
          initialPassword = u.initialPassword;
        }
      ) config.my.users-other
    );
  };
}
