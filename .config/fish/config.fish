function fish_greeting
    echo Hi(set_color yellow) $USER(set_color normal)@(set_color yellow)$hostname(set_color normal),\
    have a nice day! The time is (set_color yellow; date +%T;set_color normal)
    echo TMUX status is:
    tmux ls
end

function fish_user_key_bindings
  fish_default_key_bindings
end

# (c)hancge (e)nvironment with conda
function ce
    conda activate (conda info --envs | fzf | awk '{print $1}')
end

# Use the first conda installation found in the following list
set -x CONDA_PATH /data/miniconda3/bin/conda /vol/biomedic3/cj1917/miniconda3/bin/conda $HOME/miniconda3/bin/conda

function conda
    echo "Lazy loading conda upon first invocation..."
    functions --erase conda
    for conda_path in $CONDA_PATH
        if test -f $conda_path
            echo "Using Conda installation found in $conda_path"
            eval $conda_path "shell.fish" "hook" | source
            conda $argv
            return
        end
    end
    echo "No conda installation found in $CONDA_PATH"
end

# tools installed by mise (see ~/.config/mise/config.toml)
if type -q mise
    if status is-interactive
        mise activate fish | source
    else
        mise activate fish --shims | source
    end
end

# to use GNU utils instead of BSD utils
if test -d "$HOMEBREW_PREFIX/opt/grep/libexec/gnubin"
    set --global --export PATH $HOMEBREW_PREFIX/opt/grep/libexec/gnubin $PATH
end

if type -q fzf
    fzf --fish | source
end
