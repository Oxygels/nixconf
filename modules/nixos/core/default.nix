{ pkgs, ... }:
{
  imports = [
    ./networkmanager.nix
    ./dns.nix
    ./security.nix
    ./nix.nix
    ./memory.nix
    ./firewall.nix
  ];

  system.stateVersion = "26.05";

  boot.tmp.useTmpfs = true;

  # Load the USB keyboard driver up front for the LUKS prompt: via udev it can
  # wait on other probes (~3s on tower, empty SATA ports). No-op on wsl (no initrd).
  boot.initrd.kernelModules = [
    "usbhid"
    "hid_generic"
  ];

  time.timeZone = "Europe/Berlin";

  console.keyMap = "fr";

  programs.fish.enable = true;
  services.udisks2.enable = true; # udisksctl + daemon
  environment.systemPackages = with pkgs; [
    killall
    file
  ];
}
