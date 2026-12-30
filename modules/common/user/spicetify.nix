{
  lib,
  pkgs,
  inputs,
  ...
}: let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in {
  programs.spicetify = {
    enable = true;
    # nixpkgs fetches the Darwin dmg from web.archive.org, which answers 429.
    # The direct URL is mutable: on a hash mismatch, update version and hash.
    # Drop this override once nixpkgs has a working source.
    spotifyPackage = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (pkgs.spotify.overrideAttrs {
      version = "1.3.14.3042";
      src = pkgs.fetchurl {
        url = "https://download.scdn.co/SpotifyARM64.dmg";
        hash = "sha256-wQxHrI8XAaA3W2ogIptM2uVkZ9hnR3cau7UyWh0mhPI=";
      };
    });
    theme = spicePkgs.themes.catppuccin;
    colorScheme = "frappe";
    enabledExtensions = with spicePkgs.extensions; [
      fullAppDisplay
      shuffle
      hidePodcasts
      history
    ];
  };
}
