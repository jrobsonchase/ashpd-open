{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    fenix.url = "github:nix-community/fenix";
    crate2nix = {
      url = "github:nix-community/crate2nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } (
      { ... }:
      {
        imports = [
          ./nix/overlays.nix
        ];
        overlays = [ inputs.fenix.overlays.default ];
        systems = [
          "x86_64-linux"
          "aarch64-linux"
          "x86_64-darwin"
          "aarch64-darwin"
        ];
        perSystem =
          { config, pkgs, ... }:
          let
            toolchain =
              with pkgs.fenix;
              combine [
                (complete.withComponents [
                  "cargo"
                  "clippy"
                  "rust-src"
                  "rustc"
                  "rustfmt"
                ])
              ];
          in
          {
            legacyPackages = pkgs;
            devShells.default =
              with pkgs;
              mkShell {
                buildInputs = [
                  pkg-config
                ];
                packages = [
                  rust-analyzer-nightly
                  toolchain
                ];
              };
          };
      }
    );
}
