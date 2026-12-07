# opencode-ask

Press `?` at an empty zsh prompt to pop up a small input box and ask
[opencode](https://opencode.ai) a one-off question, headlessly, without
leaving your terminal.

- No separate server, no Docker, no extra API key — it reuses whatever
  provider you already have configured in your local `opencode` install.
- The input box is rendered by [`gum`](https://github.com/charmbracelet/gum).
- Typing `?` anywhere else (not at an empty prompt) still inserts a literal
  `?`, as normal.

## Requirements

- `zsh`
- [`opencode`](https://opencode.ai) CLI, with at least one provider connected
  (`opencode auth login`)
- [`gum`](https://github.com/charmbracelet/gum)

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/Diaa-Hassan/opencode-ask/main/install.sh | sh
```

Or from a local clone:

```sh
git clone https://github.com/Diaa-Hassan/opencode-ask.git
cd opencode-ask
./install.sh
```

The installer copies `ask-widget.zsh` to `~/.config/opencode-ask/`, installs
`gum` via Homebrew if it's missing and Homebrew is available, and appends a
hook to `~/.zshrc` that sources the widget.

Open a new terminal tab (or run `exec zsh`) afterwards.

## Usage

Press `?` at an empty prompt. Type your question in the box, press Enter to
submit (Esc cancels). The answer prints below, then you're back at a normal
prompt.

## Configuration

Set the model used, in your `.zshrc`, after the hook line:

```sh
export OPENCODE_ASK_MODEL="provider/model"   # default: deepseek/deepseek-flash
```

Run `opencode models` to see what's available given your connected
providers.

## Uninstall

```sh
rm -rf ~/.config/opencode-ask
# then remove the "# opencode-ask widget" block from ~/.zshrc
```
