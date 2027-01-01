{
  description = "0x0bsod";

  inputs = {
    # Main =======
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # OSX =======
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ## Homebrew
    nix-homebrew = {
      url = "github:zhaofengli-wip/nix-homebrew";
      # The pinned core tap uses manifest_sha256, which brew 7.0.11 lacks.
      inputs.brew-src.url = "git+https://github.com/Homebrew/brew?ref=refs/heads/main&rev=cbb28f390db6b51ba7fab5c4a4fdf2d60f889fd6&shallow=1";
    };
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
    homebrew-bundle = {
      url = "github:homebrew/homebrew-bundle";
      flake = false;
    };
    sergioBenitez-osxct = {
      url = "github:SergioBenitez/homebrew-osxct";
      flake = false;
    };
    # Other
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      # Do not override nixvim's pinned nixpkgs; it warns when forced via `follows`.
    };
    codex.url = "github:0x0bsod/codex-flake";
    claude.url = "github:0x0bsod/claude-flake";
    kolombo = {
      url = "github:0x0bsod/kolombo";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    launcher = {
      url = "github:0x0bsod/launcher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    zen-browser.url = "github:0xc000022070/zen-browser-flake/beta";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nix-homebrew,
    ...
  } @ inputs: let
    mkDarwin = primaryUser: modules:
      inputs.nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = {
          inherit self inputs primaryUser;
        };
        modules =
          modules
          ++ [
            home-manager.darwinModules.home-manager
            nix-homebrew.darwinModules.nix-homebrew
          ];
      };

    mkNixos = primaryUser: modules:
      nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit self inputs primaryUser;
        };
        modules =
          modules
          ++ [
            home-manager.nixosModules.home-manager
          ];
      };
  in {
    darwinConfigurations = {
      work = mkDarwin "aleksandr.simonov" [
        ./hosts/darwin/work/configuration.nix
        ./hosts/darwin/work/homebrew.nix
        ./hosts/darwin/work/user.nix
      ];
      home = mkDarwin "alex" [
        ./hosts/darwin/home/configuration.nix
        ./hosts/darwin/home/homebrew.nix
        ./hosts/darwin/home/user.nix
      ];
    };
    nixosConfigurations = {
      tpad = mkNixos "alex" [
        ./hosts/linux/common.nix
        ./hosts/linux/tpad/configuration.nix
        ./hosts/linux/tpad/user.nix
      ];
    };
  };
}
