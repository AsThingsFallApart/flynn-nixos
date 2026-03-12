/**
 * {
 *   name = "/etc/nixos/configurations/options/cross-host/web-development/node.nix";
 *   purpose = "use Nix for system-wide installation of server-side JavaScript";
 *   inspiredBy = [ "https://nixos.wiki/wiki/Node.js" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    nodejs_25
  ];
}
