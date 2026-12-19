{ pkgs, ... }:
{
  imports = [
    ./brave.nix
    ./udev.nix
    ./bluetooth.nix
    ./ly.nix
    ./hyprland.nix
    ./steam.nix
  ];

  programs.dconf.enable = true;

  hardware.graphics.enable = true;

  # ntsync kernel driver: Wine/Proton sync primitives (lower latency than esync/fsync).
  # Device node is 0666 by default, so no udev rule needed.
  # TODO: hardware.ntsync.enable once PR #516311 lands.
  boot.kernelModules = [ "ntsync" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  # VM setting when built as a VM
  virtualisation.vmVariant.virtualisation = {
    memorySize = 4096;
    cores = 6;
  };
}
