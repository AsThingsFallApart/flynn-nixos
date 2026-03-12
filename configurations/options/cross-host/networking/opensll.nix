/*
 * { *  name = "/etc/nixos/configurations/options/cross-host/networking/openssl.nix";
 *  purpose = "enable package 'openssl' for secure server";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    openssl
  ];
}
