/**
 * {
 *   name = "system-wide/file-manipulation.nix";
 *   purpose = "define Nix packages to preform file manipulation";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    unzip
  ];
}
