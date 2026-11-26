{ pkgs, ... }:

{
  # Set the password with `passwd` after first boot.
  users.users.yswnthdev = {
    isNormalUser = true;
    description = "Yaswanth Gudivada";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };
}
