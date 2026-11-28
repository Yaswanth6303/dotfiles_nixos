{ pkgs, ... }:

{
  programs.firefox.enable = true;

  environment.variables.EDITOR = "nvim";

  environment.systemPackages = with pkgs; [
    # CLI essentials
    curl
    git
    neovim
    tree
    vim
    wget
    unzip
    wl-clipboard # Neovim clipboard on Wayland

    # Search
    fd
    fzf
    ripgrep

    # Git
    gh
    lazygit

    # Modern replacements
    bat
    btop
    eza
    tealdeer
  ];
}
