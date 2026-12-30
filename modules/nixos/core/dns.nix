{
  config,
  lib,
  ...
}:
# NetworkManager can't speak DoH, so a local proxy does it. No plaintext fallback.
lib.mkIf config.networking.networkmanager.enable {
  networking = {
    # Ignores DNS from DHCP, but from VPNs too.
    networkmanager.dns = "none";
    nameservers = [ "127.0.0.1" ];
  };

  services.dnscrypt-proxy = {
    enable = true;
    upstreamDefaults = false;
    settings = {
      listen_addresses = [ "127.0.0.1:53" ];
      server_names = [ "cloudflare" ];
      # DoH stamp: 1.1.1.1, cloudflare-dns.com, /dns-query
      static.cloudflare.stamp = "sdns://AgcAAAAAAAAABzEuMS4xLjEAEmNsb3VkZmxhcmUtZG5zLmNvbQovZG5zLXF1ZXJ5";
      # Only used if the stamp had no IP; avoids the 9.9.9.9 defaults.
      bootstrap_resolvers = [ "1.1.1.1:53" ];
      netprobe_address = "1.1.1.1:443";
      ignore_system_dns = true;
      cache = true;
    };
  };
}
