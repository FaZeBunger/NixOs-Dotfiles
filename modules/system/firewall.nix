{ config, hostname, ... }:
{
  # This is a public key for SSL certification with caddy for local services
  security.pki.certificateFiles = [ ../../public-certs/caddy-root.crt ];

  networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 22 40 443 3389 11434 7000 42069 8081 ];
      allowedUDPPortRanges = [
        { from = 4000; to = 4007; }
        { from = 8000; to = 8010; }
      ];
    };
    networkmanager = {
      enable = true;
      insertNameservers = [ "192.168.1.230" ]; # This is so that we can use the local DNS provider to resolve self-hosted services
    };

    hostName = hostname;
  };
}
