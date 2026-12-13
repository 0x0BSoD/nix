{pkgs, ...}: {
  imports = [
    ./k9s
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
