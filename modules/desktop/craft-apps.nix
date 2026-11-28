# Craft Apps (https://getartcraft.com/apps): open-source desktop apps in pure Rust from
# github.com/storytold. Not in nixpkgs, so each is installed from its official prebuilt Linux
# release on GitHub, pinned with a checksum. No ArtCraft, launcher or account needed.
#
# Add an app: add a line to `apps` below with `hash = lib.fakeHash;`, run `build`, and copy the
# real hash from the "hash mismatch ... got: sha256-..." error into it.
# Update an app: change its `version`, set `hash = lib.fakeHash;`, and do the same.
# Releases: https://github.com/storytold/<name>/releases
{
  lib,
  pkgs,
  ...
}: let
  apps = {
    pdfcraft = {
      version = "0.22.0";
      hash = "sha256-qJk/nuluh6zOz5CvQib/YKhLnheHrp/Y+kj/4Tlrw14=";
      description = "PDF reader and editor";
    };
    wordcraft = {
      version = "0.19.1";
      hash = "sha256-7I2MwrkgSsA9E4DOyRDe/fLohQ2T6bh9YYTq/vYZaLQ=";
      description = "Word processor";
    };
  };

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
      buildInputs = [pkgs.stdenv.cc.cc.lib]; # libgcc_s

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
