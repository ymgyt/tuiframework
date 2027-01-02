{
  craneLib,
  src,
}:
let
  commonArgs = {
    src = craneLib.cleanCargoSource src;
    strictDeps = true;
    CARGO_PROFILE = "dev";
    cargoExtraArgs = "--locked --all-features";
  };

  checkArgs = commonArgs // {
    cargoArtifacts = craneLib.buildDepsOnly (
      commonArgs
      // {
        # Only the dependency build uses stubs that leave dependencies unused.
        env.CARGO_BUILD_WARNINGS = "allow";
      }
    );
    doInstallCargoArtifacts = false;
  };
in
{
  checks = {
    fmt = craneLib.cargoFmt {
      inherit (commonArgs) src;
      cargoExtraArgs = "--all";
    };
    clippy = craneLib.cargoClippy (
      checkArgs
      // {
        cargoClippyExtraArgs = "--all-targets -- -D warnings";
      }
    );
    test = craneLib.cargoTest checkArgs;
    doc = craneLib.cargoDoc (
      checkArgs
      // {
        RUSTDOCFLAGS = "-D warnings";
      }
    );
  };
}
