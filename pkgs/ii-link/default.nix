{
  lib,
  rustPlatform,
  dotfiles,
}:

let
  src = "${dotfiles}/dots/.config/quickshell/ii/scripts/iiLink/ii_link_src";
in
rustPlatform.buildRustPackage {
  pname = "ii_link";
  version = "0.1.0";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
  };

  meta = with lib; {
    description = "TLS WebSocket companion bridge for the Quickshell ii shell";
    platforms = platforms.linux;
    mainProgram = "ii_link";
  };
}
