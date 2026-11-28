# Base system: boot, Nix itself, language/time, network, CLI basics, secrets, upgrades.
{...}: {
  imports = [
    ./boot.nix
    ./nix.nix
    ./locale.nix
    ./networking.nix
    ./packages.nix
    ./memory.nix
    ./secrets.nix
    ./nix-index.nix
    ./auto-upgrade.nix
  ];
}
