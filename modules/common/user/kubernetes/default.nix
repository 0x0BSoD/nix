{pkgs, ...}: {
  imports = [
    ./k9s
    ./k3s.nix
  ];

  home.packages = with pkgs; [
    kubebuilder
    kubecm
    kubecolor
    kubectl
    kubectl-tree
    kubectx
    kubernetes-helm
    stern
  ];
}
