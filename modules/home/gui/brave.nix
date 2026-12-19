{ pkgs, ... }:
{
  programs.chromium = {
    enable = true;
    package = pkgs.brave-origin;
    commandLineArgs = [
      "--ozone-platform=wayland"
      "--enable-features=UseOzonePlatform,TouchpadOverscrollHistoryNavigation"
      "--disable-features=HardwareMediaKeyHandling" # To stop bluetooth headphones to try to interact with videos
    ];
  };
}
