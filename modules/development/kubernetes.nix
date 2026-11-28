# Kubernetes: local clusters with kind (Kubernetes inside Docker), plus tools to work with them.
#   kind create cluster      new local cluster (kubectl switches to it)
#   kind delete cluster      remove it; nothing runs when no cluster exists
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    kubectl # CLI (alias `k`)
    kind # local clusters in Docker, from the Kubernetes project
    kubernetes-helm # `helm`: install apps from charts
    kubectx # `kubectx` / `kubens`: switch cluster / namespace
    k9s # terminal UI for clusters
    headlamp # desktop GUI for clusters
  ];
}
