# Godot engine plus its MCP server (https://github.com/Coding-Solo/godot-mcp).
{
  lib,
  pkgs,
  ...
}: {
  home.packages = [pkgs.godot];

  programs.claude-code.mcpServers.godot = {
    type = "stdio";
    command = lib.getExe pkgs.godot-mcp;
    env.GODOT_PATH = lib.getExe pkgs.godot;
  };
}
