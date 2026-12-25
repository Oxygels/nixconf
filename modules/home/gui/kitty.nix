{ pkgs, ... }:
{
  programs.kitty = {
    enable = true;
    keybindings = {
      "ctrl+alt+t" = "new_tab";
      "ctrl+alt+left" = "previous_tab";
      "ctrl+alt+right" = "next_tab";
    };
    themeFile = "Catppuccin-Mocha";
    font = {
      name = "CaskaydiaCove Nerd Font";
      size = 14;
      package = pkgs.nerd-fonts.caskaydia-cove;
    };
    settings = {
      copy_on_select = "clipboard";
      background_opacity = 0.4;
      confirm_os_window_close = 0;
      remember_window_size = false;
    };
  };
}
