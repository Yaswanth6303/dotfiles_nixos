{
  description = "Yaswanth's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # Encrypted secrets in the repo (modules/core/secrets.nix)
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Prebuilt package index for nix-locate (modules/core/nix-index.nix)
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home Manager: manages files in your home folder (modules/home/). Same release as NixOS.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # plasma-manager: KDE Plasma settings (theme, panel, wallpaper, ...) as code, on Home Manager
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # Luciole file manager (modules/desktop/luciole.nix). No releases yet: pinned to a commit in
    # flake.lock and moved forward by the weekly update pull request. It keeps its own nixpkgs
    # (unstable, what upstream tests with): it needs newer libraries than 26.05 has
    # (e.g. wayland-protocols >= 1.49), so no `follows` here.
    luciole.url = "github:noctalia-dev/luciole";
  };

  outputs = {nixpkgs, ...} @ inputs: let
    # Your login name. Change it here only: every module gets it as `username`.
    username = "yswnthdev";
  in {
    # Platform (x86_64 / aarch64) comes from hardware-configuration.nix (nixpkgs.hostPlatform).
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit username inputs;};
      modules = [./hosts/nixos];
    };
  };
}
