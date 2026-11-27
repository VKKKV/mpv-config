{
  lib,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation {
  pname = "mpv-config";
  version = "0-unstable-2026-11-13";

  src = ./.;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/mpv-config
    find . -type f \
      ! -name flake.nix ! -name flake.lock ! -name package.nix \
      -exec install -Dm644 {} "$out/share/mpv-config/{}" \;

    runHook postInstall
  '';

  meta = {
    description = "Kita's mpv configuration";
    homepage = "https://git.k174.dev/k/mpv-config";
    platforms = lib.platforms.all;
  };
}
