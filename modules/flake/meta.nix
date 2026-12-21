{ lib, ... }:
{
  options.my.user-fsp = lib.mkOption {
    type = lib.types.attrsOf lib.types.anything;
    description = "Informations de mon utilisateur principal.";
  };

  config.my.user-fsp = {
    name = "fsp";
    description = "François";
    fullName = "François SP";
    email = "francois-sp@gmx.fr";
  };
}
