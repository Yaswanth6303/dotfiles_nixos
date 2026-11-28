# Programming: languages, editors/IDEs, Java (SDKMAN), Node.js (nvm), Kubernetes, Ansible, running downloaded binaries.
{...}: {
  imports = [
    ./languages.nix
    ./apps.nix
    ./java.nix
    ./node.nix
    ./kubernetes.nix
    ./ansible.nix
    ./nix-ld.nix
  ];
}
