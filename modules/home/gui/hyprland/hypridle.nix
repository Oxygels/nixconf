{ lib, pkgs, ... }:
let
  hyprlock = lib.getExe pkgs.hyprlock;
  hyprctl = lib.getExe' pkgs.hyprland "hyprctl";
in
{
  # Sleep hooks only (lid close, SUPER + F1): no idle timeouts.
  services.hypridle = {
    enable = true;
    settings.general = {
      # No fade: suspend would freeze it halfway, blinking the desktop on resume.
      lock_cmd = "${lib.getExe' pkgs.procps "pidof"} hyprlock || ${hyprlock} --no-fade-in";
      # hypridle delays the suspend until the session is locked.
      before_sleep_cmd = "${lib.getExe' pkgs.systemd "loginctl"} lock-session";
      # Resume re-adds all keyboards, which resets them to the first layout (us).
      # Back to fr, as event.nix does at startup. Wait for the devices first.
      after_sleep_cmd = "sleep 1; ${hyprctl} switchxkblayout all 1";
    };
  };
}
