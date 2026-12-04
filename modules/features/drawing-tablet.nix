# Graphics tablets via OpenTabletDriver.
# Not to be confused with convertible/tablet-mode laptops (see gnome.nix).

{ ... }:

{
  hardware.opentabletdriver.enable = true;

  hardware.uinput.enable = true;
}
