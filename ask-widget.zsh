# opencode-ask: press ? at an empty prompt (or when the buffer is just "?")
# to pop up a gum input box, ask opencode headlessly, print the answer, then
# restore the normal prompt.
#
# https://github.com/Diaa-Hassan/opencode-ask
_opencode_ask_widget() {
    if [[ -n "$BUFFER" && "$BUFFER" != "?" ]]; then
        zle self-insert
        return
    fi

    BUFFER=""
    zle reset-prompt

    local query
    query=$(gum input --header "✦ Ask opencode" --placeholder "Type your question…" --width 70 --prompt "❯ " < /dev/tty)

    if [[ -n "$query" ]]; then
        print
        opencode run --model "${OPENCODE_ASK_MODEL:-deepseek/deepseek-flash}" -- "$query" < /dev/tty
        print
    fi

    zle reset-prompt
}

zle -N _opencode_ask_widget
bindkey '?' _opencode_ask_widget
