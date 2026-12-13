{pkgs, ...}: {
  system.stateVersion = "26.05";

  environment.systemPackages = [pkgs.bubblewrap];

  # Rootless, daemonless: no root-equivalent docker group.
  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # `docker` -> podman
    defaultNetwork.settings.dns_enabled = true;
  };

  # Docker-API socket for compose/IDE tooling (per-user, socket-activated).
  systemd.user.sockets.podman.wantedBy = ["sockets.target"];
  environment.sessionVariables.DOCKER_HOST = "unix://$XDG_RUNTIME_DIR/podman/podman.sock";

  programs = {
    nh.enable = true;
    dconf.enable = true;
    neovim.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        openssl
        alsa-lib
      ];
    };
  };
}
