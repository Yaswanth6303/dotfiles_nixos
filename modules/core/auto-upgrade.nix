# Weekly automatic upgrade from GitHub. New package versions arrive through the weekly
# "Update flake.lock" pull request (.github/workflows/update-flake-lock.yml): merge it, and every
# PC installs it on its next upgrade. Each PC builds its own host (#hostname).
{config, ...}: {
  system.autoUpgrade = {
    enable = true;
    flake = "github:Yaswanth6303/dotfiles_nixos#${config.networking.hostName}";
    operation = "boot"; # takes effect on the next reboot, never swaps things mid-session
    dates = "weekly";
    randomizedDelaySec = "45min";
    persistent = true; # run at next boot if the PC was off at the scheduled time
    allowReboot = false;
  };
}
