/**
 * {
 *   name = "nixos-configuration/cross-host/prettierd.nix;
 *   purpose = "enable package 'pretterid', a JavaScript formatter";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    prettierd
  ];
}
