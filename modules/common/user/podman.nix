{pkgs, ...}: {
  home.packages = with pkgs; [
    podman
    podman-compose
  ];

  programs.zsh.shellAliases.docker = "podman";
}
