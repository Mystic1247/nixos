# Per-user niri configuration (the compositor itself is installed by
# modules/features/niri.nix). The settings are in niri.kdl.

{ ... }:

{
  xdg.configFile."niri/config.kdl".source = ./niri.kdl;
}
