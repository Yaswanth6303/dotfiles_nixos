# Everyday desktop apps (x86_64: Discord has no ARM build).
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # Browser and passwords
    brave
    bitwarden-desktop
    keyguard # alternative Bitwarden client

    # Email
    thunderbird

    # Chat
    discord
    telegram-desktop
    zapzap # WhatsApp (there's no official Linux app)
    dino # XMPP/Jabber
    jami # peer-to-peer video calls and conferences

    # Notes, media, sharing
    obsidian
    obs-studio
    vlc
    localsend
    junction # pick which app opens a link or file
  ];

  # KDE Connect: phone <-> PC (files, clipboard, notifications). Opens ports 1714-1764 itself.
  programs.kdeconnect.enable = true;

  # LocalSend finds and talks to other devices on port 53317.
  networking.firewall = {
    allowedTCPPorts = [53317];
    allowedUDPPorts = [53317];
  };
}
