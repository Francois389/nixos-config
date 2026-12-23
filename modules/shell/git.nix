# Git : identité commune + signature SSH des commits, activable par host.
#
#   my.git.signing.enable = true;                 # signe les commits (clé ~/.ssh/id_ed25519)
#   my.git.signing.allowedKeys = [ "ssh-ed25519 AAAA… fsp@autre-machine" ];
#       # clés publiques supplémentaires reconnues lors de la vérification locale
# `top` donne accès à la config flake-parts (le `config` interne est celui de Home Manager).
{ config, ... }@top:
{
  flake.modules.homeManager.git =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.git.signing;
      extraSigners = pkgs.writeText "allowed_signers-extra" (
        lib.concatMapStrings (k: "${top.config.my.user-fsp.email} ${k}\n") cfg.allowedKeys
      );
    in
    {
      options.my.git.signing = {
        enable = lib.mkEnableOption "la signature SSH des commits";
        allowedKeys = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Clés publiques SSH supplémentaires ajoutées à allowed_signers.";
        };
      };

      config = lib.mkMerge [
        {
          programs.git = {
            enable = true;
            settings = {
              user = {
                name = top.config.my.user-fsp.fullName;
                email = top.config.my.user-fsp.email;
              };
              init.defaultBranch = "main";
            };
          };
        }

        (lib.mkIf cfg.enable {
          programs.git = {
            signing = {
              key = "~/.ssh/id_ed25519.pub";
              signByDefault = true;
            };
            settings = {
              gpg.format = "ssh";
              gpg.ssh.allowedSignersFile = "${config.xdg.configHome}/git/allowed_signers";
            };
          };

          # allowed_signers = clé locale (si elle existe) + clés de allowedKeys.
          home.activation.allowedSigners = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
            run mkdir -p "$HOME/.config/git"
            {
              if [ -f "$HOME/.ssh/id_ed25519.pub" ]; then
                echo "${top.config.my.user-fsp.email} $(cat "$HOME/.ssh/id_ed25519.pub")"
              fi
              cat ${extraSigners}
            } > "$HOME/.config/git/allowed_signers"
          '';
        })
      ];
    };
}
