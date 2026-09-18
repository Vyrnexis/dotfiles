# Helix development configuration

An opinionated Helix configuration for software development, built around the
experimental [Steel plugin system][steel-helix]. It provides:

- Catppuccin Mocha, relative line numbers, inlay hints, indent guides, rainbow
  brackets, soft wrapping, autosave, and a development-focused status line.
- Language tooling for Nim, Go, Python, Rust, Pascal, CSS, HTML, TOML, JSON,
  Markdown, and shell scripts.
- File browsing through Helix or [Superfile], Lazygit integration, and custom
  navigation and buffer keybindings.
- [CodeSnap] commands for rendering selections to the clipboard or image files.

## Requirements

Install Git, curl, a C/C++ build toolchain, and GNU Stow through your operating
system. The Steel-enabled Helix fork is built from source with Rust.

### Install Rust

Install Rust with [rustup]:

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Cargo installs executables into `~/.cargo/bin`. Add it to your shell's `PATH`
before building Helix.

Fish:

```fish
fish_add_path "$HOME/.cargo/bin"
```

Bash (`~/.bashrc`) or Zsh (`~/.zshrc`):

```sh
export PATH="$HOME/.cargo/bin:$PATH"
```

Start a new shell, then confirm that `cargo --version` works. The Helix checkout
pins its required Rust version, which rustup installs automatically when needed.

## Install Steel-enabled Helix

Clone the Steel fork and build its `steel-event-system` branch:

```sh
git clone --branch steel-event-system https://github.com/mattwparas/helix.git ~/src/helix-steel
cd ~/src/helix-steel
cargo xtask steel
```

This installs `hx`, `steel`, `steel-language-server`, `cargo-steel-lib`, and the
`forge` package manager into `~/.cargo/bin`.

Helix also needs the checkout's `runtime` directory for themes, queries, and
grammars. Set `HELIX_RUNTIME` in your shell profile:

```sh
export HELIX_RUNTIME="$HOME/src/helix-steel/runtime"
```

For Fish, use:

```fish
set -Ux HELIX_RUNTIME "$HOME/src/helix-steel/runtime"
```

Alternatively, after installing this configuration, create a machine-local
runtime link:

```sh
ln -s "$HOME/src/helix-steel/runtime" "$HOME/.config/helix/runtime"
```

The runtime link is intentionally not tracked because checkout locations differ
between machines.

## Install this configuration

From the root of the dotfiles repository:

```sh
stow --target="$HOME" helix
```

Move or back up an existing `~/.config/helix` first if Stow reports a conflict.
Do not use `stow --adopt` unless you intend to overwrite files in this repository.

The configuration consists of:

- `config.toml`: editor behavior, interface, and keybindings.
- `languages.toml`: language-server, formatter, and grammar overrides.
- `helix.scm`: Steel commands and CodeSnap configuration.
- `init.scm`: required by the current Steel build to register exported commands.

## Install CodeSnap

Install the plugin and its renderer:

```sh
forge pkg install --git https://github.com/Vyrnexis/codesnap.hx.git
cargo install silicon
```

Silicon also needs a clipboard utility. Install `wl-clipboard` for Wayland or
`xclip` for X11 using your system package manager.

CodeSnap provides:

- `:codesnap-menu`
- `:codesnap` to copy a rendered selection
- `:codesnap <path>` to save an image

## Development tools

Language integrations activate when their commands are available on `PATH`.

| Language | Language server | Formatter or checks |
| --- | --- | --- |
| Nim | `nimlsp`, `uwu_colors` | `nimpretty` |
| Go | `gopls`, `uwu_colors` | `gopls` |
| Python | `pylsp`, `uwu_colors` | pylsp plugins |
| Rust | `rust-analyzer`, `uwu_colors` | rust-analyzer and Clippy |
| Pascal | `pasls`, `uwu_colors` | Pascal LSP |
| CSS | `vscode-css-language-server`, `uwu_colors` | language server |
| HTML | `vscode-html-language-server`, `uwu_colors` | language server |
| TOML | `taplo` | Taplo |
| Markdown | `marksman` | none |

Install Rust Analyzer through the pinned Rust toolchain with:

```sh
rustup component add rust-analyzer
```

The optional keybindings for external development tools require:

- `spf` for the `Ctrl-e` Superfile picker.
- `kitty` and `lazygit` for the `Ctrl-g` Lazygit window.

Missing tools do not prevent Helix from starting; their related language or
keybinding will be unavailable.

## Verify the setup

Check the editor and each language you use:

```sh
hx --version
hx --health
hx --health rust
hx --health nim
```

Inside Helix, run `:codesnap-menu` to confirm that Steel commands loaded.

[CodeSnap]: https://github.com/Vyrnexis/codesnap.hx
[rustup]: https://rustup.rs/
[steel-helix]: https://github.com/mattwparas/helix/tree/steel-event-system
[Superfile]: https://github.com/yorukot/superfile
