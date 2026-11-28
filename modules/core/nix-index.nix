# nix-locate with a prebuilt, weekly-updated index: "which package has this command/file?"
{inputs, ...}: {
  imports = [inputs.nix-index-database.nixosModules.nix-index];

  programs.nix-index = {
    enable = true;
    # pay-respects already handles unknown commands and uses nix-locate for package suggestions.
    enableBashIntegration = false;
    enableZshIntegration = false;
    enableFishIntegration = false;
  };

  # The channel-based tool doesn't work with flakes; nix-locate replaces it.
  programs.command-not-found.enable = false;
}
