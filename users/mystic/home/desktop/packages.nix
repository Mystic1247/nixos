# Desktop applications for this user, grouped by purpose.
# CLI tools live in ../shell/tools.nix; system-wide tools in modules/core/packages.nix.

{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # Terminals and system info
    cool-retro-term
    fastfetch
    hyfetch

    # Scripting and dev
    python3

    # Editors and reading
    foliate
    helix
    micro
    obsidian
    zed-editor

    # Music, audio, and media players
    musicpod
    nuclear
    pear-desktop
    rmpc
    spotify
    vlc
    ytmdesktop
    inputs.sonora.packages.${pkgs.stdenv.hostPlatform.system}.default
    # Audio visualizers
    cava
    cavasik
    # Podcasts
    gnome-podcasts
    kdePackages.kasts

    # Audio/video downloaders and file transfer
    freedownloadmanager
    localsend
    deskflow
    deskreen
    monophony
    parabolic

    # Browsers and chat
    helium
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    discord
    vesktop

    # Games
    # Steam, Proton-GE, protontricks, GameMode and gamescope are system-level:
    # (see modules/features/gaming.nix.)
    freesmlauncher
    lutris
    heroic
    mangohud
    goverlay

    # Windows compatibility and apps
    wineWow64Packages.stagingFull
    winetricks
    bottles
    winboat

    # Creative and study
    anki
    godot
    godot_4-export-templates-bin
    krita

    # Desktop appearance and GNOME tweaks
    bibata-cursors
    eyedropper
    gnome-extension-manager
    # gnome-tweaks
    # refine
  ];
}
