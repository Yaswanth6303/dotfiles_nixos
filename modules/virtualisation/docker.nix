# Docker (your user is in the docker group, see users/) and lazydocker, its terminal UI.
{pkgs, ...}: {
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = false; # no automatic cleanup; run `docker system prune -a` by hand
  };

  environment.systemPackages = [pkgs.lazydocker]; # `lazydocker`: containers, logs, images in one screen
}
