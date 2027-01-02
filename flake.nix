{
  description = "Development shell for tuiframework";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    crane.url = "github:ipetkov/crane/v0.25.0";
    just-modules = {
      url = "github:ymgyt/just-modules";
      flake = false;
    };
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      flake-utils,
      crane,
      just-modules,
      rust-overlay,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ (import rust-overlay) ];
        };
        toolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
        craneLib = (crane.mkLib pkgs).overrideToolchain toolchain;
        tuiframework = pkgs.callPackage ./etc/nix/crane.nix {
          inherit craneLib;
          src = ./.;
        };
      in
      {
        inherit (tuiframework) checks;

        devShells.default = pkgs.mkShell {
          JUST_MODULES = "${just-modules}";
          packages = [
            toolchain
            pkgs.cargo-release
            pkgs.git-cliff
            pkgs.just
            pkgs.nushell
          ];
        };
        formatter = pkgs.nixfmt;
      }
    );
}
