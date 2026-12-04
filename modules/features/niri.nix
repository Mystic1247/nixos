# Niri; its per-user config belongs in
# users/<name>/home/desktop/niri.nix.

{ pkgs, ... }:

{
  programs.niri.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    configPackages = [ pkgs.niri ];
  };

  security.polkit.enable = true;
}
