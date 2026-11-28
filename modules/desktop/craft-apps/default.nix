# Craft Apps (https://getartcraft.com/apps): open-source desktop apps in pure Rust from
# github.com/storytold. Not in nixpkgs, so each is installed from its official prebuilt Linux
# release on GitHub, pinned with a checksum. No ArtCraft, launcher or account needed.
#
# Versions and checksums live in apps.json (next to this file). scripts/update-craft-apps.sh bumps them to
# the latest releases; it runs in the weekly "Update flake.lock" pull request and in `update`.
# Add an app: add an entry to apps.json with any old version (e.g. "0.0.0") and an empty
# hash, then run scripts/update-craft-apps.sh. Releases: https://github.com/storytold/<name>/releases
{
  lib,
  pkgs,
  ...
}: let
  apps = lib.importJSON ./apps.json;

  # Every Craft App ships the same tarball layout (bin/ + share/) and opens its window the
  # same way, so one recipe builds them all.
  mkCraftApp = name: app:
    pkgs.stdenv.mkDerivation {
      pname = name;
      inherit (app) version;

      src = pkgs.fetchurl {
        url = "https://github.com/storytold/${name}/releases/download/v${app.version}/${name}-${app.version}-linux-x86_64.tar.gz";
        inherit (app) hash;
      };

      nativeBuildInputs = [pkgs.autoPatchelfHook];
      buildInputs = with pkgs; [
        stdenv.cc.cc.lib # libgcc_s
        alsa-lib # libasound (DeckCraft: slide show audio)
      ];

      # Loaded at run time (dlopen), so autoPatchelf can't see them: window, input, GPU, D-Bus
      runtimeDependencies = with pkgs; [
        libGL # libGL / libEGL
        vulkan-loader
        wayland # libwayland-client / -egl
        libxkbcommon
        libx11 # libX11 / libX11-xcb
        libxcb
        libxcursor
        libxi
        libxrender
        dbus
      ];

      dontConfigure = true;
      dontBuild = true;
      dontStrip = true; # prebuilt release binaries

      # Keep the tarball layout: apps find their data (e.g. PdfCraft's OCR models) in ../share
      installPhase = ''
        runHook preInstall
        mkdir -p $out
        cp -r bin share $out/
        runHook postInstall
      '';

      meta = {
        description = "${app.description} (Craft App, pure Rust)";
        homepage = "https://github.com/storytold/${name}";
        license = with lib.licenses; [asl20 mit];
        sourceProvenance = [lib.sourceTypes.binaryNativeCode];
        platforms = ["x86_64-linux"];
        mainProgram = name;
      };
    };
in {
  environment.systemPackages = lib.mapAttrsToList mkCraftApp apps;
}
