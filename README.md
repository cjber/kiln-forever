<p align="center"><img src="https://raw.githubusercontent.com/cjber/kiln-forever/main/addon/KilnForever/media/icon-400.png" width="96" alt=""></p>

<h1 align="center">Kiln Forever</h1>

<p align="center">Your kiln agent sessions, inside WoW: Forever</p>

<p align="center">
See what every Claude, Codex, OpenCode and Pi session is doing from the shared Forever tracker, read and answer them in a window built from Blizzard's own templates, and answer their questions without leaving the game.<br>
<a href="https://github.com/cjber/kiln-forever/actions/workflows/ci.yml"><img src="https://github.com/cjber/kiln-forever/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
<a href="https://github.com/cjber/kiln-forever/releases/latest"><img src="https://img.shields.io/github/v/release/cjber/kiln-forever" alt="Latest release"></a>
<img src="https://img.shields.io/badge/platform-linux%20%2B%20hyprland-475569" alt="Linux with Hyprland">
<img src="https://img.shields.io/badge/wow-forever%2016001-475569" alt="WoW: Forever 16001">
</p>

## Screenshots

![The Kiln Forever window with an Open session selected](docs/screenshots/window.png)

The main window: every session kiln knows about on the left, and the selected session's transcript and message box on the right.

![A Kiln Forever toast reading Needs you, with the session's name](docs/screenshots/toast.png)

The toast that fires when a session finishes or needs you. It waits until combat ends.

These images are generated previews of the Kiln Forever UI.

## Features

- **One list for every agent.** The window shows each session [kiln](https://github.com/cjber/kiln) knows about, grouped
  into Working, Needs you, Open and Done, with its agent, repository and branch.
- **The tracker tells you when to look.** Running sessions sit in the shared Forever tracker column with live timers,
  sessions that need you first. A toast and a sound fire when one finishes or asks for you, and they wait until
  combat ends.
- **Answer without alt-tabbing.** Read the transcript, send a reply, stop a run, start a new session in any directory
  kiln offers, and pick an option on a permission or question menu.
- **Fits the rest of the Forever UI.** The tracker section, settings page and report window are the
  shared ones from [Forever Core](https://github.com/cjber/forever-core), so Kiln Forever stacks and reads like the
  other Forever addons.
- **Nothing to trust but your own machine.** The addon never talks to Blizzard or the network. The bridge talks to
  kiln on `127.0.0.1` with its own paired device token, and everything the game shows on screen is encrypted.

## Install

You need [kiln](https://github.com/cjber/kiln) with its phone server running (`kiln setup`, or `kiln serve --local`)
and `[phone] write = true` in kiln's settings, Node.js 22, `grim`, and WoW: Forever installed through Battle.net.

```sh
gh repo clone cjber/kiln-forever && cd kiln-forever && ./install.sh
```

The installer pairs the bridge with kiln, keeps the addon under `~/.local/share/kiln-forever` and links it into the
game's AddOns folder, so addon managers leave it alone, then starts the `kiln-forever` user service. The first time,
quit and restart the game: the client only finds new addon folders at launch. To update, `git pull` and run
`./install.sh` again, then `/reload`.

Kiln Forever needs [Forever Core](https://www.curseforge.com/wow/addons/forevercore), the shared Forever addon. `kiln-forever install` links it in when it is missing.

## Using it

| Command | What it does |
| --- | --- |
| `/kiln` | Open or close the window. The addon compartment also opens it. |
| `/kiln new` | Start a session: pick an agent and a directory, then write the prompt. |
| `/kiln settings` | Open Settings > AddOns > Kiln Forever: tracker, notices and sounds. |
| `/kiln selftest` | Check each step between the game and kiln, and name the one that fails. |
| `/kiln report` | Open a report with diagnostics, selected so you can copy it into a bug report. |
| `/kiln issue` | Open a ready-made GitHub issue for a bug or a feature request. |
| `/kiln debug [pin \| off \| show]` | Turn the shared debug log on for this session, keep it on, turn it off, or open its latest lines in the report window. |
| `/kiln unlock` | Make the tracker draggable. Right-click its header to detach it from the quests, then drag its grip. |

![The Kiln Forever tracker section under the quests](docs/screenshots/tracker.png)

The tracker section sits in the shared Forever column: sessions that need you first, then those still working with live timers.

On the desktop:

```sh
kiln-forever status         # kiln, the game, the screen link and the addon, one line each
kiln-forever status --log   # the same, with recent log lines
kiln-forever uninstall      # remove the addon, the service and the paired device
```

## How it works

Addons can't open connections or read files, so the addon and the bridge talk through what the game does allow:

| Direction | How |
| --- | --- |
| Game to bridge | A small strip of coloured squares in the top-left corner for about a second after you act. The bridge reads it with `grim`. |
| Bridge to game | Load-on-demand slot addons. The game reads a slot's Lua from disk when it loads, so the bridge writes a fresh snapshot there first. |
| "New data" signal | Large silent sound files. The game re-reads big sounds on every play, so the addon knows when to load the next slot. |

The bridge follows kiln's live session feed, reads transcripts for the session you are viewing and any session that is
waiting on you, and sends your replies, stops and answers through kiln's API. Every frame on the strip is encrypted
and authenticated (ChaCha20 and HMAC-SHA-256), so a stream or recording shows only noise. The details and the client
measurements behind them are in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Limits

- **Approvals and stop need kiln's tmux.** Kiln reads a permission or question menu from the session's pane, so only
  sessions kiln started can be answered or stopped. Other sessions show kiln's reason and stay read-only.
- **Replies wait for a turn to end.** A message to a busy Claude or Codex session is delivered once it is idle, and
  arrives with kiln's `[kiln message from phone:kiln-forever]` header. While it waits, the transcript shows it with a
  dim `Queued` label and the header says why.
- **Updates have a budget.** The game loads each slot once per session, 1,200 by default, which lasts many hours.
  When the tracker says live updates are paused, `/reload`.

## Requirements

- Linux with Hyprland and `grim`.
- [kiln](https://github.com/cjber/kiln) with its phone server running.
- World of Warcraft: Forever (interface 16001) through Battle.net under Wine.
- Node.js 22 or newer, with no npm dependencies.
- Game sound on: the addon falls back to slower polling without it.

## Credits

Kiln Forever is a fork of [t3code-wow](https://github.com/ryanrhughes/t3code-wow) by Ryan Hughes, which built the
strip, slot and bell link this runs on. [wow-ai](https://github.com/chelinho139/wow-ai) and
[wow-forever-codex](https://github.com/0xinuarashi/wow-forever-codex) first measured how the Forever client loads
files and plays sounds. The shared tracker, settings, report, error and log come from
[Forever Core](https://github.com/cjber/forever-core), which this addon requires.

## License

Kiln Forever is [MIT](LICENSE). Forever Core is GPL-3.0-or-later.
