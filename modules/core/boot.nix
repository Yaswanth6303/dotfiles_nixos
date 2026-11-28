# Bootloader: systemd-boot (UEFI).
{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10; # keep the small /boot partition from filling
  boot.loader.efi.canTouchEfiVariables = true;
}
