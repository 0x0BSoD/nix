# Third-party Claude Code plugins, pinned and loaded via `--plugin-dir` (no `/plugin install` needed).
# Their hooks call `node` from PATH (provided by the develop module).
{pkgs, ...}: {
  # Private marketplace over SSH; bump `rev` to update.
  # programs.claude-code.marketplaces.agents-marketplace = builtins.fetchGit {
  #   url = "git@git.exness.io:platform-private/agents-marketplace.git";
  #   rev = "bf4f15dc88ea2b2b7dfadaf0001ac547da2fae06";
  # };

  programs.claude-code.plugins = {
    # Ponytail: "lazy senior dev" mode — minimal code, YAGNI, stdlib first.
    ponytail = pkgs.fetchFromGitHub {
      owner = "DietrichGebert";
      repo = "ponytail";
      rev = "96608e078b2d5ea607c5c3b8b5a54d1c1fba6846"; # v5.3.3
      hash = "sha256-PhPtZbeX2wBp19GtWRy+fV93+fFYZe5S487eXPDl/us=";
    };
    # Caveman: terse caveman-speak output to cut tokens.
    caveman = pkgs.fetchFromGitHub {
      owner = "JuliusBrussee";
      repo = "caveman";
      rev = "35c0b3066f039a5e49f07faec2585270da15e37f"; # v5.1.0
      hash = "sha256-T985t1rbKbHstrs1xBmtq82B/BQuDJfwtVyd2DZpQDA=";
    };
    # diagram-design: diagrams as self-contained HTML/SVG.
    diagram-design = pkgs.fetchFromGitHub {
      owner = "cathrynlavery";
      repo = "diagram-design";
      rev = "8007a1d6b5c758f6c7eeb41e2aa0950e969bc0f9"; # v2.6.186
      hash = "sha256-BMxDY3rRz1JVJp7jcy4DshK5M5XtCIiPJuUG1Q1DSq4=";
    };
  };
}
