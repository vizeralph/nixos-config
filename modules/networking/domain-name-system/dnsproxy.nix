{ config, lib, ... }:
let
  cfg = config.modules.networking.domainNameSystem;
in
{
  config.services.dnsproxy = lib.mkIf (cfg.type == "dnsproxy") {
    enable = true;
    settings = {
      listen-addrs = [
        "127.0.0.1"
        "::1"
      ];
      upstream = [ "quic://dns.adguard-dns.com" ];
      bootstrap = [
        "94.140.14.14:53"
        "94.140.15.15:53"
        "[2a10:50c0::ad1:ff]:53"
        "[2a10:50c0::ad2:ff]:53"
      ];
      cache-size = 4 * 1024 * 1024;
      cache = true;
    };
  };
}
