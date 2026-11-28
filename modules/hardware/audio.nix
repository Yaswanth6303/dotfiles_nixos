# Sound: PipeWire (with PulseAudio and ALSA compatibility).
{ ... }:

{
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # The X11 bell module (beep sound for old X11 apps) crashes PipeWire at logout, when
    # XWayland goes away, and KDE's crash reporter then crashes too trying to show it.
    # Plasma plays its own notification sounds, so nothing is lost.
    extraConfig.pipewire."99-no-x11-bell"."context.properties"."module.x11.bell" = false;
  };
}
