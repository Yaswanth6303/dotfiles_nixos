# NVIDIA proprietary driver. Not imported by default: uncomment it in hosts/<pc>/default.nix
# only on a PC with an NVIDIA graphics card (x86_64).
{config, ...}: {
  services.xserver.videoDrivers = ["nvidia"];
  hardware.graphics.enable = true;

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    modesetting.enable = true; # required for Wayland (Plasma 6 default)
    # Open kernel modules: RTX 20xx / GTX 16xx (Turing) and newer. Set to false for older cards.
    open = true;
    nvidiaSettings = true; # `nvidia-settings` GUI
    powerManagement.enable = false; # set true if the screen breaks after suspend
  };

  # Laptops with Intel/AMD + NVIDIA graphics also need PRIME (hardware.nvidia.prime);
  # see https://wiki.nixos.org/wiki/NVIDIA#Hybrid_graphics_with_PRIME
}
