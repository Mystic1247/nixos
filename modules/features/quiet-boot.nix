# Graphical, silent boot: Plymouth splash and no kernel/udev chatter.
# Not used for Servers.

{ ... }:

{
  boot.plymouth = {
    enable = true;
    theme = "bgrt";
  };

  boot.consoleLogLevel = 0;
  boot.kernelParams = [
    "quiet"
    "boot.shell_on_fail"
    "rd.systemd.show_status=false"
    "rd.udev.log_level=3"
    "udev.log_priority=3"
  ];
}
