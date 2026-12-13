# Work-only Claude Code plugins: private marketplace and its enabled plugins.
# Kept out of shared modules so personal hosts don't need access to it.
{
  # Private marketplace over SSH; bump `rev` to update.
  programs.claude-code.marketplaces.agents-marketplace = builtins.fetchGit {
    url = "git@git.exness.io:platform-private/agents-marketplace.git";
    rev = "bf4f15dc88ea2b2b7dfadaf0001ac547da2fae06";
  };

  programs.claude-code.settings.enabledPlugins = {
    "k8s-decommission@agents-marketplace" = true;
    "capi-cluster@agents-marketplace" = true;
    "k8s-hosts@agents-marketplace" = true;
    "lb-dns@agents-marketplace" = true;
    "lb-mr@agents-marketplace" = true;
    "redis@agents-marketplace" = true;
  };
}
