{
  pkgs,
  lib,
  ...
}: {
  # Desktop app: Linux via nixpkgs, macOS via the homebrew cask (see hosts/darwin/*/homebrew.nix).
  home.packages = lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.bitwarden-desktop;

  # Force-install the Bitwarden extension in Zen.
  programs.zen-browser.policies.ExtensionSettings."{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
    installation_mode = "force_installed";
  };
}
