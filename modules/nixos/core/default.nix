{ pkgs, ... }:
{
  imports = [
    ./networkmanager.nix
    ./security.nix
    ./nix.nix
    ./memory.nix
    ./firewall.nix
  ];

  system.stateVersion = "26.05";

  boot.tmp.useTmpfs = true;

  time.timeZone = "Europe/Berlin";

  console.keyMap = "fr";

  programs.fish.enable = true;
  services.udisks2.enable = true; # udisksctl + daemon
  environment.systemPackages = with pkgs; [
    killall
    file
  ];
}
