# Run prebuilt Linux binaries made for normal distros. NixOS has no /lib, so without this they fail
# with "No such file or directory". Needed by Mason's LSPs/formatters (Neovim), SDKMAN's JDKs,
# nvm's Node.js, and the curl-installed Claude Code and herdr.
{pkgs, ...}: {
  programs.nix-ld.enable = true;

  # Extra libraries on top of NixOS's default set (this list is added to it, not replacing it).
  programs.nix-ld.libraries = with pkgs; [
    icu # .NET programs (e.g. Mason's marksman Markdown LSP) crash at start without it
  ];
}
