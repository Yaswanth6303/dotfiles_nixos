# Host: nixos — machine-specific settings only.
# CPU architecture, disks and drivers come from hardware-configuration.nix (regenerated on each PC).
{ ... }:

{
  imports = [
    ./hardware-configuration.nix

    ../../modules/core/boot.nix
    ../../modules/core/nix.nix
    ../../modules/core/locale.nix
    ../../modules/core/networking.nix
    ../../modules/core/packages.nix
    ../../modules/core/memory.nix
    ../../modules/core/secrets.nix
    ../../modules/core/nix-index.nix
    ../../modules/core/auto-upgrade.nix

    ../../modules/desktop/plasma.nix
    ../../modules/desktop/fonts.nix
    ../../modules/desktop/wezterm.nix
    ../../modules/desktop/ghostty.nix
    ../../modules/desktop/apps.nix
    ../../modules/desktop/craft-apps.nix

    ../../modules/hardware/audio.nix
    ../../modules/hardware/firmware.nix
    ../../modules/hardware/bluetooth.nix
    # ../../modules/hardware/nvidia.nix # uncomment on a PC with an NVIDIA graphics card

    ../../modules/services/openssh.nix
    ../../modules/services/printing.nix
    ../../modules/services/tailscale.nix

    ../../modules/shell/aliases.nix
    ../../modules/shell/zsh.nix
    ../../modules/shell/bat.nix
    ../../modules/shell/neovim.nix
    ../../modules/shell/tmux.nix
    ../../modules/shell/starship.nix
    ../../modules/shell/tools.nix
    ../../modules/shell/yazi.nix

    ../../modules/development/languages.nix
    ../../modules/development/apps.nix
    ../../modules/development/java.nix
    ../../modules/development/node.nix

    ../../modules/virtualisation/docker.nix

    ../../users
  ];

  networking.hostName = "nixos";

  # First NixOS release installed on this machine. Never change it after install.
  # See https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.05";
}
