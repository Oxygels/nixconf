{ lib, pkgs, ... }:
{
  # shared-mime-info renamed {video,audio}/x-matroska to {video,audio}/matroska,
  # but mpv.desktop only lists the old names. It also lacks mk3d, opus and m4b.
  # hiPrio shadows the original desktop file without rebuilding mpv and will fail when fixed.
  home.packages = [
    (lib.hiPrio (
      pkgs.runCommand "mpv-desktop-mime" { } ''
        mkdir -p $out/share/applications
        substitute ${pkgs.mpv}/share/applications/mpv.desktop \
          $out/share/applications/mpv.desktop \
          --replace-fail "video/x-matroska;" \
            "video/x-matroska;video/matroska;video/matroska-3d;audio/matroska;audio/x-opus+ogg;audio/x-m4b;"
      ''
    ))
  ];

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
