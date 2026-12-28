{ ... }:
{
  programs.lazygit = {
    enable = true;
    # Updates come from nixpkgs
    settings.update.method = "never";
  };
}
