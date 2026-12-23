if status is-interactive
    set -g fish_greeting # no welcome message
    type -q mise; and mise activate fish | source
    type -q fzf; and fzf --fish | source
end
