# NimLaunch Configuration

Personal configuration for my custom application launcher, [NimLaunch](https://github.com/Vyrnexis/NimLaunch), managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Features

- One-third vertical placement (through the Wayland layer shell) with a ten-item
  result window.
- JetBrains Mono Nerd Font and selectable color themes.
- Kitty integration for interactive terminal commands.
- Filter groups for cheatsheets, documentation, projects, scripts, screenshots,
  and system actions.
- Pass-through service inspection with `systemctl` and `journalctl`.
- Direct web-search and calculator prefixes.
- Self-contained script plugins that can be copied, shared, and registered in
  the launcher configuration.

## Commands

| Input | Action |
|-------|--------|
| `:` | List every command |
| `:st` | Launch an installed Steam game |
| `:wifi` | Connect to a Wi-Fi network |
| `:bt` | Toggle Bluetooth, connect or disconnect a paired device |
| `:au` | Choose the default audio output |
| `:cb` | Restore an entry from the clipboard history |
| `:m [expr]` | Calculator; Enter works it out, Enter again copies it |
| `:win` | Switch to an open window |
| `:kill` | End or force quit a program, after asking |
| `:ssh [host]` | Connect to a host from `~/.ssh/config`, or any other |
| `:sys` | Lock, suspend, log out, reboot, or shut down; the last three ask first |
| `:ss` | Region or monitor screenshot with Spectacle |
| `:p` | Open a project folder |
| `:d` | Open Nim, Go, Python, or Free Pascal documentation |
| `:ch` | Open a Helix, Kitty, or Neovim cheatsheet |
| `:svc <unit>` | Inspect a systemd service |
| `:g`, `:w`, `:y` | Search Google, Wikipedia, or YouTube |
| `:gh`, `:aw`, `:aur`, `:man` | Search GitHub, Arch Wiki, the AUR, or man pages |

Groups filter as you type: `:sys reb` leaves only Reboot. Labels are also found
without a prefix: `reboot` in the normal search.

## Structure

```
nimlaunch/.config/nimlaunch/
├── nimlaunch.toml    # Main layout, colors, and shortcut configuration
└── scripts/
    ├── README.md     # Plugin interface and authoring guide
    └── *.sh          # Optional dmenu-style integration plugins
```

## Prerequisites

| Tool | Install | Used for |
|------|---------|----------|
| `nimlaunch` 0.15+ (`--input`) | `nimlaunch-bin` from the AUR, or build from source | The application launcher |
| `kitty` | Package manager | Interactive terminal actions |
| `JetBrainsMono Nerd Font` | [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts) | Launcher text |

Each script checks its own requirements and reports missing commands: `steam`,
`nmcli`, `bluetoothctl`, `wpctl`, `ssh`, `busctl` and `jq` (windows), and `qdbus6`
for KDE Klipper (clipboard). Screenshots use Spectacle, and the session actions
work in KDE (through `org.kde.Shutdown`, so Plasma saves the session) and nimdow-wl.

The `:t` theme selector stores the chosen theme in `~/.local/state/nimlaunch`, so it
does not modify this tracked file.

## Installation

```bash
cd ~/dotfiles
stow nimlaunch
```

See [scripts/README.md](scripts/README.md) to create, register, and share a
plugin.
