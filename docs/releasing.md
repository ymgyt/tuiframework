# Releasing tuiframework

Inside `nix develop`, preview unreleased changes and generate `CHANGELOG.md` for the next version.
For example, to prepare 0.3.0, run

```sh
just changelog
just changelog 0.3.0
git diff -- CHANGELOG.md
```

Review the entire diff. The generator rewrites the file, including past releases.
Edit the changelog as needed. Preview the GitHub Release notes and commit the changelog before running `just release`.

```sh
just release-notes v0.3.0
git commit -m "docs: prepare changelog for v0.3.0" -- CHANGELOG.md
just release 0.3.0
```

After checking the preview, run `just release 0.3.0 --execute` to commit the version bump and push the release commit and tag.

`just publish --dry-run` verifies the package locally without uploading it.

Pushing a release tag triggers CD independently of CI. After publishing to crates.io, CD creates a GitHub Release from the matching section of `CHANGELOG.md`.
See the [CD workflow](../.github/workflows/cd.yaml).

Trusted Publishing is enabled for this crate.
