{ config, lib, ... }:
# ----------------------------------------------------------------------
# Keybindings
# ----------------------------------------------------------------------
let
  terminal = config.vars.hyprland.terminal;
  uwsm = config.vars.hyprland.uwsm;
  fileManager = config.vars.hyprland.fileManager;
  launcher = config.vars.hyprland.launcher;
  lua = lib.mkLuaInline;
in
{
  wayland.windowManager.hyprland.settings = {
    # code:N = physical key, so these work in both layouts.
    # 10-15: number row 1-6 (& é " ' ( -), 61: ! on fr, / on us.
    bind = [
      {
        _args = [
          "SUPER + code:61"
          (lua ''hl.dsp.exec_cmd("${uwsm}hyprshutdown")'')
        ];
      }
      {
        _args = [
          "SUPER + Return"
          (lua ''hl.dsp.exec_cmd("${uwsm}${terminal}")'')
        ];
      }
      {
        _args = [
          "SUPER + E"
          (lua ''hl.dsp.exec_cmd("${uwsm}${terminal} ${fileManager}")'')
        ];
      }
      {
        _args = [
          "SUPER + A"
          (lua ''hl.dsp.exec_cmd("${launcher}")'')
        ];
      }
      {
        _args = [
          "SUPER + F"
          (lua ''hl.dsp.window.fullscreen({ action = "toggle" })'')
        ];
      }
      {
        _args = [
          "SUPER + R"
          (lua "hl.dsp.window.close()")
        ];
      }
      {
        _args = [
          "SUPER + K"
          (lua "hl.dsp.window.kill()")
        ];
      }

      {
        _args = [
          "SUPER + F1"
          (lua ''hl.dsp.exec_cmd("hyprlock & systemctl suspend")'')
        ];
      }
      {
        _args = [
          "SUPER + L"
          (lua ''hl.dsp.exec_cmd("${uwsm}hyprlock")'')
        ];
      }
      {
        _args = [
          "SUPER + G"
          (lua ''hl.dsp.exec_cmd("${uwsm}pavucontrol")'')
        ];
      }
      {
        _args = [
          "SUPER + Z"
          (lua ''hl.dsp.exec_cmd("${uwsm}blueman-manager")'')
        ];
      }

      {
        _args = [
          "SUPER + V"
          (lua ''hl.dsp.exec_cmd("quickshell ipc call clipboard toggle")'')
        ];
      }

      {
        _args = [
          "SUPER + left"
          (lua ''hl.dsp.focus({ direction = "left" })'')
        ];
      }
      {
        _args = [
          "SUPER + right"
          (lua ''hl.dsp.focus({ direction = "right" })'')
        ];
      }
      {
        _args = [
          "SUPER + up"
          (lua ''hl.dsp.focus({ direction = "up" })'')
        ];
      }
      {
        _args = [
          "SUPER + down"
          (lua ''hl.dsp.focus({ direction = "down" })'')
        ];
      }

      {
        _args = [
          "SUPER + code:10"
          (lua "hl.dsp.focus({ workspace = 1 })")
        ];
      }
      {
        _args = [
          "SUPER + code:11"
          (lua "hl.dsp.focus({ workspace = 2 })")
        ];
      }
      {
        _args = [
          "SUPER + code:12"
          (lua "hl.dsp.focus({ workspace = 3 })")
        ];
      }
      {
        _args = [
          "SUPER + code:13"
          (lua "hl.dsp.focus({ workspace = 4 })")
        ];
      }
      {
        _args = [
          "SUPER + code:14"
          (lua "hl.dsp.focus({ workspace = 5 })")
        ];
      }
      {
        _args = [
          "SUPER + code:15"
          (lua "hl.dsp.focus({ workspace = 6 })")
        ];
      }

      {
        _args = [
          "Print"
          (lua ''hl.dsp.exec_cmd("hyprshot -d --freeze --clipboard-only -m region")'')
        ];
      }

      {
        _args = [
          "SUPER + SHIFT + code:10"
          (lua "hl.dsp.window.move({ workspace = 1 })")
        ];
      }
      {
        _args = [
          "SUPER + SHIFT + code:11"
          (lua "hl.dsp.window.move({ workspace = 2 })")
        ];
      }
      {
        _args = [
          "SUPER + SHIFT + code:12"
          (lua "hl.dsp.window.move({ workspace = 3 })")
        ];
      }
      {
        _args = [
          "SUPER + SHIFT + code:13"
          (lua "hl.dsp.window.move({ workspace = 4 })")
        ];
      }
      {
        _args = [
          "SUPER + SHIFT + code:14"
          (lua "hl.dsp.window.move({ workspace = 5 })")
        ];
      }
      {
        _args = [
          "SUPER + SHIFT + code:15"
          (lua "hl.dsp.window.move({ workspace = 6 })")
        ];
      }

      {
        _args = [
          "SUPER + mouse:272"
          (lua "hl.dsp.window.drag()")
          { mouse = true; }
        ];
      }
      {
        _args = [
          "SUPER + mouse:273"
          (lua "hl.dsp.window.resize()")
          { mouse = true; }
        ];
      }

      {
        _args = [
          "XF86AudioRaiseVolume"
          (lua ''hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86AudioLowerVolume"
          (lua ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86AudioMute"
          (lua ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86AudioMicMute"
          (lua ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86MonBrightnessUp"
          (lua ''hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86MonBrightnessDown"
          (lua ''hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86KbdBrightnessUp"
          (lua ''hl.dsp.exec_cmd("brightnessctl -d *kbd_backlight* set 10%+")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86KbdBrightnessDown"
          (lua ''hl.dsp.exec_cmd("brightnessctl -d *kbd_backlight* set 10%-")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }

      {
        _args = [
          "XF86AudioNext"
          (lua ''hl.dsp.exec_cmd("playerctl next")'')
          { locked = true; }
        ];
      }
      {
        _args = [
          "XF86AudioPause"
          (lua ''hl.dsp.exec_cmd("playerctl play-pause")'')
          { locked = true; }
        ];
      }
      {
        _args = [
          "XF86AudioPlay"
          (lua ''hl.dsp.exec_cmd("playerctl play-pause")'')
          { locked = true; }
        ];
      }
      {
        _args = [
          "XF86AudioPrev"
          (lua ''hl.dsp.exec_cmd("playerctl previous")'')
          { locked = true; }
        ];
      }
    ];
  };
}
