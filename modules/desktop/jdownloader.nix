# JDownloader 2 (https://jdownloader.org): download manager for file hosts, YouTube, link lists.
# Not in nixpkgs. JDownloader updates itself, so instead of a pinned copy this adds a launcher
# that downloads the official JDownloader.jar into ~/.local/share/jdownloader on first start
# and runs it with Java; after that it keeps itself up to date (it asks to restart).
# Delete that folder to start fresh.
{pkgs, ...}: let
  jdownloader = pkgs.writeShellApplication {
    name = "jdownloader";
    runtimeInputs = [pkgs.jre pkgs.curl pkgs.coreutils];
    text = ''
      dir="''${XDG_DATA_HOME:-$HOME/.local/share}/jdownloader"
      mkdir -p "$dir"
      if [ ! -s "$dir/JDownloader.jar" ]; then
        curl -fL --retry 3 -o "$dir/JDownloader.jar.part" https://installer.jdownloader.org/JDownloader.jar
        mv "$dir/JDownloader.jar.part" "$dir/JDownloader.jar"
      fi
      cd "$dir"
      exec java -Djava.awt.headless=false -jar JDownloader.jar "$@"
    '';
  };

  desktopItem = pkgs.makeDesktopItem {
    name = "jdownloader";
    desktopName = "JDownloader 2";
    genericName = "Download Manager";
    exec = "jdownloader";
    icon = "folder-download"; # theme icon; the jar ships its own only after first start
    categories = ["Network" "FileTransfer"];
  };
in {
  environment.systemPackages = [jdownloader desktopItem];
}
