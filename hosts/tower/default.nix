{ pkgs, username, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./packages.nix
  ];

  networking.hostName = "tower";
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # test: latest mainline kernel instead of default LTS
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Prefer the in-kernel `ntfs` driver (ex-ntfsplus) over ntfs3.
  # Needs kernel >= 7.1 (older `ntfs` is the legacy driver), hence tower only.
  services.udisks2.settings."mount_options.conf".defaults = {
    ntfs_drivers = "ntfs";
    "ntfs:ntfs_defaults" = "uid=$UID,gid=$GID";
  };

  # VTube Studio: port 25565, LAN only (enp10s0, IPv4 local subnet)
  networking.firewall.extraInputRules = ''
    iifname "enp10s0" ip saddr 192.168.1.0/24 meta l4proto { tcp, udp } th dport 25565 accept
  '';

  system.stateVersion = "26.05";

  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/744d52f8-af93-45ec-bb7b-76a74c400379";
    fsType = "ext4";
    options = [ "nofail" ];
  };

  users.users.${username} = {
    isNormalUser = true;
    initialPassword = "test";
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
  };
}
