# Obscura (https://obscura.sh): headless browser for web scraping and AI agents, in Rust (V8).
# No window: use it from the terminal (`obscura fetch https://example.com --eval "document.title"`)
# or as a Chrome DevTools Protocol endpoint for Puppeteer / Playwright (`obscura serve`).
# Not in nixpkgs 26.05, so this installs the official Linux release from
# github.com/h4ckf0r0day/obscura (standard build: rendering, no stealth), pinned with a checksum.
#
# Version and checksum live in app.json (next to this file). scripts/update-apps.sh bumps them to
# the latest release; it runs in the weekly update pull request and in `update`.
# Releases: https://github.com/h4ckf0r0day/obscura/releases
{
  lib,
  pkgs,
  ...
}: let
  app = (lib.importJSON ./app.json).obscura;

  obscura = pkgs.stdenv.mkDerivation {
    pname = "obscura";
    inherit (app) version;

    src = pkgs.fetchurl {
      url = "https://github.com/${app.repo}/releases/download/v${app.version}/${app.asset}";
      inherit (app) hash;
    };
    sourceRoot = "."; # the tarball has no top-level folder

    nativeBuildInputs = [pkgs.autoPatchelfHook];
    buildInputs = [pkgs.stdenv.cc.cc.lib]; # libgcc_s

    dontConfigure = true;
    dontBuild = true;
    dontStrip = true; # prebuilt release binaries

    # Both binaries stay side by side: `obscura scrape` starts obscura-worker processes
    installPhase = ''
      runHook preInstall
      install -Dm755 obscura obscura-worker -t $out/bin
      runHook postInstall
    '';

    meta = {
      description = "Headless browser for web scraping and AI agents";
      homepage = "https://github.com/${app.repo}";
      license = lib.licenses.asl20;
      sourceProvenance = [lib.sourceTypes.binaryNativeCode];
      platforms = ["x86_64-linux"];
      mainProgram = "obscura";
    };
  };
in {
  environment.systemPackages = [obscura];
}
