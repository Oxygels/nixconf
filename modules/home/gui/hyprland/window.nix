{ ... }:
{
  # ----------------------------------------------------------------------
  # Window rules
  # ----------------------------------------------------------------------
  wayland.windowManager.hyprland.settings = {
    layer_rule = [
      {
        name = "launcher-blur";
        match = {
          namespace = "launcher";
        };
        blur = true;
        ignore_alpha = 0.3;
      }
      {
        name = "clipboard-blur";
        match = {
          namespace = "clipboard";
        };
        blur = true;
        ignore_alpha = 0.3;
      }
      {
        name = "notifications-blur";
        match = {
          namespace = "notifications";
        };
        blur = true;
        ignore_alpha = 0.3;
      }
    ];

    window_rule = [
      {
        name = "rhytia";
        match = {
          class = "Rhytia";
        };
        content = "game";
        no_blur = true;
        no_anim = true;
        no_dim = true;
        opaque = true;
        immediate = true;
      }
      {
        name = "tear_fullscreen";
        match = {
          fullscreen = true;
        };
        no_blur = true;
        no_anim = true;
        no_dim = true;
        opaque = true;
        immediate = true;
      }
      {
        name = "steam";
        match = {
          class = "steam";
        };
        content = "game";
        workspace = "4";
        no_blur = true;
        no_dim = true;
        opaque = true;
        immediate = true;
        render_unfocused = true;
      }
      {
        name = "RetroArch";
        match = {
          class = "com.libretro.RetroArch";
        };
        no_blur = true;
        no_dim = true;
        opaque = true;
        immediate = false; # Otherwise can freeze in fullscreen
        render_unfocused = true; # Else it blocks on hidden workspaces and Hyprland says "not responding"
      }
      {
        name = "steam-games";
        match = {
          initial_class = "steam_app_.*";
        };
        content = "game";
        workspace = "1";
        no_blur = true;
        no_anim = true;
        no_dim = true;
        opaque = true;
        immediate = true;
        render_unfocused = true;
      }
      {
        name = "osu";
        match = {
          class = "osu!";
        };
        content = "game";
        workspace = "1";
        no_blur = true;
        no_anim = true;
        no_dim = true;
        opaque = true;
        immediate = true;
      }
      {
        name = "parsec";
        match = {
          class = "parsecd";
        };
        content = "game";
        no_blur = true;
        no_dim = true;
        opaque = true;
      }
      {
        name = "discord";
        match = {
          class = "discord";
        };
        workspace = "2";
      }
      {
        name = "chatterino";
        match = {
          class = "com.chatterino.chatterino";
        };
        workspace = "3";
      }
      {
        name = "bongocat";
        match = {
          title = "BongoCat";
        };
        float = true;
        workspace = "2";
      }
    ];
  };
}
