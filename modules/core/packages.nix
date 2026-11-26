{ pkgs, ... }:

{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    # CLI essentials
    curl
    git
    neovim
    tree
    vim
    wget

    # Terminals
    ghostty

    # Language servers
    typescript-language-server
    vscode-langservers-extracted
  ];
}
