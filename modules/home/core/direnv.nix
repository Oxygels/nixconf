{ ... }: {
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableFishIntegration = true;
    config.global.log_filter = "loading|unloading";
  };
}
