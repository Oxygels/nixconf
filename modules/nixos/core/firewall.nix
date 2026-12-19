{ ... }:
{
  # Drop new inbound; allow replies to outbound (nftables backend)
  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    backend = "nftables";
    allowPing = false;
  };
}
