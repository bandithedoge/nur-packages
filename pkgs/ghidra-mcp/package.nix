{
  fetchFromGitHub,
  lib,
  nix-update-script,

  ghidra,
  makeWrapper,
  python3Packages,
  symlinkJoin,
}:
let
  version = "7.3.0-unstable-2026-12-29";

  src = fetchFromGitHub {
    owner = "bethington";
    repo = "ghidra-mcp";
    rev = "0f56d547f0058179055445535040fda647be23cb";
    fetchSubmodules = false;
    sha256 = "sha256-kimsa9GOH56OBEco/sene6FYdXIa+EyeUNSPupyVTg4=";
  };
in
symlinkJoin {
  pname = "ghidra-mcp";
  inherit version src;
  paths = [
    (python3Packages.buildPythonApplication {
      pname = "ghidra-mcp-bridge";
      inherit version src;

      pyproject = true;

      build-system = with python3Packages; [ hatchling ];

      dependencies = with python3Packages; [
        mcp
      ];
    })

    (ghidra.buildGhidraExtension {
      pname = "ghidra-mcp-unwrapped";
      inherit version src;

      nativeBuildInputs = [ makeWrapper ];

      installPhase = ''
        runHook preInstall

        mkdir -p $out/{lib/Ghidra/Extensions,bin}
        unzip -d $out/lib/Ghidra/Extensions build/distributions/*.zip

        runHook postInstall
      '';
    })
  ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version"
      "branch"
    ];
  };

  meta = {
    description = "Production-ready Model Context Protocol (MCP) server that bridges Ghidra's powerful reverse engineering capabilities with modern AI tools and automation frameworks";
    homepage = "https://github.com/bethington/ghidra-mcp";
    license = lib.licenses.asl20;
    inherit (ghidra.meta) platforms;
    mainProgram = "bridge-mcp-ghidra";
    maintainers = [ lib.maintainers.bandithedoge ];
  };
}
