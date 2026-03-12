/**
 * {
 *   name = "/etc/nixos/configurations/options/cross-host/discord-bridge.nix";
 *   purpose = "enable rich streaming presence on Vesktop";
 * };
 */

{ pkgs, ... }: {
  systemd.user.services.discord-bridge = {
    description = "Bridge for Discord IPC/RPC";
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.bash}/bin/bash -c 'ln -sf $XDG_RUNTIME_DIR/discord-ipc-0 $XDG_RUNTIME_DIR/app/com.discordapp.Discord/discord-ipc-0";
      Restart = "always";
    };
  };
}
