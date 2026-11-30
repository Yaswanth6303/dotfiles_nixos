# `extract-text`: select a part of the screen, its text is copied to the clipboard (OCR).
# Bound to Meta+Shift+T in modules/home/plasma-settings.nix. Spectacle's region picker takes
# the shot, Tesseract reads it, wl-copy puts the text on the clipboard, a notification shows it.
# Press Esc while selecting to cancel. English only; for more languages add their codes to
# enableLanguages below (e.g. "hin", "tel") and to the -l option (e.g. -l eng+hin).
{pkgs, ...}: let
  tesseract = pkgs.tesseract.override {enableLanguages = ["eng"];};

  extract-text = pkgs.writeShellApplication {
    name = "extract-text";
    runtimeInputs = [
      pkgs.kdePackages.spectacle
      tesseract
      pkgs.wl-clipboard
      pkgs.libnotify
      pkgs.coreutils
    ];
    text = ''
      img=$(mktemp --suffix=.png)
      trap 'rm -f "$img"' EXIT

      # Region picker; nothing is saved if you cancel with Esc
      spectacle --background --nonotify --region --output "$img" || true
      [ -s "$img" ] || exit 0

      text=$(tesseract "$img" - -l eng 2>/dev/null | tr -d '\f')
      if [ -z "''${text//[[:space:]]/}" ]; then
        notify-send -a "Extract text" -i dialog-information "No text found" "Try selecting a larger area."
        exit 0
      fi

      printf '%s' "$text" | wl-copy
      notify-send -a "Extract text" -i edit-copy "Text copied" "$(printf '%s' "$text" | head -c 300)"
    '';
  };
in {
  environment.systemPackages = [extract-text];
}
