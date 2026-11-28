# Programming: languages, editors/IDEs, Java (SDKMAN), Node.js (nvm), Kubernetes, running downloaded binaries.
{...}: {
  imports = [
    ./languages.nix
    ./apps.nix
    ./java.nix
    ./node.nix
    ./kubernetes.nix
    ./nix-ld.nix
  ];
}
