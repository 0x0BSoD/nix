# Third-party Claude Code plugins, pinned and loaded via `--plugin-dir` (no `/plugin install` needed).
# Their hooks call `node` from PATH (provided by the develop module).
{pkgs, ...}: {
  programs.claude-code.plugins = {
    # Ponytail: "lazy senior dev" mode — minimal code, YAGNI, stdlib first.
    ponytail = pkgs.fetchFromGitHub {
      owner = "DietrichGebert";
      repo = "ponytail";
      rev = "4b36f09c2754e7663f93afe1ee8b79b684e59356"; # v5.4.0
      hash = "sha256-kNRJM+H0I8UQxFu32lFKUZIgwU7jwZzi5vlVH7XzuAg=";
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
      rev = "aadb0331b392a43329d6bae45f5976e22a519a24";
      hash = "sha256-rWbYda9aQUssgVOplubY/MIyKg6yhypVV5dS2iOspgA=";
    };
    # unslop: turns AI-looking UI into a designed interface.
    unslop = pkgs.fetchFromGitHub {
      owner = "heydamir";
      repo = "unslop";
      rev = "7b01aa91a3f0074dadc00d6d4b3d098ab12dcbfd";
      hash = "sha256-onlF8w/G19yL3MmaMkrnzWuy9pwCxE+ydWaqx/1LbyE=";
    };
    # obsidian-second-brain: Obsidian vault as a second brain.
    obsidian-second-brain = pkgs.fetchFromGitHub {
      owner = "eugeniughelbur";
      repo = "obsidian-second-brain";
      rev = "c90301100650df0bf8f67155c47d9f713194fe6d"; # v0.24.1
      hash = "sha256-9ZFVAuWpjyR5pkXwk8LQS9bE3/0L7PvrzO3dQCoVa+4=";
    };
    # i-have-adhd: ADHD-friendly output shaping.
    i-have-adhd = pkgs.fetchFromGitHub {
      owner = "ayghri";
      repo = "i-have-adhd";
      rev = "8347fdd7968f65f25748708f3baa59626b42dce5"; # v0.5.0
      hash = "sha256-ptb/D+74lo0JKse+QCCSVxWzhlqYbqY71lbrulchvNM=";
    };
    # Elephant-Goldfish Model: draft with deep context, review with fresh eyes.
    elephant-goldfish = pkgs.fetchFromGitHub {
      owner = "google";
      repo = "elephant-goldfish-model";
      rev = "b60338cdfbccfd2783ada25473513f3b2a20ac5f";
      hash = "sha256-z6Ch1zJZyp/Pzbooa3aKnDhPnT3x9Fp58spq8/Mugtk=";
    };
    # claude-code-setup: recommends automations for a repo. One dir of the official marketplace.
    claude-code-setup = pkgs.runCommand "claude-code-setup" {
      src = pkgs.fetchFromGitHub {
        owner = "anthropics";
        repo = "claude-plugins-official";
        rev = "c9308d8f85c0dd11919e9c9620743e5246980241";
        hash = "sha256-URuxIAZKCaFV7MkCvO2aEQgp2JZGwfwFx2S6+on+L1Y=";
      };
    } "cp -r $src/plugins/claude-code-setup $out";
  };
}
