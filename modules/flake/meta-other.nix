# Autres utilisateurs (liste). Chaque élément devient un compte NixOS via
# users/other.nix (module `users-other`, à importer dans les hosts concernés).
#
# Exemple (ex. pour un host `serveur-vm`) :
#
#   config.my.users-other = [
#     {
#       name = "alice";
#       description = "Alice";
#       extraGroups = [ "wheel" "docker" ];  # « docker » seulement si le host importe le module docker
#       initialPassword = "changeme";
#     }
#   ];
{ lib, ... }:
{
  options.my.users-other = lib.mkOption {
    type = lib.types.listOf (
      lib.types.submodule {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
            description = "Nom de connexion.";
          };
          description = lib.mkOption {
            type = lib.types.str;
            default = "";
            description = "Nom complet affiché.";
          };
          extraGroups = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "Groupes supplémentaires (ex. wheel, docker).";
          };
          shell = lib.mkOption {
            type = lib.types.str;
            default = "bash";
            description = "Nom du paquet shell dans pkgs (bash, zsh, fish…).";
          };
          initialPassword = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
            description = "Mot de passe initial (à changer ensuite).";
          };
        };
      }
    );
    default = [ ];
    description = "Utilisateurs autres que l'utilisateur principal.";
  };

  config.my.users-other = [
    {
      name = "alice";
      description = "Alice";
      extraGroups = [
        "wheel"
        "docker"
      ];
      initialPassword = "123456789";
    }
  ];
}
