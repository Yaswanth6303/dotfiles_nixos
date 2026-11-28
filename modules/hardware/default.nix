# Hardware support that's safe on any PC. NVIDIA is opt-in: see hosts/<pc>/default.nix.
{...}: {
  imports = [
    ./audio.nix
    ./firmware.nix
    ./bluetooth.nix
  ];
}
