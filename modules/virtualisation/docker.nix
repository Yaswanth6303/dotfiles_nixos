{...}: {
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = false; # weekly cleanup of unused images/containers
  };
}
