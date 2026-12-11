# OpenTabletDriver user files for the UGEE M908.
#
# The daemon, udev rules and the wheel/button modes are system-level:
# modules/features/drawing-tablet.nix.
#
# M908.json is the tablet definition with the "Wheels" entry the stock one lacks.
# It is a read-only symlink into the Nix store: edit the copy in this repo, rebuild,
# then `systemctl --user restart opentabletdriver` (the daemon only reads tablet
# definitions at startup).

{ ... }:

{
  xdg.configFile."OpenTabletDriver/Configurations/M908.json".source = ./opentabletdriver/M908.json;
}
