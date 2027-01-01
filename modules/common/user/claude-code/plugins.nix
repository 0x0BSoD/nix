# Third-party Claude Code plugins, pinned and loaded via `--plugin-dir` (no `/plugin install` needed).
# Their hooks call `node` from PATH (provided by the develop module).
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.programs.claude-code;
in {
  # home-manager wraps each plugin in a directory of symlinks. Claude Code rejects the hook
  # files ponytail's manifest names, as they resolve outside that wrapper. Link the source itself.
  home.file."${cfg.configDir}/skills/ponytail".source = lib.mkForce cfg.plugins.ponytail;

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
      rev = "987b52658a9dd4f1677a9fdd44c26c41d259bda4"; # v2.6.286
      hash = "sha256-5qOpmZ+tnrDzDPMrbtYDFVMCpaithdsUJeuchJpD8Cg=";
    };
    # unslop: turns AI-looking UI into a designed interface.
    unslop = pkgs.fetchFromGitHub {
      owner = "heydamir";
      repo = "unslop";
      rev = "86c7e48a902b3ebab404a79489efdf16ae068773"; # no tags
      hash = "sha256-QXzzfgelQU/rDVDEPJfwhVTEQwwLCs/Bdc04Tjfe3Sk=";
    };
    # obsidian-second-brain: Obsidian vault as a second brain.
    obsidian-second-brain = pkgs.fetchFromGitHub {
      owner = "eugeniughelbur";
      repo = "obsidian-second-brain";
      rev = "25aa4ec41f8a45bc851abdfd6b13072443aa3d16"; # v0.24.2
      hash = "sha256-8MwJZmCmhwCii4xydnip/1ZDmztOr2qiR/Ro8wzk8Kk=";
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
      rev = "95a088f4348798a1e0053d026d27d9b4b81ec613"; # v0.2.0
      hash = "sha256-1aKNiGSUN7Wy3kS+dielXvc8RBr+jOMD320lHbF6PXk=";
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
