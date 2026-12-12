# Graphics tablets via OpenTabletDriver.
# Not to be confused with convertible/tablet-mode laptops (see gnome.nix).
#
# The tablet definition for the UGEE M908 (with wheel support) is a user file:
# users/mystic/home/desktop/opentabletdriver.nix.

{ ... }:

{
  hardware.opentabletdriver.enable = true;

  hardware.uinput.enable = true;

  # Wheel modes (zoom / brush size / rotate),
  # very hacky method using keyd, but it works
  # well enough.
  #
  #  wheel clockwise          -> F13
  #  wheel counter-clockwise  -> F14
  #  a tablet button          -> F15  (toggle brush-size mode)
  #  another tablet button    -> F16  (toggle rotate mode)
  #
  services.keyd.enable = true;

  services.keyd.keyboards.default.settings = {
    main = {
      f13 = "equal"; # zoom in
      f14 = "minus"; # zoom out
      f15 = "toggle(brush)"; # to set for aux through OTD
      f16 = "toggle(rotate)"; # to set for aux though OTD
    };

    brush = {
      f13 = "rightbrace"; # bigger brush
      f14 = "leftbrace"; # smaller brush
    };

    rotate = {
      f13 = "6"; # rotate canvas right
      f14 = "4"; # rotate canvas left
    };
  };
}
