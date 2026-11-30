# Natural (phone-like) scrolling on every touchpad, on any laptop. Plasma stores touchpad settings
# per device (name + vendor/product id), so a fixed entry only matches one laptop. Instead, at each
# login this asks KWin for its input devices and switches natural scrolling on for each touchpad.
# KWin remembers it, and System Settings → Touchpad shows it as on.
{pkgs, ...}: let
  busctl = "${pkgs.systemd}/bin/busctl";
  script = pkgs.writeShellScript "touchpad-natural-scroll" ''
    set -u
    # KWin's input devices appear on D-Bus shortly after login: wait up to 30 s for them.
    for _ in $(seq 30); do
      devices=$(${busctl} --user tree org.kde.KWin 2>/dev/null \
        | grep -oE '/org/kde/KWin/InputDevice/event[0-9]+' | sort -u)
      [ -n "$devices" ] && break
      sleep 1
    done
    for dev in $devices; do
      is_touchpad=$(${busctl} --user get-property org.kde.KWin "$dev" org.kde.KWin.InputDevice touchpad 2>/dev/null)
      [ "$is_touchpad" = "b true" ] || continue
      ${busctl} --user set-property org.kde.KWin "$dev" org.kde.KWin.InputDevice naturalScroll b true \
        && echo "natural scrolling on: $(${busctl} --user get-property org.kde.KWin "$dev" org.kde.KWin.InputDevice name)"
    done
  '';
in {
  systemd.user.services.touchpad-natural-scroll = {
    Unit = {
      Description = "Natural scrolling on all touchpads";
      After = ["graphical-session.target"];
      PartOf = ["graphical-session.target"];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${script}";
    };
    Install.WantedBy = ["graphical-session.target"];
  };
}
