{
  flake.modules.nixos.mindustry-server = { lib, pkgs, ... }: {
    networking.firewall = {
      allowedTCPPorts = [ 6567 ];
      allowedUDPPorts = [ 6567 ];
    };

    environment.systemPackages = [
      (pkgs.writeShellScriptBin "mindustry-console" ''
        journalctl -u mindustry-server -f -n 30 -o cat &
        trap "kill $!" EXIT
        while IFS= read -r cmd; do
          echo "$cmd" > /run/mindustry-server.stdin
        done
      '')
    ];

    # Canal pour envoyer des commandes à la console du serveur
    systemd.sockets.mindustry-server = {
      socketConfig = {
        ListenFIFO = "/run/mindustry-server.stdin";
        SocketMode = "0600";
        RemoveOnStop = true;
      };
    };

    systemd.services.mindustry-server = {
      description = "Serveur Mindustry";
      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ];
      after = [
        "network-online.target"
        "mindustry-server.socket"
      ];
      requires = [ "mindustry-server.socket" ];

      serviceConfig = {
        ExecStart = "${lib.getExe' pkgs.mindustry-server "mindustry-server"} host";
        DynamicUser = true;
        StateDirectory = "mindustry-server";
        WorkingDirectory = "/var/lib/mindustry-server";
        StandardInput = "socket";
        StandardOutput = "journal";
        StandardError = "journal";
        Restart = "on-failure";
      };
    };
  };
}
