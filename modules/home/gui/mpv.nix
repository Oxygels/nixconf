{ ... }:
{
  programs.mpv = {
    enable = true;
    bindings = {
      WHEEL_DOWN = "add volume -2";
      DOWN = "add volume -2";
      WHEEL_UP = "add volume 2";
      UP = "add volume 2";
      "Shift+LEFT" = "playlist-prev";
      "Shift+RIGHT" = "playlist-next";
    };
    config = {
      profile = "high-quality";
      # ao=pulse # For Discord screenshare
      # gpu-context=wayland # For iGPU usage
      save-position-on-quit = true;
    };
  };
}
