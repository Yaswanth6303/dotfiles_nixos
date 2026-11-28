# WezTerm terminal, reading config/wezterm/wezterm.lua.
{pkgs, ...}: {
  environment.systemPackages = [pkgs.wezterm];

  # Session-wide (PAM) so WezTerm launched from the Plasma menu sees it too.
  environment.sessionVariables.WEZTERM_CONFIG_FILE = "${../../config/wezterm/wezterm.lua}";
}
