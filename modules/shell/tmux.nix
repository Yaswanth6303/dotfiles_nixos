# tmux, with ~/.config/tmux/tmux.conf linked live to config/tmux in this repo.
{
  pkgs,
  username,
  ...
}: let
  home = "/home/${username}";
in {
  programs.tmux.enable = true;

  # Needed by tokyo-night-tmux (git/path widgets) and tmux-sessionx.
  environment.systemPackages = with pkgs; [bc jq];

  # Link only tmux.conf (from the repo, so `prefix r` reloads edits); TPM installs plugins
  # into ~/.config/tmux/plugins, which must stay a normal writable folder.
  systemd.tmpfiles.rules = [
    "d ${home}/.config/tmux 0755 ${username} users -"
    "L ${home}/.config/tmux/tmux.conf - - - - ${home}/nix/config/tmux/tmux.conf"
  ];
}
