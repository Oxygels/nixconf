{ pkgs, ... }:
{
  imports = [
    ./easyeffects.nix
    ./hyprland.nix
    ./quickshell
    ./discord.nix
    ./jellyfin-desktop.nix
    ./hyprsunset.nix
    ./hyprpaper.nix
    ./kitty.nix
    ./mpv.nix
    ./brave.nix
    ./pipewire.nix
  ];

  home.packages = with pkgs; [
    libnotify # notify-send
    setxkbmap
    keepassxc
    chatterino7
    qbittorrent
    libva-utils
  ];
}
