# Helium (https://helium.computer): private, Chromium-based browser (ad blocking built in, no
# Google services). Not in nixpkgs, so this wraps the official AppImage from
# github.com/imputnet/helium-linux, pinned with a checksum (no third-party flake for a browser).
#
# Version and checksum live in app.json (next to this file). scripts/update-apps.sh bumps them to
# the latest release; it runs in the weekly update pull request and in `update`.
# Releases: https://github.com/imputnet/helium-linux/releases
{
  lib,
  pkgs,
  ...
}: let
  pname = "helium";
  app = (lib.importJSON ./app.json).helium;
  inherit (app) version;

  src = pkgs.fetchurl {
    url = "https://github.com/${app.repo}/releases/download/${version}/${lib.replaceStrings ["{version}"] [version] app.asset}";
    inherit (app) hash;
  };

  # Unpacked copy, only to take the menu entry and icons from it
  contents = pkgs.appimageTools.extractType2 {inherit pname version src;};

  helium = pkgs.appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      for f in ${contents}/*.desktop; do
        install -Dm444 "$f" "$out/share/applications/$(basename "$f")"
        sed -i "s|^Exec=[^ ]*|Exec=${pname}|" "$out/share/applications/$(basename "$f")"
      done
      if [ -d ${contents}/usr/share/icons ]; then
        mkdir -p $out/share
        cp -r ${contents}/usr/share/icons $out/share/
      fi
    '';

    meta = {
      description = "Private, fast, and honest web browser (Chromium-based)";
      homepage = "https://helium.computer";
      license = lib.licenses.gpl3Only;
      sourceProvenance = [lib.sourceTypes.binaryNativeCode];
      platforms = ["x86_64-linux"];
      mainProgram = pname;
    };
  };
in {
  environment.systemPackages = [helium];
}
