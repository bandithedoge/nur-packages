{
  lib,
  nix-update-script,
  rustPlatform,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "valafmt";
  version = "0-unstable-2026-12-23";
  src = fetchFromGitHub {
    owner = "Aylur";
    repo = "valafmt";
    rev = "ecf2266adda79aad6e4135aa749cd4751e02ccbe";
    hash = "sha256-tGVfJbNs0aQUYvgXPuX7atP1/3qtOQVmoyZmFmgq1DQ=";
  };

  cargoHash = "sha256-dsPGGxY7KCPPzLtNhJw+JEKVjl2yOsUW5sO/B8WPtIk=";

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version"
      "branch"
    ];
  };

  meta = {
    description = "Opinionated code formatter for Vala";
    homepage = "https://github.com/Aylur/valafmt";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    mainProgram = "valafmt";
    maintainers = [ lib.maintainers.bandithedoge ];
  };
})
