# modules/features/audio.nix
# PipeWire audio stack (replaces PulseAudio/ALSA servers; use pw-jack for JACK).
# Bluetooth audio tuning lives in bluetooth.nix.

{ ... }:

{
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };
}
