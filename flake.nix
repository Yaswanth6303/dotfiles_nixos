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

    # Luciole file manager (modules/desktop/luciole.nix). No releases yet: pinned to a commit in
    # flake.lock and moved forward by the weekly update pull request.
    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };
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
