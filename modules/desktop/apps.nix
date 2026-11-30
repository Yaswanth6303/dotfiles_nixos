# Everyday desktop apps (x86_64: Discord has no ARM build).
{pkgs, ...}: {
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    # Browser and passwords
    brave
    tor-browser # private browsing over the Tor network (official Tor Project build)
    bitwarden-desktop

    # Email
    thunderbird

    # Chat
    discord
    telegram-desktop
    zapzap # WhatsApp (there's no official Linux app)
    dino # XMPP/Jabber

    # Notes, media, sharing
    obsidian
    kdePackages.ghostwriter # Markdown editor with live side-by-side preview
    obs-studio
    vlc
    localsend
    junction # pick which app opens a link or file
    kdePackages.isoimagewriter # write ISO/IMG files to USB sticks (like balenaEtcher)
    kdePackages.kweather # KDE weather forecast app
  ];

  # KDE Connect: phone <-> PC (files, clipboard, notifications). Opens ports 1714-1764 itself.
  programs.kdeconnect.enable = true;

  # LocalSend finds and talks to other devices on port 53317.
  networking.firewall = {
    allowedTCPPorts = [53317];
    allowedUDPPorts = [53317];
  };
}
