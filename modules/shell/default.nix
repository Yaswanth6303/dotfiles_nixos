# Terminal environment: zsh, aliases, prompt, Neovim, tmux, CLI tools.
{...}: {
  imports = [
    ./aliases.nix
    ./zsh.nix
    ./bat.nix
    ./neovim.nix
    ./tmux.nix
    ./starship.nix
    ./tools.nix
    ./yazi.nix
  ];
}
