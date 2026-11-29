# Dropbox (official client, unfree): syncs ~/Dropbox. Starts with your desktop session as a user
# service (the NixOS wiki's way) and shows its icon in the Plasma tray. First run: a browser window
# opens to link your account. `dropbox status` / `dropbox exclude` come from dropbox-cli.
{
  lib,
  pkgs,
  ...
}: {
  environment.systemPackages = [pkgs.dropbox-cli];

  systemd.user.services.dropbox = {
    description = "Dropbox";
    wantedBy = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    serviceConfig = {
      ExecStart = "${lib.getBin pkgs.dropbox}/bin/dropbox";
      ExecReload = "${lib.getBin pkgs.coreutils}/bin/kill -HUP $MAINPID";
      KillMode = "control-group"; # stop the daemon's helper processes too
      Restart = "on-failure";
      PrivateTmp = true;
      ProtectSystem = "full";
      Nice = 10; # syncing yields to whatever you're doing
    };
  };

  # LAN sync: copy files directly from other computers on your network instead of the internet
  networking.firewall = {
    allowedTCPPorts = [17500];
    allowedUDPPorts = [17500];
  };
}
