{
  lib,
  stdenv,
  fetchFromGitHub,
  libxcb,
  libxinerama,
  libxcb-util,
  libxcb-keysyms,
  libxcb-wm,
  versionCheckHook,
  nixosTests,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "bspwm";
  version = "0.9.12";

  strictDeps = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "baskerville";
    repo = "bspwm";
    tag = finalAttrs.version;
    hash = "sha256-sEheWAZgKVDCEipQTtDLNfDSA2oho9zU9gK2d6W6WSU=";
  };

  # Keep reviewed local copies: these open upstream PRs can still be rebased.
  patches = [
    # https://github.com/baskerville/bspwm/pull/1553
    ./0001-emit-node-remove-for-receptacle.patch
    # https://github.com/baskerville/bspwm/pull/1541
    # The local variant restores auto_raise instead of forcing it to true.
    ./0001-do-not-raise-focused-window.patch
    # https://github.com/baskerville/bspwm/pull/1552
    ./0001-fix-presel-feedback-single-monocle.patch
  ];

  buildInputs = [
    libxcb
    libxinerama
    libxcb-util
    libxcb-keysyms
    libxcb-wm
  ];

  makeFlags = [ "PREFIX=$(out)" ];

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.tests = {
    inherit (nixosTests) startx;
  };

  meta = {
    description = "Tiling window manager based on binary space partitioning";
    homepage = "https://github.com/baskerville/bspwm";
    maintainers = with lib.maintainers; [
      meisternu
      ncfavier
    ];
    license = lib.licenses.bsd2;
    platforms = lib.platforms.linux;
  };
})
