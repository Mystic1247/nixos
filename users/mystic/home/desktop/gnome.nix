# Here are my GNOME extentions

{ pkgs, ... }:

{
  home.packages = with pkgs; [
    gnomeExtensions.transparent-top-bar-adjustable-transparency
    gnomeExtensions.advanced-alttab-window-switcher
    gnomeExtensions.compiz-windows-effect
    gnomeExtensions.clipboard-indicator
    gnomeExtensions.applications-menu
    gnomeExtensions.burn-my-windows
    gnomeExtensions.just-perfection
    gnomeExtensions.blur-my-shell
    gnomeExtensions.dash-to-panel
    gnomeExtensions.dash-to-dock
    gnomeExtensions.appindicator
    gnomeExtensions.glocalsend
    # gnomeExtensions.gsconnect
    gnomeExtensions.medialine
    gnomeExtensions.caffeine
    gnomeExtensions.hot-edge
    gnomeExtensions.arcmenu
    gnomeExtensions.copyous
  ];
}
