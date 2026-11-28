# Bluetooth, on at boot.
{...}: {
  # Plasma's Bluetooth applet appears automatically once this is on. Harmless without an adapter (VM).
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
