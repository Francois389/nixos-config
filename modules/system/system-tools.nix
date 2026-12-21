{
  flake.modules.nixos.system-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vim
      wget
      git
      nil
    ];
    programs.mtr.enable = true;
  };
}
