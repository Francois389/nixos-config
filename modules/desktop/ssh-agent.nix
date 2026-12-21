{
  flake.modules.homeManager.ssh-agent = {
    xdg.configFile."autostart/ssh-add.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=ssh-add
      Exec=sh -c 'SSH_ASKPASS_REQUIRE=prefer ssh-add ~/.ssh/id_ed25519 < /dev/null'
    '';
  };
}
