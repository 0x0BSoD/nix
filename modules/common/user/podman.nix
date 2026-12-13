[38;2;216;222;233m{pkgs, ...}: {[0m
[38;2;216;222;233m  home.packages = with pkgs; [[0m
[38;2;216;222;233m    podman[0m
[38;2;216;222;233m    podman-compose[0m
[38;2;216;222;233m  ];[0m

[38;2;216;222;233m  programs.zsh.shellAliases.docker = "podman";[0m
[38;2;216;222;233m}[0m
