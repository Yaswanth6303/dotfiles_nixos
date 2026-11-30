# Host: nixos. Machine-specific settings only; everything shared lives in modules/.
# CPU architecture, disks and drivers come from hardware-configuration.nix (regenerated on each PC).
{...}: {
  imports = [
    ./hardware-configuration.nix
    ./display.nix # this laptop's screen: RGB subpixel text (delete on a non-RGB screen)

    # Each folder's default.nix lists its files.
    ../../modules/core
    ../../modules/desktop
    ../../modules/hardware
    # ../../modules/hardware/nvidia.nix # uncomment on a PC with an NVIDIA graphics card
    ../../modules/services
    ../../modules/shell
    ../../modules/development
    ../../modules/virtualisation

    ../../modules/home # Home Manager: Plasma settings and other files in ~

    ../../users
  ];

  networking.hostName = "nixos";

  # First NixOS release installed on this machine. Never change it after install.
  # See https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.05";
}
