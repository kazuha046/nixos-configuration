{
  # Google DNS через шифрованный DoH/DoT: обходит подмену UDP:53 (NXDOMAIN для youtube.com)
  services.dnsproxy = {
    enable = true;
    settings = {
      bootstrap = [
        "8.8.8.8:53"
        "8.8.4.4:53"
      ];
      listen-addrs = [
        "127.0.0.1"
        "::1"
      ];
      listen-ports = [ 53 ];
      upstream = [
        "https://dns.google/dns-query"
        "tls://8.8.8.8"
        "tls://8.8.4.4"
      ];
      upstream-mode = "load_balance";
      cache = true;
      cache-optimistic = true;
    };
  };

  networking = {
    resolvconf.useLocalResolver = true;

    networkmanager = {
      enable = true;

      unmanaged = [
        "interface-name:docker0"
        "interface-name:veth*"
        "interface-name:br-*"
      ];
    };

    hostName = "desktop";

    firewall = {
      trustedInterfaces = [
        "Meta"
        "tun0"
        "mihomo"
      ];

      allowedTCPPorts = [
        53317
        7897
        13245
      ];

      allowedUDPPorts = [
        53317
        7897
        13245
      ];

      allowedTCPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];

      allowedUDPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];
    };
  };
}
