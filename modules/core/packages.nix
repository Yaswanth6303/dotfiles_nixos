# CLI tools every machine gets. Desktop apps live in desktop/apps.nix.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # CLI essentials
    curl
    git
    tree
    vim
    wget
    unzip
    dnsutils # dig (fzf preview for `ssh **<Tab>`)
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
    glow # render Markdown in the terminal (also used by Neovim's glow.nvim)

    # Downloads
    yt-dlp # download video/audio from YouTube and many other sites
  ];
}
