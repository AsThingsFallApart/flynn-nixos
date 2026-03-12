/**
 * {
 *   name = "nixos-configurations/cross-host/security/pdftk.nix";
 *   purpose = "import module for adding passwords to pdfs";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = [
    pkgs.pdftk
  ];
}
