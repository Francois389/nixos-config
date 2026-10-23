{ config, lib, pkgs, ... }:

# Services Docker maison (Traefik, Dockhand, LanguageTool), activables un par un.
#
#   my.services.enable = true;              # active tout
#   my.services.languagetool.enable = false; # désactive une stack
#   my.services.domain = "localhost";        # suffixe des hôtes (cf. certificat mkcert)

let
  cfg = config.my.services;
  inherit (lib) mkIf mkMerge mkOption mkEnableOption types;

  stateDir = "/var/lib/services";

  # Nom du volume Docker existant de Dockhand (vérifier avec `docker volume ls`).
  # Avec docker compose, il était préfixé par le nom du projet.
  dockhandVolume = "dockhand_dockhand_data";

  host = name: "${name}.${cfg.domain}";

  # Labels Traefik d'un service exposé en HTTPS.
  # `port` = port DANS le conteneur (pas le port publié sur l'hôte).
  routerLabels = name: port: {
    "traefik.enable" = "true";
    "traefik.docker.network" = "proxy";
    "traefik.http.routers.${name}.rule" = "Host(`${host name}`)";
    "traefik.http.routers.${name}.entrypoints" = "websecure";
    "traefik.http.routers.${name}.tls" = "true";
    "traefik.http.services.${name}.loadbalancer.server.port" = toString port;
  };

  # Config dynamique Traefik : le certificat mkcert (chemins dans le conteneur).
  tlsConfig = pkgs.writeText "traefik-tls.yml" ''
    tls:
      certificates:
        - certFile: /certs/local.pem
          keyFile: /certs/local-key.pem
  '';

  mkStackEnable = what: mkOption {
    type = types.bool;
    default = cfg.enable;
    description = "Activer ${what}.";
  };

  anyEnabled = cfg.traefik.enable || cfg.dockhand.enable || cfg.languagetool.enable;

  # Chaque conteneur attend le réseau Docker partagé « proxy ».
  needsProxyNetwork = {
    requires = [ "docker-network-proxy.service" ];
    after = [ "docker-network-proxy.service" ];
  };
in
{
  options.my.services = {
    enable = mkEnableOption "les services Docker maison (Traefik, Dockhand, LanguageTool)";
    domain = mkOption {
      type = types.str;
      default = "localhost";
      description = "Suffixe des noms d'hôtes (ex. dockhand.localhost). Doit correspondre aux SAN du certificat.";
    };
    traefik.enable = mkStackEnable "Traefik (reverse proxy HTTPS)";
    dockhand.enable = mkStackEnable "Dockhand";
    languagetool.enable = mkStackEnable "LanguageTool";
  };

  config = mkIf anyEnabled (mkMerge [
    # --- Socle commun ---
    {
      virtualisation.docker.enable = true;
      virtualisation.oci-containers.backend = "docker";

      systemd.services.docker-network-proxy = {
        description = "Réseau Docker partagé « proxy »";
        after = [ "docker.service" ];
        requires = [ "docker.service" ];
        wantedBy = [ "multi-user.target" ];
        path = [ config.virtualisation.docker.package ];
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        script = ''
          docker network inspect proxy >/dev/null 2>&1 || docker network create proxy
        '';
      };
    }

    # --- Traefik ---
    (mkIf cfg.traefik.enable {
      # Fait confiance à la CA mkcert (certificat PUBLIC de la CA, jamais sa clé).
      security.pki.certificateFiles = [ ../certs/rootCA.pem ];

      # Clé privée du certificat, chiffrée avec agenix, déchiffrée dans /run/agenix.
      age.secrets.traefik-local-key.file = ../secrets/traefik-local-key.age;

      systemd.services.docker-traefik = needsProxyNetwork;

      virtualisation.oci-containers.containers.traefik = {
        image = "traefik:v3.6";
        cmd = [
          "--providers.docker=true"
          "--providers.docker.exposedbydefault=false"
          "--providers.docker.network=proxy"
          "--providers.file.filename=/config/tls.yml"
          "--entrypoints.web.address=:80"
          "--entrypoints.web.http.redirections.entrypoint.to=websecure"
          "--entrypoints.web.http.redirections.entrypoint.scheme=https"
          "--entrypoints.websecure.address=:443"
          "--api.dashboard=true"
        ];
        ports = [
          "127.0.0.1:80:80"
          "127.0.0.1:443:443"
        ];
        volumes = [
          "/var/run/docker.sock:/var/run/docker.sock:ro"
          "${../certs/local.pem}:/certs/local.pem:ro"
          "${config.age.secrets.traefik-local-key.path}:/certs/local-key.pem:ro"
          "${tlsConfig}:/config/tls.yml:ro"
        ];
        extraOptions = [ "--network=proxy" ];
        labels = {
          "traefik.enable" = "true";
          "traefik.http.routers.dashboard.rule" = "Host(`${host "traefik"}`)";
          "traefik.http.routers.dashboard.entrypoints" = "websecure";
          "traefik.http.routers.dashboard.tls" = "true";
          "traefik.http.routers.dashboard.service" = "api@internal";
        };
      };
    })

    # --- Dockhand ---
    (mkIf cfg.dockhand.enable {
      systemd.services.docker-dockhand = needsProxyNetwork;

      virtualisation.oci-containers.containers.dockhand = {
        image = "fnsys/dockhand:latest";
        # Port publié conservé en local uniquement ; supprimable une fois tout passé par Traefik.
        ports = [ "127.0.0.1:3000:3000" ];
        volumes = [
          "/var/run/docker.sock:/var/run/docker.sock"
          "${dockhandVolume}:/app/data"
        ];
        extraOptions = [ "--network=proxy" ];
        labels = routerLabels "dockhand" 3000;
      };
    })

    # --- LanguageTool ---
    (mkIf cfg.languagetool.enable {
      systemd.tmpfiles.rules = [
        "d ${stateDir} 0755 root root - -"
        "d ${stateDir}/languagetool 0755 root root - -"
        "d ${stateDir}/languagetool/ngrams 0755 783 783 - -"
        "d ${stateDir}/languagetool/fasttext 0755 783 783 - -"
      ];

      systemd.services.docker-languagetool = needsProxyNetwork;

      virtualisation.oci-containers.containers.languagetool = {
        image = "meyay/languagetool:latest";
        # Port publié conservé en local (extension navigateur éventuelle) ; supprimable.
        ports = [ "127.0.0.1:2081:8081" ];
        environment = {
          download_ngrams_for_langs = "fr, en";
          MAP_UID = "783";
          MAP_GID = "783";
        };
        volumes = [
          "${stateDir}/languagetool/ngrams:/ngrams"
          "${stateDir}/languagetool/fasttext:/fasttext"
        ];
        extraOptions = [
          "--network=proxy"
          "--read-only"
          "--tmpfs=/tmp:exec"
          "--cap-drop=ALL"
          "--cap-add=CHOWN"
          "--cap-add=DAC_OVERRIDE"
          "--cap-add=SETUID"
          "--cap-add=SETGID"
          "--security-opt=no-new-privileges"
        ];
        # 8081 = port interne du conteneur (le 2081 de l'ancien compose est le port hôte).
        labels = routerLabels "languagetool" 8081;
      };
    })
  ]);
}
