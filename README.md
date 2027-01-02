# tuiframework

An opinionated pattern for building Ratatui applications.

## What tuiframework provides

- An event loop for input, async work, and rendering
- Layered keymaps for context-dependent bindings
- Overlays and stacks for composing screens
- A driver interface that separates I/O from UI logic

## Putting an app together

Your `App` owns the components. Implement `Application` to give each one an ID
and `Component<App>` to handle commands and render with Ratatui.

```rust
struct App {
    main: MainScreen,
    help: HelpDialog,
}
```

The initial overlay determines which components are visible at startup.
Here the app starts with the help dialog closed.

```rust
let app = App {
    main: MainScreen::new(),
    help: HelpDialog::new(),
};

EventLoop::builder()
    .application(app)
    .overlay(Overlay::new().component(Id::Main))
    .keymap(keymap)
    .driver(driver)
    .terminal(Terminal::init(TerminalOptions::default())?)
    .input(EventStream::new())
    .build()
    .run()
    .await?;
```

[Getting started](docs/getting_started.md) · [File browser example](examples/files/main.rs)
