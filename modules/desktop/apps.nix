# Everyday desktop apps (x86_64: Discord has no ARM build).
{pkgs, ...}: {
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    # Browser and passwords
    brave
    tor-browser # private browsing over the Tor network (official Tor Project build)
    bitwarden-desktop
    kdePackages.kgpg # GnuPG keys: create, import, encrypt/decrypt files (Dolphin right-click too)

    # Email
    thunderbird

    # Chat
    discord
    telegram-desktop
    zapzap # WhatsApp (there's no official Linux app)
    dino # XMPP/Jabber

    # Notes, media, sharing
    obsidian
    joplin-desktop # notes and to-dos with sync (Dropbox, Joplin Cloud, …)
    kdePackages.ghostwriter # Markdown editor with live side-by-side preview
    obs-studio
    vlc
    localsend
    junction # pick which app opens a link or file
    kdePackages.isoimagewriter # write ISO/IMG files to USB sticks (like balenaEtcher)
    kdePackages.kweather # KDE weather forecast app
    kdePackages.kclock # clock: alarms, timers, stopwatch, world clocks

    # Files and images
    krename # batch-rename files (also from Dolphin: right-click, Actions)
    converseen # batch-convert and resize images
    kdePackages.filelight # see what's using disk space (rings chart)
    kdePackages.kompare # compare two files/folders side by side (diffs)
    kdePackages.kget # download manager (Dolphin/browser links, pause/resume)
  ];

  # KDE Partition Manager, plus the helper that lets it change disks after asking for your password
  programs.partition-manager.enable = true;

  # KDE Connect: phone <-> PC (files, clipboard, notifications). Opens ports 1714-1764 itself.
  programs.kdeconnect.enable = true;

  # LocalSend finds and talks to other devices on port 53317.
  networking.firewall = {
    allowedTCPPorts = [53317];
    allowedUDPPorts = [53317];
  };
}
