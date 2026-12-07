#!/bin/sh
# opencode-ask installer.
#
#   curl -fsSL https://raw.githubusercontent.com/Diaa-Hassan/opencode-ask/main/install.sh | sh
#
# or, from a local clone:
#
#   ./install.sh

set -e

REPO_RAW="https://raw.githubusercontent.com/Diaa-Hassan/opencode-ask/main"
TARGET_DIR="$HOME/.config/opencode-ask"
TARGET_FILE="$TARGET_DIR/ask-widget.zsh"
ZSHRC="$HOME/.zshrc"
HOOK_MARKER="# opencode-ask widget"

mkdir -p "$TARGET_DIR"

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if [ -f "$SCRIPT_DIR/ask-widget.zsh" ]; then
    cp "$SCRIPT_DIR/ask-widget.zsh" "$TARGET_FILE"
    echo "Copied local ask-widget.zsh -> $TARGET_FILE"
else
    curl -fsSL "$REPO_RAW/ask-widget.zsh" -o "$TARGET_FILE"
    echo "Downloaded ask-widget.zsh -> $TARGET_FILE"
fi

if ! command -v opencode >/dev/null 2>&1; then
    echo
    echo "NOTE: opencode CLI not found."
    echo "Install it from https://opencode.ai, then run 'opencode auth login' to connect a provider."
fi

if ! command -v gum >/dev/null 2>&1; then
    if command -v brew >/dev/null 2>&1; then
        echo "Installing gum via Homebrew..."
        brew install gum
    else
        echo
        echo "NOTE: gum not found and Homebrew isn't available."
        echo "Install it manually: https://github.com/charmbracelet/gum#installation"
    fi
fi

if [ -f "$ZSHRC" ] && grep -qF "$HOOK_MARKER" "$ZSHRC"; then
    echo "$ZSHRC already hooked up."
else
    {
        echo ""
        echo "$HOOK_MARKER"
        echo 'command -v opencode >/dev/null 2>&1 && command -v gum >/dev/null 2>&1 && source "$HOME/.config/opencode-ask/ask-widget.zsh"'
    } >> "$ZSHRC"
    echo "Added hook to $ZSHRC"
fi

echo
echo "Done. Open a new terminal tab (or run 'exec zsh') and press ? at an empty prompt."
echo "Make sure opencode has at least one provider connected (opencode auth login)."
echo "Optionally set OPENCODE_ASK_MODEL=\"provider/model\" in your .zshrc to change the default model."
