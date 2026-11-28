# Fonts: JetBrains Mono and its Nerd Font (prompt icons).
{ pkgs, ... }:

{
  # fonts.packages registers fonts with fontconfig; systemPackages does not.
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono # glyphs used by the starship prompt
  ];
}
