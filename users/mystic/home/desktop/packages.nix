# Desktop applications for this user, grouped by purpose.
# CLI tools live in ../shell/tools.nix; system-wide tools in modules/core/packages.nix.

{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # Terminal tools
    cool-retro-term
    fastfetch
    hyfetch
    python3

    # Editors
    foliate
    helix
    micro
    obsidian
    zed-editor

    # Music and audio
    cava
    cavasik
    nuclear
    parabolic
    localsend
    pear-desktop
    ytmdesktop
    monophony
    spotify
    rmpc
    vlc
    inputs.sonora.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Browsers and chat
    helium
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    vesktop
    discord

    # Games
    # Steam, Proton-GE, protontricks, GameMode and gamescope are system-level:
    # (see modules/features/gaming.nix.)
    freesmlauncher
    lutris # Epic/GOG/itch/emulators and custom Wine prefixes
    heroic # Epic, GOG and Amazon games
    mangohud # FPS/frametime overlay: `mangohud %command%` in Steam
    goverlay # GUI to configure MangoHud

    # Windows compatibility
    wineWow64Packages.stagingFull
    winetricks
    bottles

    # Creative
    godot
    krita
    anki
    godot_4-export-templates-bin

    # GNOME tweaking and Windows apps
    eyedropper
    gnome-extension-manager
    # gnome-tweaks
    # refine
    winboat

    freedownloadmanager
    bibata-cursors
  ];
}
