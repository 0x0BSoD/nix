# Third-party Claude Code plugins, pinned and loaded via `--plugin-dir` (no `/plugin install` needed).
# Their hooks call `node` from PATH (provided by the develop module).
{pkgs, ...}: {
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
    # unslop: turns AI-looking UI into a designed interface.
    unslop = pkgs.fetchFromGitHub {
      owner = "heydamir";
      repo = "unslop";
      rev = "896748a3220f50b16070b065941d9abba9e9b4f3";
      hash = "sha256-lRcFp2BYLjgsWBxcAIzmUHvg2vxhzg7zX4iJonupQug=";
    };
    # obsidian-second-brain: Obsidian vault as a second brain.
    obsidian-second-brain = pkgs.fetchFromGitHub {
      owner = "eugeniughelbur";
      repo = "obsidian-second-brain";
      rev = "f8245927800bf91eaa55575739ba33edd738083c";
      hash = "sha256-3wMZrK6iIxHtkDzgY+W7vzaev5wLQ+I9YG75wSLA118=";
    };
    # i-have-adhd: ADHD-friendly output shaping.
    i-have-adhd = pkgs.fetchFromGitHub {
      owner = "ayghri";
      repo = "i-have-adhd";
      rev = "8347fdd7968f65f25748708f3baa59626b42dce5"; # v0.5.0
      hash = "sha256-ptb/D+74lo0JKse+QCCSVxWzhlqYbqY71lbrulchvNM=";
    };
  };
}
