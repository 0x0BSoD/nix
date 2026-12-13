{
  lib,
  pkgs,
  ...
}: {
  programs.claude-code.mcpServers.grafana = {
    type = "stdio";
    command = lib.getExe pkgs.mcp-grafana;
    args = ["-t" "stdio" "--disable-write"];
    env = {
      GRAFANA_URL = "\${GRAFANA_URL:-http://localhost:3000}";
      GRAFANA_SERVICE_ACCOUNT_TOKEN = "\${GRAFANA_SERVICE_ACCOUNT_TOKEN:-}";
    };
  };
}
