# `laptop-keyboard`: turn the built-in laptop keyboard off/on (e.g. while using an external
# keyboard). Bound to Meta+Shift+K in modules/home/plasma-settings.nix; also runs from a terminal
# or KRunner. A notification says whether it's now OFF or ON.
#
# Plasma (Wayland) only, nothing changes on disk and no root is needed: KWin just ignores the
# device until you turn it back on or log out (logging out or restarting always brings it back).
# Catch: while it's off, the lock screen ignores it too, so keep the external keyboard working.
#
# The keyboard is found by name; "AT Translated Set 2 keyboard" is the built-in keyboard on most
# x86 laptops. On a laptop where it's named differently, `laptop-keyboard --list` shows the
# names: put the right one in `name` below.
{pkgs, ...}: let
  name = "AT Translated Set 2 keyboard";

  laptop-keyboard = pkgs.writeShellApplication {
    name = "laptop-keyboard";
    runtimeInputs = [pkgs.kdePackages.qttools pkgs.libnotify]; # qdbus, notify-send
    text = ''
      kwin=/org/kde/KWin/InputDevice
      get() { qdbus org.kde.KWin "$kwin/$1" org.freedesktop.DBus.Properties.Get org.kde.KWin.InputDevice "$2"; }

      found=0
      for d in $(qdbus org.kde.KWin "$kwin" org.kde.KWin.InputDeviceManager.ListKeyboards); do
        if [ "''${1:-}" = "--list" ]; then
          echo "$(get "$d" name)  (enabled: $(get "$d" enabled))"
          continue
        fi
        [ "$(get "$d" name)" = ${pkgs.lib.escapeShellArg name} ] || continue
        found=1
        if [ "$(get "$d" enabled)" = "true" ]; then new=false; msg="Laptop keyboard OFF"; else new=true; msg="Laptop keyboard ON"; fi
        qdbus org.kde.KWin "$kwin/$d" org.freedesktop.DBus.Properties.Set org.kde.KWin.InputDevice enabled "$new"
        notify-send -a "Keyboard" -i input-keyboard "$msg"
      done

      if [ "''${1:-}" != "--list" ] && [ "$found" = 0 ]; then
        notify-send -a "Keyboard" -i dialog-warning "Laptop keyboard not found" "Run: laptop-keyboard --list"
        exit 1
      fi
    '';
  };
in {
  environment.systemPackages = [laptop-keyboard];
}
