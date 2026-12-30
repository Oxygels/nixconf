{ config, pkgs, ... }:
let
  root = "${config.home.homeDirectory}/RetroArch";
in
{
  programs.retroarch = {
    enable = true;
    # Fresh install: log in to RetroAchievements by hand (Settings > Achievements).
    # Cores come from nixpkgs (pkgs.libretro.*)
    cores = {
      beetle-psx-hw.enable = true; # PS1
      pcsx2.enable = true; # PS2
      melondsds.enable = true; # DS (plain melonds needs an executable stack, glibc refuses to load it)
      citra.enable = true; # 3DS
      dolphin.enable = true; # GameCube / Wii
    };
    settings = {
      video_driver = "vulkan";
      menu_driver = "xmb"; # PS3-style menu
      xmb_menu_color_theme = "12"; # Sunbeam (enum xmb_color_theme in menu/menu_defines.h)
      xmb_theme = "7"; # RetroSystem icons (enum xmb_icon_theme, same file)
      video_fullscreen = "true"; # Not via a Hyprland rule: RetroArch would keep its windowed size
      rgui_browser_directory = "${root}/Game";
      savefile_directory = "${root}/Save";
      system_directory = "${root}/System";
      # Save/<Core>
      sort_savefiles_by_content_enable = "false";
      sort_savefiles_enable = "true";
      # Core options, one file for all cores. Read-only: edit here, not in RetroArch.
      global_core_options = "true";
      core_options_path = "${pkgs.writeText "retroarch-core-options.cfg" ''
        pcsx2_shared_memory_cards = "disabled"
        # GSdx flashes textures in NFS Most Wanted
        pcsx2_renderer = "paraLLEl-GS"

        # "blow" or "noise" fakes mic input for DS games that need it
        melonds_mic_input = "silence"
        melonds_show_mic_state = "disabled"
        melonds_show_current_layout = "disabled"
      ''}"; # PS2: per-game memory cards in Save, not shared ones in System
    };
  };

  home.file = {
    # Create the folders (RetroArch ignores savefile_directory if it doesn't exist)
    "RetroArch/Save/.keep".text = "";
    "RetroArch/System/.keep".text = "";
    "RetroArch/Game/.keep".text = "";

    # Dolphin needs its Sys data (per-game fixes, fonts, shaders), which the core package lacks.
    # Copied so the whole 900 MB source doesn't stay in the closure.
    "RetroArch/System/dolphin-emu/Sys".source = pkgs.runCommand "dolphin-libretro-sys" { } ''
      cp -r ${pkgs.libretro.dolphin.src}/Data/Sys $out
    '';
  };

  # Wii games

  # "Classic Controller Pro" on port 1, same button layout as Citra.
  # A remap for content in Game/Wii, since dolphin_wiimote_default_device has no effect.
  # Device id: (5 << 8) | RETRO_DEVICE_JOYPAD
  xdg.configFile."retroarch/config/remaps/dolphin-emu/Wii.rmp".text = ''
    input_libretro_device_p1 = "1281"
  '';
}
