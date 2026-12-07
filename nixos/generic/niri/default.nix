{ ... }:
{
  services.upower.enable = true;
  imports = [
    ./niri.nix
    ./greetd.nix
  ];
}
