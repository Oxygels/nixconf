{ pkgs, ... }:
{
  home.packages = [
    # No commandLineArgs needed: NIXOS_OZONE_WL in ../hyprland/env.nix is
    # what the wrapper reads to add the Wayland flags.
    pkgs.discord
  ];
}
