# from https://git.allpurposem.at/mat/gooey/src/commit/bc9eb24ee9315d5e7875adb06c15000fb15f0b0f/nix/packages/soloud/default.nix
{
  lib,
  stdenv,
  miniaudio,
  cmake,
  pkg-config,
  fetchgit,
}: let
  commit = "3b7eec82fcdbb0fb436862c402c37770b0604cd0";
in
  stdenv.mkDerivation (finalAttrs: {
    pname = "soloud";
    version = "latest-${commit}";

    # TODO replace with higher level fetcher
    src = fetchgit {
      url = "https://git.allpurposem.at/mat/SoLoud-CMake";
      rev = commit;
      hash = "sha256-VDNOCCGACnjgdiEHseXen/VATUZ3g42SEiD4Eplq+X4=";
    };

    nativeBuildInputs = [
      cmake
      pkg-config
    ];

    buildInputs = [miniaudio];
    buildPhase = ''
      make -j $NIX_BUILD_CORES
    '';

    cmakeFlags = [
      (lib.cmakeBool "SOLOUD_BACKEND_NULL" false)
      (lib.cmakeBool "SOLOUD_BACKEND_MINIAUDIO" true)
    ];

    meta = {
      description = " Free, easy, portable audio engine for games";
      homepage = "https://soloud-audio.com";
      license = lib.licenses.zlib;
      # maintainers = with lib.maintainers; [none lol];
      platforms = lib.platforms.unix;
      pkgConfigModules = ["soloud"];
    };
  })
