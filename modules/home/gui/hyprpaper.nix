{ ... }:
{
  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = ""; # all monitors
          path = "${../../../wallpaper/unberry_ow.jpg}";
          fit_mode = "cover";
        }
      ];
    };
  };
}
