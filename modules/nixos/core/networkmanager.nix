{ lib, ... }:
{
  # DNS is handled in dns.nix.
  networking.networkmanager.enable = lib.mkDefault true;
}
