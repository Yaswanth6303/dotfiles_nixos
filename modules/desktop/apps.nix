# Everyday desktop apps (x86_64: Discord has no ARM build).
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # Browser and passwords
    brave
    bitwarden-desktop
    keyguard # alternative Bitwarden client

    # Chat
    discord
    telegram-desktop
    zapzap # WhatsApp (there's no official Linux app)

    # Notes, media, sharing
    obsidian
    obs-studio
    localsend
    junction # pick which app opens a link or file
  ];

  # LocalSend finds and talks to other devices on port 53317.
  networking.firewall = {
    allowedTCPPorts = [53317];
    allowedUDPPorts = [53317];
  };
}
