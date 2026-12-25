{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fuzzel swaylock swayidle brightnessctl playerctl
    xwayland-satellite
  ];
}
