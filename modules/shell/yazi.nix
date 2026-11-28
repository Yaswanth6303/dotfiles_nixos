# Yazi file manager and the `y` shell function.
{pkgs, ...}: {
  # nixpkgs' yazi bundles its preview helpers (ffmpeg, poppler, 7zip, imagemagick, ...).
  environment.systemPackages = [pkgs.yazi];

  # Same config as macOS, read from the repo (config/yazi: yazi.toml, keymap.toml, theme.toml, flavors).
  environment.sessionVariables.YAZI_CONFIG_HOME = "${../../config/yazi}";

  # `y`: open yazi, and cd into the folder you were in when you quit (same as ~/.zshrc on macOS).
  environment.interactiveShellInit = ''
    y() {
      local tmp cwd
      tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
      yazi "$@" --cwd-file="$tmp"
      if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
      fi
      rm -f -- "$tmp"
    }
  '';
}
