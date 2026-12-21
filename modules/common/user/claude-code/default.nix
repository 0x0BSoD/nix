{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: let
  claude = inputs.claude.packages.${pkgs.stdenv.hostPlatform.system};
in {
  imports = [
    ./grafana-mcp.nix
    # Using on pause
    # ./hindsight.nix
    ./kubernetes-mcp.nix
    ./plugins.nix
    ./statusline.nix
    ./theme.nix
    ./tmux.nix
  ];

  programs.claude-code = {
    enable = true;
    package = claude.claude-code;
    settings = {
      env = {
        CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS = "1";
        OBSIDIAN_VAULT_PATH = "${config.home.homeDirectory}/Documents/Obsidian/AIBrain";
      };
      teammateMode = "auto";
      tui = "fullscreen";
    };
  };

  home.packages = lib.optional pkgs.stdenv.hostPlatform.isDarwin claude.claude-desktop;
}
