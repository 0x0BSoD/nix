import json
import subprocess
from pathlib import Path


root = Path(__file__).resolve().parents[1]
module_dir = root / "modules/common/user/claude-code"

# Return the fetcher arguments without downloading sources or evaluating Home Manager.
sources = json.loads(subprocess.check_output(
    ["nix", "eval", "--impure", "--json", "--expr", """
      let
        pkgs = {
          fetchFromGitHub = args: args // {
            url = "https://codeload.github.com/${args.owner}/${args.repo}/tar.gz/${args.rev}";
            unpack = true;
          };
          fetchurl = args: args;
          stdenvNoCC.mkDerivation = args: builtins.toJSON args.src;
          runCommand = _: args: _: builtins.toJSON args.src;
          nodejs = "";
        };
        lib.getExe = value: value;
        plugins = import ./plugins.nix { inherit pkgs; };
        hindsight = import ./hindsight.nix { inherit lib pkgs; };
      in {
        "plugins.nix" = builtins.attrValues plugins.programs.claude-code.plugins;
        "hindsight.nix" = [ (builtins.fromJSON (
          builtins.head (builtins.match "(.*)/skill" hindsight.programs.claude-code.skills.hindsight-coding-agent)
        )) ];
      }
    """],
    cwd=module_dir,
    text=True,
))

updates = {}
for filename, fetchers in sources.items():
    path = module_dir / filename
    original = updated = path.read_text()
    for source in fetchers:
        if isinstance(source, str):
            source = json.loads(source)
        command = ["nix", "store", "prefetch-file", "--json"]
        if source.get("unpack"):
            command.append("--unpack")
        result = json.loads(subprocess.check_output([*command, source["url"]], text=True))
        old_hash = json.dumps(source["hash"])
        if updated.count(old_hash) != 1:
            raise SystemExit(f"{path}: expected one occurrence of {old_hash}")
        updated = updated.replace(old_hash, json.dumps(result["hash"]), 1)
    if updated != original:
        updates[path] = updated

for path, updated in updates.items():
    path.write_text(updated)
    print(f"Updated {path.relative_to(root)}")
if not updates:
    print("Claude Code source hashes are up to date.")
