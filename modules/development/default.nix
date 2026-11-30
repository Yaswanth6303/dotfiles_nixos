# Programming: languages, editors/IDEs, Java (SDKMAN), Node.js (nvm), Kubernetes, Ansible, mobile (Android), running downloaded binaries.
{...}: {
  imports = [
    ./languages.nix
    ./apps.nix
    ./java.nix
    ./node.nix
    ./kubernetes.nix
    ./ansible.nix
    ./mobile.nix
    ./nix-ld.nix
  ];
}
