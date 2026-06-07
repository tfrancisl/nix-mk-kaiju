{
  lib,
  stdenv,
  miniaudio,
  cmake,
  alsa-lib,
  pkg-config,
  fetchgit,
}:
let
  commit = "e82fd32c1f62183922f08c14c814a02b58db1873";
in
stdenv.mkDerivation (finalAttrs: {
  pname = "soloud";
  version = "latest-${commit}";

  # TODO replace with higher level fetcher
  src = fetchgit {
    url = "https://github.com/jarikomppa/soloud";
    rev = commit;
    hash = "sha256-HZE/fNUGMFC/pzHhcj4k5ygzuCznbZTOCUeInUczvMU=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [ alsa-lib ];

  cmakeFlags = [
    "-S ../contrib/"
    "-DSOLOUD_BACKEND_SDL2=OFF"
    "-DSOLOUD_BACKEND_ALSA=ON"
    "-DSOLOUD_STATIC=ON"
    "-DSOLOUD_C_API=ON"
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
  ];

  meta = {
    description = " Free, easy, portable audio engine for games";
    homepage = "https://soloud-audio.com";
    license = lib.licenses.zlib;
    # maintainers = with lib.maintainers; [none lol];
    platforms = lib.platforms.unix;
    pkgConfigModules = [ "soloud" ];
  };
})
