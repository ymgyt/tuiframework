# List development commands.
[group("dev")]
default:
    @just --list

# Format all Rust sources.
[group("dev")]
fmt:
    cargo fmt --all

# Run the example on a directory.
[group("dev")]
run directory=".":
    cargo run --locked --example files -- {{quote(directory)}}

# Run the checks used in CI.
[group("check")]
check *flags:
    nix flake check --print-build-logs {{flags}}

[group("check")]
fmt-check:
    cargo fmt --all --check

[group("check")]
lint:
    cargo clippy --locked --all-targets --all-features -- -D warnings

[group("check")]
test:
    cargo test --locked --all-features

[group("check")]
doc:
    RUSTDOCFLAGS="-D warnings" cargo doc --locked --all-features --no-deps

# Preview unreleased changes or select a release with git-cliff arguments.
[group("release")]
[positional-arguments]
changelog *args="--unreleased":
    git cliff --strip all "$@"

# cargo-release also invokes hooks during a dry run.
[private]
release-changelog version:
    if [ "$DRY_RUN" = false ]; then git cliff --tag "v{{version}}" --output CHANGELOG.md; fi

# Preview a release with `just release patch`. Add `--execute` to commit, tag, and push.
[group("release")]
[positional-arguments]
release level *options:
    cargo release "$@"

# Build and verify the package that would be uploaded to crates.io.
[group("release")]
publish-dry-run:
    cargo publish --locked --registry crates-io --dry-run

# Publish to crates.io using CARGO_REGISTRY_TOKEN.
[group("release")]
publish:
    cargo publish --locked --registry crates-io
