# direnv and zoxide (they need shell hooks).
{ ... }:

{
  # These need shell hooks, so use the modules instead of plain packages.
  programs.direnv.enable = true; # nix-direnv is enabled by default
  programs.zoxide.enable = true;
}
