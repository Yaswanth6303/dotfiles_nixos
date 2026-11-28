# KDE Plasma 6 desktop with the SDDM login screen.
{ ... }:

{
  # X11 kept for apps that still need it; Plasma 6 defaults to Wayland.
  services.xserver.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
}
