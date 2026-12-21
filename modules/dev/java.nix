{
  flake.modules.homeManager.java = { pkgs, ... }: {
    home.file = {
      ".jdks/jdk17".source = pkgs.jdk17.home;
      ".jdks/jdk21".source = pkgs.jdk21.home;
      ".jdks/jdk25".source = pkgs.jdk25.home;
    };
    home.packages = with pkgs; [
      jdk25
      maven
    ];
  };
}
