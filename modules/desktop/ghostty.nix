# Ghostty terminal, with config/ghostty/config linked into ~/.config.
{
  pkgs,
  username,
  ...
}: let
  home = "/home/${username}";
in {
  environment.systemPackages = [pkgs.ghostty];

  # Ghostty only reads ~/.config/ghostty/config, so link it there on every boot/rebuild.
  # The `d` line makes sure the folder exists and belongs to the user, not root.
  systemd.tmpfiles.rules = [
    "d ${home}/.config/ghostty 0755 ${username} users -"
    "L+ ${home}/.config/ghostty/config - - - - ${../../config/ghostty/config}"
  ];
}
