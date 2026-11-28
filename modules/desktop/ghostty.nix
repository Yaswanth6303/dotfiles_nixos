{pkgs, ...}: let
  user = "yswnthdev";
  home = "/home/${user}";
in {
  environment.systemPackages = [pkgs.ghostty];

  # Ghostty only reads ~/.config/ghostty/config, so link it there on every boot/rebuild.
  # The `d` lines make sure the folders exist and belong to the user, not root.
  systemd.tmpfiles.rules = [
    "d ${home}/.config 0700 ${user} users -"
    "d ${home}/.config/ghostty 0755 ${user} users -"
    "L+ ${home}/.config/ghostty/config - - - - ${../../config/ghostty/config}"
  ];
}
