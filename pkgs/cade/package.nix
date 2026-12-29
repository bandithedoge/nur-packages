{
  fetchFromGitHub,
  lib,
  nix-update-script,
  rustPlatform,

  pkg-config,
  sqlite,
}:
rustPlatform.buildRustPackage {
  pname = "cade";
  version = "0.1.3-unstable-2026-12-29";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "cade";
    rev = "95ff8ddec24ddcab1f390ddbd855b0be267b6636";
    hash = "sha256-67hSKwANfEotFOTl3FLE88y6vBIT9AFq2qXV1mwdk4Q=";
  };

  cargoHash = "sha256-2mtL5MRDpuNz1y4AiClzM6UQKt/oa/hZQQlnl683z6k=";

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ sqlite ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version"
      "branch"
    ];
  };

  meta = {
    description = "Intelligent, cascading environment manager";
    homepage = "https://github.com/manic-systems/cade";
    license = lib.licenses.eupl12;
    platforms = lib.platforms.unix;
    mainProgram = "cade";
    maintainers = [ lib.maintainers.bandithedoge ];
  };
}
