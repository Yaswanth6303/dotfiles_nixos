# Node.js comes from nvm (installed per user, see README), not from nixpkgs, same as macOS.
# nvm's downloaded Node binaries run thanks to programs.nix-ld (neovim.nix).
{...}: {
  # Load nvm in every interactive shell once it's installed (same as ~/.zshrc on macOS).
  environment.interactiveShellInit = ''
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
  '';
}
