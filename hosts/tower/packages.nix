{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    parsec-bin
    osu-lazer-bin
    mumble
  ];
}
