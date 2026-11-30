# Graphical desktop: KDE Plasma, fonts, terminal emulators and desktop apps.
{...}: {
  imports = [
    ./plasma.nix
    ./fonts.nix
    ./wezterm.nix
    ./ghostty.nix
    ./apps.nix
    ./craft-apps
    ./luciole.nix
    ./dropbox.nix
    ./helium
  ];
}
