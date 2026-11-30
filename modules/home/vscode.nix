# VS Code: settings and extensions, so a new PC gets the same editor.
# - Settings are merged into ~/.config/Code/User/settings.json at each rebuild (Home Manager
#   doesn't own the file), so VS Code can still save anything you change in its Settings UI.
# - Extensions listed below are installed from the Marketplace if missing; VS Code keeps them
#   updated itself. Extensions you install by hand stay; add them here to keep them on new PCs.
# To list what you have now: `code --list-extensions`.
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

  extensions = [
    "codestackr.codestackr-theme" # codeSTACKr Theme (colour theme)
    "pkief.material-icon-theme" # Material Icon Theme (file icons)
    "golang.go" # Go
  ];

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

    # Extensions: install any that are missing (needs internet; retried on the next rebuild)
    installed=$(${code} --list-extensions 2>/dev/null | tr '[:upper:]' '[:lower:]')
    for ext in ${lib.concatStringsSep " " extensions}; do
      if ! printf '%s\n' "$installed" | grep -qx "$(printf '%s' "$ext" | tr '[:upper:]' '[:lower:]')"; then
        ${code} --install-extension "$ext" >/dev/null 2>&1 \
          && echo "vscode: installed $ext" \
          || echo "vscode: couldn't install $ext (offline?), will retry next rebuild" >&2
      fi
    done
  '';
}
