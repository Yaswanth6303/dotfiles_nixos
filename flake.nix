{
  description = "Yaswanth's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = { self, nixpkgs, ... }: {
    # Platform (x86_64 / aarch64) comes from hardware-configuration.nix (nixpkgs.hostPlatform).
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/nixos ];
    };
  };
}
