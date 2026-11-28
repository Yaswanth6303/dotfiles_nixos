{pkgs, ...}: let
  user = "yswnthdev";
  home = "/home/${user}";
in {
  programs.tmux.enable = true;

  # Needed by tokyo-night-tmux (git/path widgets) and tmux-sessionx.
  environment.systemPackages = with pkgs; [bc jq];

  # Link only tmux.conf (from the repo, so `prefix r` reloads edits); TPM installs plugins
  # into ~/.config/tmux/plugins, which must stay a normal writable folder.
  systemd.tmpfiles.rules = [
    "d ${home}/.config/tmux 0755 ${user} users -"
    "L ${home}/.config/tmux/tmux.conf - - - - ${home}/nix/config/tmux/tmux.conf"
  ];
}
