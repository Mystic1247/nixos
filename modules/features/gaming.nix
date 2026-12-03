# modules/features/gaming.nix
#
# System-level gaming support: Steam (with Proton), GameMode and gamescope.
#
# The Windows-compatibility apps (Wine, Bottles, Lutris, Heroic, MangoHud, ...)
# are user applications and live in users/<name>/home/desktop/packages.nix.
#
# What `programs.steam.enable` already handles, so it is not repeated here:
#   - 32-bit graphics (hardware.graphics.enable32Bit) and 32-bit PipeWire/ALSA
#     (audio.nix also sets alsa.support32Bit)
#   - udev rules for Steam Controller / Steam Deck / VR hardware
#   - `steam-run` (FHS environment for foreign binaries)
#   - the `steam` binary itself: do NOT also list `steam` in home.packages
# vm.max_map_count is already raised by NixOS itself (needed by some Proton games).

{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];

    protontricks.enable = true;

    # Firewall ports stay closed: these are laptops that join untrusted networks.
    # Switch on only what is needed:
    # remotePlay.openFirewall = true; # Steam Remote Play / Steam Link
    # localNetworkGameTransfers.openFirewall = true; # LAN game-install transfers
    # dedicatedServer.openFirewall = true; # hosting a dedicated server
  };

  # In Steam, set a game's launch option to:  gamemoderun %command%
  # (users/<name>/system.nix adds the user to the `gamemode` group.)
  programs.gamemode.enable = true;

  # Use it as a launch option, e.g.:
  #   gamescope -W 1920 -H 1080 -f -- %command%
  # `capSysNice` (let gamescope renice itself) is left at its default, off.
  # If you turn it on, re-test gamescope as a Steam launch option afterwards.
  programs.gamescope.enable = true;
}
