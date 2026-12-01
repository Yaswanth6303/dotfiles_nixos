# VS Code: settings and extensions, so a new PC gets the same editor.
# - Settings are merged into ~/.config/Code/User/settings.json at each rebuild (Home Manager
#   doesn't own the file), so VS Code can still save anything you change in its Settings UI.
# - Extensions (vscode-extensions.nix) are installed from the Marketplace if missing, by the
#   vscode-extensions user service: at login and after a rebuild that changes the list, in the background (a new
#   PC's first run downloads all of them, which can take several minutes; VS Code may need a
#   reload after). VS Code keeps them updated itself. Extensions you install by hand stay.
# To list what you have now: `code --list-extensions`. Progress/errors:
#   journalctl --user -u vscode-extensions
{
  lib,
  pkgs,
  ...
}: let
  settings = {
    # Look
    "workbench.colorTheme" = "codeSTACKr Theme";
    "workbench.iconTheme" = "material-icon-theme";

    # Editor
    "editor.fontFamily" = "JetBrains Mono";
    "editor.fontSize" = 20;
    "editor.formatOnSave" = true;
    "files.autoSave" = "afterDelay";

    # Integrated terminal: a Nerd Font, which has the Starship prompt's icons (plain "JetBrains
    # Mono" shows empty boxes). Fonts come from modules/desktop/fonts.nix.
    # Note: a project's .vscode/settings.json overrides these; don't set fonts there.
    "terminal.integrated.fontFamily" = "JetBrainsMono Nerd Font";
    "terminal.integrated.fontSize" = 16;
    "terminal.integrated.fontWeight" = "normal";
    "terminal.integrated.fontLigatures.enabled" = true;
  };

  extensions = import ./vscode-extensions.nix;

  settingsJson = pkgs.writeText "vscode-settings.json" (builtins.toJSON settings);
  code = "${pkgs.vscode}/bin/code";
in {
  home.activation.vscode = lib.hm.dag.entryAfter ["writeBoundary"] ''
    # Settings: merge ours into the existing file (ours win for the keys listed above)
    file="$HOME/.config/Code/User/settings.json"
    mkdir -p "$(dirname "$file")"
    [ -s "$file" ] || echo '{}' > "$file"
    if merged=$(${pkgs.jq}/bin/jq -s '.[0] * .[1]' "$file" ${settingsJson} 2>/dev/null); then
      [ "$merged" = "$(cat "$file")" ] || printf '%s\n' "$merged" > "$file"
    else
      echo "vscode: $file isn't plain JSON (comments?), settings not merged" >&2
    fi
  '';

  # Extensions: a user service rather than part of the rebuild, because installing ~100 of them
  # takes longer than the rebuild's 5-minute limit. Runs at login, and again after a rebuild
  # that changes the list. Needs internet; anything that fails is retried next time.
  systemd.user.services.vscode-extensions = {
    Unit.Description = "Install missing VS Code extensions";
    Service = {
      Type = "oneshot";
      TimeoutStartSec = "1h";
      RemainAfterExit = true; # stays "active", so a rebuild that changes the list re-runs it
      ExecStart = toString (pkgs.writeShellScript "vscode-extensions" ''
        installed=$(${code} --list-extensions 2>/dev/null | tr '[:upper:]' '[:lower:]')
        args=()
        for ext in ${lib.concatStringsSep " " extensions}; do
          lower=$(printf '%s' "$ext" | tr '[:upper:]' '[:lower:]')
          printf '%s\n' "$installed" | grep -qx "$lower" || args+=(--install-extension "$ext")
        done
        if [ ''${#args[@]} -eq 0 ]; then
          echo "All VS Code extensions are installed."
          exit 0
        fi
        echo "Installing $(( ''${#args[@]} / 2 )) VS Code extensions..."
        ${code} "''${args[@]}" || echo "Some extensions failed to install; retried at next login." >&2
      '');
    };
    Install.WantedBy = ["default.target"];
  };
}
