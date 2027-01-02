use crossterm::event::Event as TerminalEvent;
use ratatui::{Frame, layout::Rect};

use crate::{Application, TerminalFocus, keymap::LayerStack, overlay::DisplayChange};

/// An addressable part of the application. Hidden components can still receive events.
pub trait Component<A: Application> {
    fn render(&self, frame: &mut Frame<'_>, cx: &A::RenderContext<'_>);
    fn key_layers(&self) -> &[A::Layer] {
        &[]
    }
    fn mask_lower_layers(&self, _layers: &mut LayerStack<A::Layer, A::Id>) {}
    fn update_keymap(&mut self, _keymap: &mut A::Keymap) {}
    fn apply_command(&mut self, _command: A::Command, _effects: &mut Effects<A>) {}
    fn subscribes(&self, _event: &A::Event) -> bool {
        false
    }
    fn apply_event(&mut self, _event: &A::Event, _effects: &mut Effects<A>) {}
    /// Observes accepted terminal input. Only the frontmost component receives `frontmost = true`.
    fn on_input(&mut self, _input: &TerminalEvent, _frontmost: bool, _effects: &mut Effects<A>) {}
    fn is_busy(&self) -> bool {
        false
    }
    fn tick(&mut self) {}
}

/// Shared input to the application's per-frame render context.
pub struct RenderInputs<'a, A: Application> {
    pub application: &'a A,
    pub area: Rect,
    pub focus: TerminalFocus,
    pub keymap: &'a A::Keymap,
    pub layers: &'a LayerStack<A::Layer, A::Id>,
}

/// Effects available at startup and to embedding applications.
pub struct ApplicationEffects<A: Application> {
    pub(crate) events: Vec<A::Event>,
    pub(crate) operations: Vec<A::Operation>,
    pub(crate) quit: bool,
}

impl<A: Application> Default for ApplicationEffects<A> {
    fn default() -> Self {
        Self {
            events: Vec::new(),
            operations: Vec::new(),
            quit: false,
        }
    }
}

impl<A: Application> ApplicationEffects<A> {
    pub fn emit(&mut self, event: A::Event) {
        self.events.push(event);
    }
    pub fn operation(&mut self, operation: A::Operation) {
        self.operations.push(operation);
    }
    pub fn quit(&mut self) {
        self.quit = true;
    }
}

/// Effects of one component's input, command or event handler.
/// Display changes act on the component that issued them and are applied when its handler returns.
/// Published facts then reach subscribers in registration order, including hidden ones.
/// Nested facts complete before the next subscriber receives the parent fact. The driver
/// receives the accumulated external operations after the transition finishes.
pub struct Effects<A: Application> {
    pub(crate) app: ApplicationEffects<A>,
    pub(crate) display: Vec<DisplayChange<A>>,
}

impl<A: Application> Default for Effects<A> {
    fn default() -> Self {
        Self {
            app: ApplicationEffects::default(),
            display: Vec::new(),
        }
    }
}

impl<A: Application> Effects<A> {
    pub fn open(&mut self, overlay: A::OverlayId) {
        self.display.push(DisplayChange::Open(overlay));
    }
    pub fn push(&mut self, stack: A::StackId) {
        self.display.push(DisplayChange::Push(stack));
    }
    pub fn close(&mut self) {
        self.display.push(DisplayChange::Close);
    }
    pub fn emit(&mut self, event: A::Event) {
        self.app.emit(event);
    }
    pub fn operation(&mut self, operation: A::Operation) {
        self.app.operation(operation);
    }
    pub fn operations(&mut self, operations: impl IntoIterator<Item = A::Operation>) {
        self.app.operations.extend(operations);
    }
    pub fn quit(&mut self) {
        self.app.quit();
    }
}
