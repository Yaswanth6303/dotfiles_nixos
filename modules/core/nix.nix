# Nix itself: flakes, store optimisation, weekly cleanup, unfree packages.
{ ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true; # hard-link identical files in /nix/store
  };

  # Delete old generations weekly so the disk doesn't fill up; keeps 14 days of rollbacks.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    persistent = true; # run on next boot if the machine was off at the scheduled time
    options = "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;
}
