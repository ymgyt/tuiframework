# Releasing tuiframework

Run these commands inside `nix develop`.

```sh
just changelog
just changelog --unreleased --tag v0.3.0
just release <level> [--execute]
```

`just changelog` previews unreleased changes. Add `--unreleased --tag v0.3.0` to preview the release heading without creating a tag.
`just release` previews the version bump. With `--execute`, it updates `CHANGELOG.md`, commits the release and pushes the tag.

`just publish` verifies the package locally. To test Trusted Publishing as well, run the CD workflow manually. Neither uploads the crate.

When you push a release tag, GitHub Actions runs `nix flake check`, verifies the package, and publishes it to crates.io.
After publication, it creates a GitHub Release with the output of `just changelog --current` at the release tag.
See the [CD workflow](../.github/workflows/cd.yaml).

Trusted Publishing is enabled for this crate.
