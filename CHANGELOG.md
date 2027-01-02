# Changelog

## Unreleased

### Breaking changes

- Replace Components with Application and rename the components builder method, accessors and fields to application. ([25d93015](https://github.com/ymgyt/tuiframework/commit/25d93015dcca7386cf64db851e26b99dc0e9f2b5))
- Restrict access to TestScreen.application to the crate ([1b31eaa2](https://github.com/ymgyt/tuiframework/commit/1b31eaa2f8de3459d70c57547297994a6cbbfd6a))

## v0.2.0 - 2026-12-29

### Breaking changes

- Let Terminal own stdout and terminal restoration ([725683a5](https://github.com/ymgyt/tuiframework/commit/725683a5f11c4477ab8b2d9f60a20972832c309d))
- Compose terminal screens with overlays, stacks and switches ([f3b10f2e](https://github.com/ymgyt/tuiframework/commit/f3b10f2eb1f7a48f5d9febbcb6d7074facb45518))

## v0.1.0 - 2026-11-26

### Breaking changes

- Replace Application and Components with EventLoop and Ui. Initialize fullscreen output with a borrowed TerminalDevice and opt in to process-wide panic recovery at the application entry point. ([afe88192](https://github.com/ymgyt/tuiframework/commit/afe88192f84c6a8e61cc34791c51edcf6d11857e))

### Features

- Add a typed application loop for Ratatui ([cbd8b404](https://github.com/ymgyt/tuiframework/commit/cbd8b404e7c2e88e5d1119b4e19954799aa374b8))
- Support application themes and keymaps through a typed builder ([4be282d6](https://github.com/ymgyt/tuiframework/commit/4be282d62e7c88e9ac17007f4c8396f689f54f05))
- Expose Ratatui rendered line information ([8f09ad14](https://github.com/ymgyt/tuiframework/commit/8f09ad140a63c99972238b34d017783bbf523aea))

### Fixes

- Normalize shifted text and backtab input ([61241295](https://github.com/ymgyt/tuiframework/commit/61241295890bf9a93aa4553afe0f6bf6996ba107))
