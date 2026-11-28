# Run prebuilt Linux binaries made for normal distros. NixOS has no /lib, so without this they fail
# with "No such file or directory". Needed by Mason's LSPs/formatters (Neovim), SDKMAN's JDKs,
# nvm's Node.js, and the curl-installed Claude Code and herdr.
{...}: {
  programs.nix-ld.enable = true;
}
