# Home Manager, run as part of NixOS: settings that live in your home folder (~/.config, …),
# declared here so a new PC gets them on its first rebuild. Your user's settings: modules/home/*.nix.
{
  inputs,
  username,
  ...
}: {
  imports = [inputs.home-manager.nixosModules.home-manager];

  home-manager = {
    useGlobalPkgs = true; # use this system's nixpkgs (and its allowUnfree), no second copy
    useUserPackages = true;
    # A file Home Manager wants to manage that already exists is renamed to *.hm-backup,
    # instead of failing the rebuild.
    backupFileExtension = "hm-backup";
    extraSpecialArgs = {inherit inputs username;};
    sharedModules = [inputs.plasma-manager.homeModules.plasma-manager];

    users.${username} = {
      imports = [./plasma-settings.nix ./touchpad.nix ./vscode.nix];

      home.username = username;
      home.homeDirectory = "/home/${username}";
      # First Home Manager release used here. Like system.stateVersion: never change it.
      home.stateVersion = "26.05";
    };
  };
}
