# Touchbar Claude

**English** | [العربية](README.ar.md)

A little Claude guy on your MacBook Touch Bar that shows what Claude Code is doing!

## Requirements

- A MacBook with a Touch Bar
- Xcode or the Command Line Tools (`xcode-select --install`), to build the app
- `python3`, used by the installer
- Claude Code
- macOS 14 or later for **Listening**

## Install

```bash
git clone https://github.com/Ahmed-M0rsy/touchbar-claude.git
cd touchbar-claude
./install.sh --login
```

The installer builds the app, adds the Claude Code hooks to `~/.claude/settings.json` and starts it. With `--login` it also starts every time you log in. Leave the flag out if you don't want that, and start it yourself with `open "build/Touchbar Claude.app"`.

The app runs from the `build/` folder, so if you move the project, run the installer again.

## What it shows

These images are renders from the app's drawing code, not photos of a Touch Bar.

### Claude's status

| State | When | |
|---|---|---|
| Ready | A session is open and waiting for your prompt | ![Ready](screenshots/01-ready.png) |
| Tap to start Claude | No session is running (the mascot wanders until you tap) | ![Tap to start Claude](screenshots/02-tap-to-start.png) |
| Building | Claude is working | ![Building](screenshots/03-building.png) |
| Needs you | Claude is asking for permission | ![Needs you](screenshots/04-needs-you.png) |
| Done | Claude finished | ![Done](screenshots/05-done.png) |
| Listening | Claude is using the microphone | ![Listening](screenshots/18-listening.png) |

**Listening** covers dictation and voice mode. It only checks whether Claude is using the mic: it never records, so macOS asks for no permission. **Needs you** stays on screen even while the mic is on.

### Warnings

| State | When | |
|---|---|---|
| Tired | The session's context window is at least 80% full. Try `/compact`. | ![Tired](screenshots/06-tired.png) |
| Stressed | Your 5-hour or weekly usage limit is at least 80% used | ![Stressed](screenshots/07-stressed.png) |

Both come from Claude Code's status line, which sessions in a terminal run (the desktop app doesn't). If you already had your own status line, the installer leaves it alone and these warnings and the plan usage are not available.

### Little moments

| Moment | When | |
|---|---|---|
| Napping | Nothing has happened for 2 minutes. Wakes when Claude gets busy or you touch it. | ![Napping](screenshots/08-napping.png) |
| Petting | You pet the mascot | ![Petting](screenshots/09-petting.png) |
| Morning yawn | The first time the bar is idle each morning (6 to 11) | ![Morning yawn](screenshots/11-morning-yawn.png) |
| Stretch timer prompt | Claude has worked for an hour in total and is now idle | ![Stretch timer prompt](screenshots/12-stretch-timer-prompt.png) |
| Stretch timer countdown | You picked a time | ![Stretch timer countdown](screenshots/13-stretch-timer-countdown.png) |
| Stretch break | The timer ended | ![Stretch break](screenshots/10-stretch-break.png) |

For the stretch timer, tap **5m**, **10m** or **15m**. The countdown shows even while Claude works, and the mascot stretches every 30 seconds while the bar is idle. Tap **Skip**, or ignore the prompt for 20 seconds, and it asks again after another hour of work. To cancel a running timer, use the menu bar icon → **Cancel stretch timer**.

## Touch controls

- **Tap** the bar to jump back to your Claude session.
- **No session running?** Tap once to see **Tap to start Claude**, then tap again to open Terminal and start `claude` in your home folder.
- **Pet** the mascot by dragging a finger back and forth over it while it isn't busy.
- **Hold** the mascot to see the details view. Hold again to close it.
- **Closed the bar?** Tap the little mascot in the Control Strip to bring it back.

### Details view

Shows the model and effort, how much context is used, your 5-hour and weekly plan usage (or the tokens written or cost, when plan usage isn't available), and the project, branch and session length.

![Details](screenshots/14-details.png)

### Change model or effort

In the details view, tap **MODEL**, choose **Model** or **Effort**, then tap an option.

| Model | Effort | No session open |
|---|---|---|
| ![Model picker](screenshots/15-model-picker.png) | ![Effort picker](screenshots/16-effort-picker.png) | ![Next session](screenshots/17-next-session.png) |

- With a session running, the app types `/model` or `/effort` into its Terminal tab. This works in Terminal only, and only while Claude is idle. Claude Code also saves the choice as your default.
- With no session running, the choice applies to sessions you start from the bar.
- The first time, macOS asks whether Touchbar Claude may control Terminal. You can change this later in System Settings → Privacy & Security → Automation.

## Menu bar icon

- **Status:** what Claude is doing right now.
- **Show on Touch Bar** / **Hide from Touch Bar**
- **Keep on Touch Bar:** brings the bar back on every status change.
- **Pop up when status changes:** brings the bar back when Claude starts working, needs you, finishes or starts listening.
- **Cancel stretch timer:** shown only while a timer runs.
- **Preview animation:** plays a state without needing a session.
- **Quit Touchbar Claude**

## Updating

Touchbar Claude doesn't update itself. In the project folder:

```bash
git pull
```

```bash
./install.sh --login
```

Leave out `--login` if you don't want it to start at login. The same command rebuilds and restarts the app after you change the code.

## Uninstall

```bash
./install.sh --uninstall
```

This stops the app and removes its hooks, its status line, the login item and `~/.claude/claudebar`. The project folder stays.

## Credits and license

Made by [Janelle Tan](https://github.com/nokzon) as [nokzon/touchbar-claude](https://github.com/nokzon/touchbar-claude). This fork adds the features from [pull request #1](https://github.com/nokzon/touchbar-claude/pull/1) (starting a session from the bar, model and effort choices, warnings, little moments) and **Listening**.

Released under the [MIT License](LICENSE). If you share or build on this, please keep the copyright notice and link back here. The MIT License also applies to all earlier versions of this project.
