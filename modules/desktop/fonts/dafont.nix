# Handwriting/display fonts from dafont.com (free for personal use or 100% free; check a
# font's page before using it commercially). Each download is pinned by hash: if an author
# re-uploads a font, the rebuild stops with a hash mismatch; put the new hash here (or drop it).
# Add one: name = the f=... part of its download link, hash from
# `nix-prefetch-url "https://dl.dafont.com/dl/?f=<name>"` + `nix hash convert --to sri`.
{
  lib,
  pkgs,
  ...
}: let
  fonts = {
    adabelle_handwriting = "sha256-Jejb60cqcxwGMDuFXfVFa/BmsGSaFv+pb5+bWmDHDKI=";
    beyond_infinity = "sha256-jT2/fHhC5f8weZjtlp7n2vZ6ah3Fzosvlg8SYXRo73g=";
    brother_signature = "sha256-Dj0ZpcxF+it7STEE/0h39NAyrtzlkbWCot4iQVaRNTs=";
    classic_notes = "sha256-CxUGl+hkAs0OVr31IaRDj9n14STsGyu5iTJVYjDz0YI=";
    heart_warming = "sha256-yXQS407BCC8XdDyuk6xmHhq84AjRTsBW7MI1O7YKAWo="; # + Heart Warming Extra
    honey_salt = "sha256-ZBSKM3wt0coY9PCZqR5/QEnEHJK8ASgvzyO9uwmpMX0=";
    jojoba = "sha256-jT6/jQPJLKsPYax7fMNoMAfUuqrbAlUf5MUqX/BBBuQ=";
    next_sunday = "sha256-HAvyQcNc4799ogAku+ZDAWU61ruODLV91O22C4fDVGk=";
  };

  zips = lib.mapAttrsToList (name: hash:
    pkgs.fetchurl {
      name = "${name}.zip";
      url = "https://dl.dafont.com/dl/?f=${name}";
      inherit hash;
    })
  fonts;

  dafont-fonts = pkgs.runCommand "dafont-fonts" {nativeBuildInputs = [pkgs.unzip];} ''
    mkdir -p $out/share/fonts/opentype $out/share/fonts/truetype work
    for zip in ${lib.concatStringsSep " " zips}; do
      unzip -qo "$zip" -d work
    done
    find work -iname '*.otf' -exec install -m444 -t $out/share/fonts/opentype {} +
    find work -iname '*.ttf' -exec install -m444 -t $out/share/fonts/truetype {} +
  '';
in {
  fonts.packages = [dafont-fonts];
}
