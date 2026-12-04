{ lib, pkgs }:

with pkgs;
stdenv.mkDerivation rec {
  pname = "Rex";
  version = "latest";

  buildInputs = [ undmg ];
  sourceRoot = ".";

  # The app bundle ships prebuilt, signed Mach-O binaries plus non-object
  # resources (.ttf, Info.plist, _CodeSignature/*). Nix's default fixup
  # (strip, etc.) crashes on those, so skip it.
  dontFixup = true;

  installPhase = ''
    mkdir -p "$out/Applications"
    cp -r Rex.app "$out/Applications/Rex.app"
  '';

  src = fetchurl {
    name = "Rex-${version}.dmg";
    url =
      "https://blob.superlogical.com/download/rex-app/stable/latest.dmg";
    sha256 = "sha256-bDkZ7sG1zKglqY/LvMSTadlmOuCRzz7IHbShTUCkbb0=";
  };

  meta = with lib; {
    description = "The magical, modern terminal";
    homepage = "https://www.superlogical.com/rex";
    platforms = platforms.darwin;
  };
}
