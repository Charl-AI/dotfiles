# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists. Use this file to set environment variables and add items to PATH.

export PIP_REQUIRE_VIRTUALENV=true # don't allow python to install without an active venv
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"
export FZF_DEFAULT_OPTS='--style=full --cycle --layout=reverse --border=none --height=~50% --preview-window=wrap --marker="*"'

# add homebrew-installed packages to PATH
# (Apple silicon, Linux, and Intel mac locations)
for brew_path in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew /usr/local/bin/brew; do
  if [ -x "$brew_path" ]; then
    eval "$("$brew_path" shellenv)"
    break
  fi
done
unset brew_path

# add Racket to PATH
if [ -d "/Applications/Racket v8.15/bin" ]; then
  export PATH="/Applications/Racket v8.15/bin:$PATH"
fi


# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ]; then
  export PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

# add mise-installed tools to PATH (fish then does the full mise activation)
if [ -d "$HOME/.local/share/mise/shims" ]; then
  export PATH="$HOME/.local/share/mise/shims:$PATH"
fi

# if running bash
if [ -n "$BASH_VERSION" ]; then
  # include .bashrc if it exists
  if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
  fi
fi

# only hand over to fish in an interactive terminal (not scripts or Claude Code)
# NB: check that fish really runs first, because a failed exec kills the login
# shell, which would lock us out of machines where fish is missing or broken
case $- in
  *i*)
    if [ -t 0 ] && [ -z "$CLAUDECODE" ] && fish --version >/dev/null 2>&1; then
      exec fish
    fi
    ;;
esac
