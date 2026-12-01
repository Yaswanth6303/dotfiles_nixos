# Font families from the Google Fonts repo (all SIL Open Font License) that aren't separate
# nixpkgs packages. nixpkgs' `google-fonts` would download the whole repo (well over a GB, not in
# the binary cache) for these few, so each file is fetched on its own, pinned by commit + hash.
# Add a family: find its files under https://github.com/google/fonts/tree/<rev>/ofl/<dir>, then
# get each hash with `nix-prefetch-url` and `nix hash convert --to sri`.
{
  lib,
  pkgs,
  ...
}: let
  rev = "3be84ecb1cb6f259e6766badc72d86fcb28f5232"; # google/fonts, 2026-12-01

  files = [
    # Balsamiq Sans
    {
      dir = "balsamiqsans";
      file = "BalsamiqSans-Regular.ttf";
      hash = "sha256-/MnACprW54Zz+oRlN0VWkJckHZm10Th6I/OVhY7Ua34=";
    }
    {
      dir = "balsamiqsans";
      file = "BalsamiqSans-Bold.ttf";
      hash = "sha256-ozAr2EJOajdwTrXiDVxaOi/YD+r1fkihnSYfjgxYNiE=";
    }
    {
      dir = "balsamiqsans";
      file = "BalsamiqSans-Italic.ttf";
      hash = "sha256-Cih0cgNUCfVWrNZsHJJgR+6YKaYviLD6JzWRMyqGBt8=";
    }
    {
      dir = "balsamiqsans";
      file = "BalsamiqSans-BoldItalic.ttf";
      hash = "sha256-SZlYimbe+/OecYs+2wuWW5MhV72NEyETDeBr7AzczHU=";
    }
    # Cormorant Garamond
    {
      dir = "cormorantgaramond";
      file = "CormorantGaramond[wght].ttf";
      hash = "sha256-sgt9libdlWssXlWGkq0yix8Z4ydeJ4LbT6B2cNg/NeA=";
    }
    {
      dir = "cormorantgaramond";
      file = "CormorantGaramond-Italic[wght].ttf";
      hash = "sha256-D0jqarsghFN4VPcXTEcJkaRjsTA2MJ47UKgVEWEcUw0=";
    }
    # Mulish
    {
      dir = "mulish";
      file = "Mulish[wght].ttf";
      hash = "sha256-APEQV5YpGi/doReg/H8l2OaPgBDNuzSkEfYLO9V3F6w=";
    }
    {
      dir = "mulish";
      file = "Mulish-Italic[wght].ttf";
      hash = "sha256-T01fl7UwUAIy2dSHEBuCg4QBaNz+e4uaKFr2Xw+oqqs=";
    }
    # Patrick Hand
    {
      dir = "patrickhand";
      file = "PatrickHand-Regular.ttf";
      hash = "sha256-Dxc7Pmy20a8lur9/AFfFrE7hH5mSsEabuBfpZ+9K0Pw=";
    }
    # Space Mono
    {
      dir = "spacemono";
      file = "SpaceMono-Regular.ttf";
      hash = "sha256-lYN+GCuu6tqDNo93SNsoNX8KG3XGuE/3Blte35M8jhg=";
    }
    {
      dir = "spacemono";
      file = "SpaceMono-Bold.ttf";
      hash = "sha256-QF5z1Br7flkG784gajJq9clW844lXzVCHCYOhh5ZnFk=";
    }
    {
      dir = "spacemono";
      file = "SpaceMono-Italic.ttf";
      hash = "sha256-7KJkyGkKkf6DfRmmut8tiJYWEMTIqvyxllJhkqnyWMU=";
    }
    {
      dir = "spacemono";
      file = "SpaceMono-BoldItalic.ttf";
      hash = "sha256-zcyV7d7jEoealyhJTllfWRyxWfPydtebxYZz3sflcTg=";
    }
    # Google Sans (now open source) and Google Sans Flex
    {
      dir = "googlesans";
      file = "GoogleSans[GRAD,opsz,wght].ttf";
      hash = "sha256-0Kh9g1qUS4tA0OgqVlG7WauXuTairu1ZRutX57KjqQo=";
    }
    {
      dir = "googlesans";
      file = "GoogleSans-Italic[GRAD,opsz,wght].ttf";
      hash = "sha256-tmYqvSExytGySHUBSafytkT4cevMmvf+TNETXNKQttE=";
    }
    {
      dir = "googlesansflex";
      file = "GoogleSansFlex[ROND,opsz,slnt,wdth,wght].ttf";
      hash = "sha256-qax3B5iFfV6KxZPO1Csi5Ap8CM7Jgxn5Kw7Mwng6d7o=";
    }
  ];

  # Variable-font names contain [ ] and , which URLs must encode and store paths can't hold
  fetch = f:
    pkgs.fetchurl {
      name = lib.replaceStrings ["[" "]" ","] ["" "" ""] f.file;
      url = "https://raw.githubusercontent.com/google/fonts/${rev}/ofl/${f.dir}/${
        lib.replaceStrings ["[" "]" ","] ["%5B" "%5D" "%2C"] f.file
      }";
      inherit (f) hash;
    };

  google-fonts = pkgs.runCommand "google-fonts-selection" {} ''
    mkdir -p $out/share/fonts/truetype
    ${lib.concatMapStringsSep "\n" (f: "cp ${fetch f} \"$out/share/fonts/truetype/${f.file}\"") files}
  '';
in {
  fonts.packages = [google-fonts];
}
