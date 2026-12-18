{
  fetchFromGitHub,
  lib,
  nix-update-script,
  rustPlatform,

  aws-lc,
  perl,
  pkg-config,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "maki";
  version = "0.8.0";
  src = fetchFromGitHub {
    owner = "tontinton";
    repo = "maki";
    rev = "v${finalAttrs.version}";
    hash = "sha256-pW+3MN25u4POYoRs+xn5ntluqVm4rMExpHZtnQ74qu8=";
  };

  cargoHash = "sha256-GOBb9GM3qN0TdIKrj4cMLL2v9Te+uL0gm1Osmbmq8c4=";

  nativeBuildInputs = [
    perl
    pkg-config
  ];

  buildInputs = [
    aws-lc
  ];

  passthru.updateScript = nix-update-script { };

  checkFlags = [ "--skip=cmd::tui::tests" ];

  meta = {
    description = "Efficient AI coding agent extendable by neovim-like Lua plugins";
    homepage = "https://maki.sh";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    mainProgram = "maki";
    maintainers = [ lib.maintainers.bandithedoge ];
  };
})
