{ ... }:

{
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true; # weekly cleanup of unused images/containers
  };
}
