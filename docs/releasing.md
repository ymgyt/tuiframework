# Releasing tuiframework

```sh
just changelog
just release <level> [--execute]
```

`just changelog` previews unreleased changes. With `--execute`, the release commit includes the updated `CHANGELOG.md`.

When you push a release tag, GitHub Actions runs `nix flake check`, verifies the package, and publishes it to crates.io.
See the [CD workflow](../.github/workflows/cd.yaml).

Trusted Publishing is enabled for this crate.
