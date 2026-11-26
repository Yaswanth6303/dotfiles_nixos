{ ... }:

{
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nix#nixos";
    update = "cd ~/nix && nix flake update";
    nconf = "nvim ~/nix/configuration.nix";
    nflake = "nvim ~/nix/flake.nix";
    cls = "clear";
  };
}
