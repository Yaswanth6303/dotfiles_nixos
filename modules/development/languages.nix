# Compilers, runtimes and build tools. LSPs/formatters come from Mason in Neovim.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # Build tools (also needed by Neovim treesitter/Mason)
    gcc
    gnumake
    just # command runner: project tasks in a `justfile` (like make, without the build-system quirks)
    clang-tools # clangd for C/C++ (Mason has no Linux ARM build)

    # Language servers and formatters (ts_ls, lua_ls, gopls, stylua, ...) come from Mason in
    # Neovim (config/nvim/lua/configs/mason-config.lua), not from here.

    # JavaScript / TypeScript (Node.js itself comes from nvm, see node.nix)
    bun
    pnpm

    # Python
    python3
    uv

    # Lua
    lua

    # Rust (rustup manages toolchains: run `rustup default stable` once)
    rustup

    # Go
    go

    # LaTeX (for compiling documents; texlab itself comes from Mason)
    texliveSmall

    # Typst (tinymist LSP comes from Mason)
    typst
  ];
}
