# /modules/features/printing.nix

{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = [ pkgs.pantum-driver ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
