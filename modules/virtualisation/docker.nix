# Docker (your user is in the docker group, see users/).
{...}: {
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = false; # no automatic cleanup; run `docker system prune -a` by hand
  };
}
