# Java comes from SDKMAN (installed per user, see README), not from nixpkgs, same as macOS.
{pkgs, ...}: {
  # SDKMAN's installer and `sdk` command need these; its JDKs run thanks to programs.nix-ld (neovim.nix).
  environment.systemPackages = with pkgs; [zip unzip curl];

  # Load SDKMAN in every interactive shell once it's installed (same as ~/.zshrc on macOS).
  environment.interactiveShellInit = ''
    export SDKMAN_DIR="$HOME/.sdkman"
    [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"
  '';
}
