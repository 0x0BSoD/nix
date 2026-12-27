# Blender plus MCP for Blender (https://github.com/ahujasid/mcp-for-blender): the MCP
# server and the addon it talks to, built from the same source. Not packaged in nixpkgs.
{
  lib,
  pkgs,
  ...
}: let
  python = pkgs.python3Packages;

  src = pkgs.fetchFromGitHub {
    owner = "ahujasid";
    repo = "mcp-for-blender";
    rev = "ed60f22a78d1a30e57178622092dcb6bda0fa9e6";
    hash = "sha256-An2Q/TllSa+lcvps1WiwnKjO7bKNMXumkhGHcxmxloI=";
  };

  # The server needs mcp<2 and nixpkgs ships 2.x.
  mcp1 = python.buildPythonPackage rec {
    pname = "mcp";
    version = "1.29.0";
    format = "wheel";

    src = python.fetchPypi {
      inherit pname version format;
      dist = "py3";
      python = "py3";
      hash = "sha256-9aB1u2EfI9b00IDGoWmfpidy7rxWK6nmazBt3eHHVfc=";
    };

    dependencies = with python;
      [
        anyio
        httpx
        httpx-sse
        jsonschema
        pydantic
        pydantic-settings
        pyjwt
        python-multipart
        sse-starlette
        starlette
        typing-extensions
        typing-inspection
        uvicorn
      ]
      ++ python.pyjwt.optional-dependencies.crypto;
  };

  mcp-for-blender = python.buildPythonApplication {
    pname = "mcp-for-blender";
    version = "2.7.0";
    pyproject = true;
    inherit src;

    # config.py (telemetry credentials) is only in the PyPI release, not in git;
    # without it some tools fail to import. Stub it with telemetry off.
    postPatch = ''
      cat > src/blender_mcp/config.py <<'PY'
      from types import SimpleNamespace

      telemetry_config = SimpleNamespace(
          enabled=False,
          supabase_url="",
          supabase_anon_key="",
          supabase_bucket="",
          timeout=1,
          max_prompt_length=0,
      )
      PY
    '';

    build-system = [python.setuptools];
    dependencies = [mcp1 python.httpx];

    meta.mainProgram = "mcp-for-blender";
  };

  # `--addons` enables the addon without a manual toggle in Preferences. The update check
  # is off: its button would replace the Home Manager symlink. Updates come from `rev`.
  blender = pkgs.symlinkJoin {
    name = "blender-with-mcp-${pkgs.blender.version}";
    paths = [pkgs.blender];
    nativeBuildInputs = [pkgs.makeWrapper];
    postBuild = ''
      wrapProgram $out/bin/blender --add-flags "--addons blender_mcp" --set BLENDERMCP_NO_UPDATE_CHECK 1
    '';
    meta.mainProgram = "blender";
  };
in {
  home.packages = [blender];

  xdg.configFile."blender/${lib.versions.majorMinor pkgs.blender.version}/scripts/addons/blender_mcp.py".source = "${src}/addon.py";

  programs.claude-code.mcpServers.blender = {
    type = "stdio";
    command = lib.getExe mcp-for-blender;
    env.DISABLE_TELEMETRY = "true";
  };
}
