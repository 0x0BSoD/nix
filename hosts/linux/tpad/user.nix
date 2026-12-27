{
  self,
  pkgs,
  inputs,
  primaryUser,
  ...
}: let
  appsPath = "${self}/modules/common/user";
  linuxPath = "${self}/modules/linux/user";
in {
  home-manager.users."${primaryUser}" = {
    programs.home-manager.enable = true;

    home = {
      stateVersion = "26.05";
      username = primaryUser;
      homeDirectory = "/home/${primaryUser}";
      sessionPath = [
        "$HOME/go/bin"
        "$HOME/.local/bin"
      ];
    };

    imports = [
      inputs.zen-browser.homeModules.beta
      inputs.spicetify-nix.homeManagerModules.spicetify
      inputs.nixvim.homeModules.nixvim

      "${appsPath}/git/git.home.nix"

      ./kanshi.nix

      "${appsPath}/develop"
      "${appsPath}/kubernetes"
      "${appsPath}/kolombo.nix"

      "${appsPath}/bat.nix"
      "${appsPath}/bitwarden.nix"
      "${appsPath}/btop.nix"
      "${appsPath}/chatgpt.nix"
      "${appsPath}/claude-code"
      "${appsPath}/delta.nix"
      "${appsPath}/neovim.nix"
      "${appsPath}/rex"
      "${appsPath}/obsidian.nix"
      "${appsPath}/telegram.nix"
      "${appsPath}/ghostty"
      "${appsPath}/shell"

      "${appsPath}/zen-browser.nix"
      "${appsPath}/spicetify.nix"

      "${linuxPath}/appearance.nix"
      "${linuxPath}/blender.nix"
      "${linuxPath}/godot.nix"
      "${linuxPath}/hyprland"
      "${linuxPath}/nemo.nix"
      "${linuxPath}/other.nix"
      "${linuxPath}/waypaper.nix"

      "${appsPath}/session-vars.nix"
      "${linuxPath}/scripts"
    ];
  };

  users.users."${primaryUser}" = {
    isNormalUser = true;
    name = primaryUser;
    description = "Aleksandr Simonov";
    extraGroups = [
      "adbusers"
      "audio"
      "disk"
      "input"
      "kvm"
      "libvirtd"
      "lp"
      "networkmanager"
      "scanner"
      "video"
      "wheel"
      "wireshark"
    ];
    shell = pkgs.zsh;
    ignoreShellProgramCheck = true;
  };
  nix.settings.allowed-users = [primaryUser];
}
