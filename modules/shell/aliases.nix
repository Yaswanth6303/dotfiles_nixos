{ ... }:

{
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nix#nixos";
    build = "sudo nixos-rebuild build --flake ~/nix#nixos";
    update = "cd ~/nix && nix flake update";
    nconf = "nvim ~/nix/hosts/nixos/default.nix";
    nflake = "nvim ~/nix/flake.nix";
    cl = "clear";
    e = "exit";
  };
}
