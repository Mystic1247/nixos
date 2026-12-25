# Fastfetch settings, linked to ~/.config/fastfetch/config.jsonc.
# The program itself is installed in packages.nix.

{ ... }:

{
  xdg.configFile."fastfetch/config.jsonc".source = ./fastfetch/config.jsonc;
}
