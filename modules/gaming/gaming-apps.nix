{
  flake.modules.homeManager.gaming-apps = { pkgs, ... }: {
    home.packages = with pkgs; [
      (discord.override {
        commandLineArgs = "--enable-features=UseOzonePlatform,WebRTCPipeWireCapturer --ozone-platform=wayland";
      })
      prismlauncher
    ];
  };
}
