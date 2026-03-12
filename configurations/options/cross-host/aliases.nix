/**
 *  {
 *    name = "/nixos-configurations/cross-host/aliases.nix";
 *    purpose = "define aliases for all accounts on all machines for all shells";
 *  };
 */

{ ... }: {
  environment.shellAliases = {
    lbat = "upower -i /org/freedesktop/UPower/devices/battery_BAT0";
  };
}
