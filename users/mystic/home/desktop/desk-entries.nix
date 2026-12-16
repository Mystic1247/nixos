# Manual override for apps that spawn as seperate fallback icon

{ pkgs, ... }:

let
  withWMClass = { pkg, file, wmClass }:
    pkgs.runCommand file { } ''
      sed -e '/^StartupWMClass=/d' \
          -e '/^\[Desktop Entry\]/a StartupWMClass=${wmClass}' \
          ${pkg}/share/applications/${file} > $out
    '';
in
{
  xdg.dataFile."applications/musicpod.desktop".source = withWMClass {
    pkg = pkgs.musicpod; file = "musicpod.desktop"; wmClass = "org.feichtmeier.Musicpod";
  };
  xdg.dataFile."applications/OpenTabletDriver.desktop".source = withWMClass {
    pkg = pkgs.opentabletdriver; file = "OpenTabletDriver.desktop"; wmClass = "OpenTabletDriver.UX.Gtk";
  };
}
