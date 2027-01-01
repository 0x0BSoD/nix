# Godot engine plus its MCP server (https://github.com/Coding-Solo/godot-mcp)
# and game-development skills for Claude Code.
{
  lib,
  pkgs,
  ...
}: {
  home.packages = [pkgs.godot];

  programs.claude-code = {
    mcpServers.godot = {
      type = "stdio";
      command = lib.getExe pkgs.godot-mcp;
      env.GODOT_PATH = lib.getExe pkgs.godot;
    };

    # gamedev: router plus Godot, discipline, genre and workflow skills; other engines are
    # left out. The repo is a marketplace without plugin.json, so derive the manifest from
    # its "gamedev" entry. Skills sit flat in skills/ for default discovery: home-manager
    # symlinks the plugin's entries, and Claude Code rejects manifest paths that resolve
    # outside the plugin directory.
    plugins.gamedev = pkgs.runCommand "gamedev" {
      src = pkgs.fetchFromGitHub {
        owner = "gamedev-skills";
        repo = "awesome-gamedev-agent-skills";
        rev = "1963ef1e45628f2e7ade9acf23ef5f2cb09c0c74"; # main, 2026-12-31
        hash = "sha256-aTTJqhzESPpoc9XYoimcwsfqSrL7E+mOfQFKFVbNE5Y=";
      };
      nativeBuildInputs = [pkgs.jq];
    } ''
      mkdir -p $out/.claude-plugin $out/skills
      cp -r $src/LICENSE $src/NOTICE $out/
      cp -r $src/router $src/skills/{godot,disciplines,genres,workflows}/*/ $out/skills/
      jq -e '.plugins[] | select(.name == "gamedev") | {name, description, hooks}' \
        $src/.claude-plugin/marketplace.json > $out/.claude-plugin/plugin.json
    '';
  };
}
