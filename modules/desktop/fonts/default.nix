# Fonts, registered with fontconfig (fonts.packages; systemPackages would not register them).
# Brought over from the Mac's font list (fonts.md) wherever a free download exists:
#   - from nixpkgs (this file)
#   - single families from the Google Fonts repo: google.nix
#   - free-for-personal-use handwriting/display fonts from dafont.com: dafont.nix
# Not installable (paid or OS-bundled licences): Avenir Next LT Pro, vivo Sans Global, SF Pro,
# Arial Unicode MS, macOS system fonts; Pretty Neat (no free download found).
# Plasma already adds Noto (all scripts, CJK, emoji), DejaVu, Liberation and Hack.
# How text is smoothed depends on the screen: hosts/<pc>/display.nix.
{pkgs, ...}: {
  imports = [
    ./google.nix
    ./dafont.nix
  ];

  fonts.packages = with pkgs; [
    # Coding / terminal
    jetbrains-mono
    nerd-fonts.jetbrains-mono # glyphs used by the Starship prompt
    nerd-fonts.meslo-lg # MesloLG{S,M,L}(DZ) Nerd Font (+ Mono, Propo)
    meslo-lgs-nf # "MesloLGS NF" (the Powerlevel10k build)
    nerd-fonts.symbols-only # Symbols Nerd Font (+ Mono)
    fira-code
    cascadia-code # Cascadia Code / Mono
    hack-font
    geist-font # Geist, Geist Mono

    # Sans
    roboto
    montserrat
    hanken-grotesk
    source-sans # Source Sans 3
    source-sans-pro

    # Serif, books, maths
    merriweather
    libre-baskerville
    libertinus # Libertinus Serif / Sans / Mono / Math
    libertine # Linux Libertine / Biolinum
    newcomputermodern # NewComputerModern (+ Mono), also used by Typst
    stix-two # STIX Two Text / Math
    stix-otf # STIXGeneral and friends (STIX 1)

    # Handwriting (whiteboard)
    excalifont # Excalidraw's font
  ];
}
