/**
 * {
 *  name = "/etc/nixos/configurations/options/cross-host/rustup.nix";
 *  purpose = "enable rustup, a Rust Programming Language installer";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    rustup
  ];
}
