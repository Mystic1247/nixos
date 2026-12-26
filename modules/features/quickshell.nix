# Quickshell.
# This only installs the tools. Your QML lives in users/<name>/quickshell/
#
# Quickshell panels need the layer-shell protocol: use Umbriel or niri.
# GNOME does not support it.

{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    quickshell # qs
    qt6.qtdeclarative
  ];

  environment.sessionVariables = {
    QML_IMPORT_PATH = "${pkgs.quickshell}/lib/qt-6/qml";
    QML2_IMPORT_PATH = "${pkgs.quickshell}/lib/qt-6/qml";
  };
}
