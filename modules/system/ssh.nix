{
  flake.modules.nixos.ssh = {
    services.openssh.enable = true;
    programs.ssh.startAgent = true;
    programs.ssh.extraConfig = ''
      AddKeysToAgent yes
    '';
  };
}
