# Hardware support that's safe on any PC (audio, firmware, Bluetooth, brightness incl. external monitors). NVIDIA is opt-in: see hosts/<pc>/default.nix.
{...}: {
  imports = [
    ./audio.nix
    ./firmware.nix
    ./bluetooth.nix
    ./brightness.nix
  ];
}
