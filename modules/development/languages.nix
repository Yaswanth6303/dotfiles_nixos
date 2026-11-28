{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Build tools (also needed by Neovim treesitter/Mason)
    gcc
    gnumake
    clang-tools # clangd for C/C++ (Mason has no Linux ARM build)

    # JavaScript / TypeScript (Node.js itself comes from nvm, see node.nix)
    bun
    pnpm
    typescript-language-server
    vscode-langservers-extracted

    # Python
    python3
    uv

    # Lua
    lua
    lua-language-server
    stylua

    # Rust (rustup manages toolchains: run `rustup default stable` once)
    rustup

    # Kubernetes
    kubectl

    # Go
    go
    gopls

    # LaTeX (for compiling documents; texlab itself comes from Mason)
    texliveSmall

    # Typst (tinymist LSP comes from Mason)
    typst
  ];
}
