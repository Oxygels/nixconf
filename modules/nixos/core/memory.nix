{ lib, ... }:
{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  systemd.oomd = {
    enable = true;
    enableRootSlice = lib.mkDefault false;
    enableSystemSlice = lib.mkDefault false;
    enableUserSlices = lib.mkDefault true;
  };
}
