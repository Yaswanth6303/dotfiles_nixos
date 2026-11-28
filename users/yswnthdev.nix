{ pkgs, ... }:

{
  # Set the password with `passwd` after first boot.
  users.users.yswnthdev = {
    isNormalUser = true;
    shell = pkgs.zsh;
    description = "Yaswanth Gudivada";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # ~/.config must belong to the user before the config links in modules/ are created in it.
  systemd.tmpfiles.rules = [
    "d /home/yswnthdev/.config 0700 yswnthdev users -"
  ];
}
