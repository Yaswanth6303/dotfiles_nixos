# Your user account (login name comes from `username` in flake.nix).
{
  pkgs,
  username,
  ...
}: {
  # Set the password with `passwd` after first boot.
  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    description = "Yaswanth Gudivada";
    extraGroups = ["networkmanager" "wheel" "docker"];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # ~/.config must belong to the user before the config links in modules/ are created in it.
  systemd.tmpfiles.rules = [
    "d /home/${username}/.config 0700 ${username} users -"
  ];
}
