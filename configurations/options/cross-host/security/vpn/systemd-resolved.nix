/**
 * {
 *   name = "nixos-configurations/cross-host/vpn/systemd-resolved.nix";
 *   purpose = "define options for daemon 'systemd-resolved'";
 *   inspiredBy = [ "https://nixos.wiki/wiki/Systemd-resolved" ];
 * };
 */

{ ... }: {
  networking.nameservers = [ "1.1.1.1#one.one.one.one"  "1.0.0.1#one.one.one.one" ];

  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        DNSOverTLS = "true";
        DNSSEC = "true";
        Domains = [ "~." ];
        FallbackDns = [ "1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one" ];
      };
    };
  };
}
