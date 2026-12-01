# Graphical desktop: KDE Plasma, fonts, terminal emulators, desktop apps, JDownloader, screen text extraction, laptop keyboard toggle.
{...}: {
  imports = [
    ./plasma.nix
    ./fonts.nix
    ./wezterm.nix
    ./ghostty.nix
    ./apps.nix
    ./craft-apps
    ./dropbox.nix
    ./helium
    ./extract-text.nix
    ./jdownloader.nix
    ./laptop-keyboard.nix
  ];
}
