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
  version = "0.1.3-unstable-2026-12-09";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "cade";
    rev = "e1ecd37caff8c21597e07dc2f59fb9b0515cb385";
    hash = "sha256-0ei1gLUoRoohiAU8n7w9LYVBVTIsc9B0tbwTVA5lHgI=";
  };

  cargoHash = "sha256-xut2OmL0xPkRUOIHYomb/0k433FFJKESbx7W8XTbGn0=";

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
