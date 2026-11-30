# Fonts: JetBrains Mono, plus the JetBrains Mono and MesloLGS Nerd Fonts (icons for the Starship
# prompt in terminals). How text is smoothed depends on the screen: hosts/<pc>/display.nix.
{pkgs, ...}: {
  # fonts.packages registers fonts with fontconfig; systemPackages does not.
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono # glyphs used by the starship prompt
    nerd-fonts.meslo-lg # MesloLGS Nerd Font: alternative terminal font with the same icons
  ];
}
