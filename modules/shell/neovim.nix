# Neovim, with ~/.config/nvim linked live to config/nvim in this repo.
{
  pkgs,
  username,
  ...
}: let
  home = "/home/${username}";
in {
  environment.systemPackages = with pkgs; [
    neovim
    tree-sitter # nvim-treesitter uses it to build parsers
  ];
  environment.variables.EDITOR = "nvim";

  # Mason's prebuilt LSPs/formatters run thanks to programs.nix-ld (development/nix-ld.nix).

  # ~/.config/nvim -> repo copy (not the Nix store): lazy.nvim writes lazy-lock.json there,
  # and edits apply without a rebuild. `L` never replaces an existing ~/.config/nvim.
  systemd.tmpfiles.rules = [
    "L ${home}/.config/nvim - - - - ${home}/nix/config/nvim"
  ];
}
