let
  fsp = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPq8uDeoYFBCiZUbfKS+y3ud9gDm7ZU+SU5VOy66W4PO francois-sp@gmx.fr";
  fsp-hp = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO0QHR6wl6aZyT4Wo1Rt0MWKRylDQ+eO+ulsnGnPWdD4 root@nixos";
in
{
  "traefik-local-key.age".publicKeys = [ fsp fsp-hp ];
}
