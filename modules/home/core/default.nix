{ ... }:
{
  home.stateVersion = "26.05";

  imports = [
    ./lf.nix
    ./direnv.nix
    ./neovim.nix
    ./fish.nix
    ./git.nix
    ./lazygit.nix
    ./vars.nix
    ./btop.nix
    ./packages.nix
    ./ssh.nix
    ./claude-code.nix
    ./bat.nix
  ];
}
