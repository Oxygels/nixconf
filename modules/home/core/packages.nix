{ pkgs, ... }:
{
  # General user CLI tools
  home.packages = with pkgs; [
    fastfetch
    eza
    ripgrep
    fd
    fzf
    openssl
    lsof
    nvtop
    nix-tree
    # Archives (used by the fish function `x`)
    file
    p7zip
    unrar
  ];
}
