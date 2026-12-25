# Links ~/.config/quickshell to users/mystic/quickshell in this repo.
#
# The link points at the working copy, not at a copy in the Nix store, so
# Quickshell reloads as soon as you save a file. No rebuild needed.

{
  config,
  lib,
  osConfig,
  ...
}:

let
  source = "${osConfig.programs.nh.flake}/users/mystic/quickshell";
in
{
  xdg.configFile."quickshell".source = config.lib.file.mkOutOfStoreSymlink source;

  # Quickshell only sets up qmlls (completion, go to definition) if this file
  # exists. It then replaces it with a machine-specific link, so it is gitignored.
  home.activation.quickshellQmlls = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -d "${source}/learn" ] && [ ! -e "${source}/learn/.qmlls.ini" ] && [ ! -L "${source}/learn/.qmlls.ini" ]; then
      run touch "${source}/learn/.qmlls.ini"
    fi
  '';
}
