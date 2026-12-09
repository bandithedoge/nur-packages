{
  buildNpmPackage,
  fetchFromGitHub,
  lib,
  nix-update-script,
  pi-coding-agent,
}:
buildNpmPackage (finalAttrs: {
  pname = "pi-acp";
  version = "0.0.36";
  src = fetchFromGitHub {
    owner = "svkozak";
    repo = "pi-acp";
    rev = "v${finalAttrs.version}";
    hash = "sha256-a/96CITPWY0EablzibxhbD3H4QYusWFBbo1nSz0YZKs=";
  };

  npmDepsHash = "sha256-15pACGGJYxTnlfsfsWmKh7gNx5wHyNSWYNXRIfruthw=";

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "ACP adapter for pi coding agent";
    homepage = "https://github.com/svkozak/pi-acp";
    license = lib.licenses.mit;
    inherit (pi-coding-agent.meta) platforms;
    mainProgram = "pi-acp";
    maintainers = [ lib.maintainers.bandithedoge ];
  };
})
