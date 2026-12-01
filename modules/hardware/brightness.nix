# Screen brightness. The laptop screen works out of the box (Plasma's Brightness widget in the
# tray, brightness keys). External monitors are controlled over DDC/CI, which needs I²C access:
# then the same widget shows a slider for each monitor (the monitor must have DDC/CI turned on
# in its own menu). `ddcutil detect` lists them; `ddcutil setvcp 10 50` sets brightness to 50%.
{
  pkgs,
  username,
  ...
}: {
  hardware.i2c.enable = true; # loads i2c-dev, creates the i2c group
  users.users.${username}.extraGroups = ["i2c"];
  environment.systemPackages = [pkgs.ddcutil];
}
