# dotfiles

My dotfiles, plus the tools I use, managed by [mise](https://mise.jdx.dev).

Everything is declared in [`.config/mise/config.toml`](.config/mise/config.toml):

- `[tools]`: command-line tools. They install into `$HOME`, so they don't need sudo. Exact versions and checksums are in `mise.lock`.
- `[dotfiles]`: symlinks from `$HOME` into this repo.
- `[bootstrap.packages]`: mac apps. These always install the latest version.

On Linux, use the system package manager for GUI apps such as chrome, terminal emulators, nvidia stuff etc.

## Prerequisites (manual)

- `git` and `curl`. Neovim also needs a C compiler, to build treesitter parsers (`xcode-select --install` or `build-essential`).
- On Linux desktops, [wezterm](https://wezfurlong.org/wezterm/) and [keyd](https://github.com/rvaiya/keyd), with the following in `/etc/keyd/default.conf`:

```
[ids]

*

[main]

# Maps capslock to escape when pressed and control when held.
capslock = overload(control, esc)
```

## Installation

```bash
curl -fsSL https://mise.run | sh
~/.local/bin/mise bootstrap --from https://github.com/Charl-AI/dotfiles.git --from-dir ~/dotfiles --config-dir .config/mise
```

This clones the repo to `~/dotfiles`, links `~/.config/mise` to it, then installs and links everything. Add `--dry-run` to preview (on a new machine, that only shows the clone). If `~/dotfiles` already exists, it is used as it is.

mise won't overwrite existing files, such as the `~/.profile` that many Linux distros create. Add `--force-dotfiles` to replace them; the old ones are kept in `~/.local/state/mise/dotfiles-backups`.

On remote servers, keep a session open and check that you can still log in from a second one.

mise is only used for global tools. [`miserc.toml`](.config/mise/miserc.toml) makes it ignore the mise configs of other projects, so that they can't change or break my tools. To use one anyway, run `env MISE_IGNORED_CONFIG_PATHS= mise run <task>`.

## Day to day

```bash
mise bootstrap --update   # pull the latest dotfiles, then install and link anything new
mise bootstrap status     # see what is missing or out of date
mise use -g <tool>        # add a tool
mise use -g conda:<name>  # same, for tools that are only on conda-forge (conda isn't needed)
mise upgrade              # upgrade tools and mise.lock (commit the result)
```

## Neovim

Plugins are managed by the built-in `vim.pack`, with exact versions in `nvim-pack-lock.json`. They install on first start. Language servers and formatters come from mise.

```vim
:packupdate                 " review updates, then :write to apply (commit the lockfile)
:packupdate ++lockfile      " match the lockfile, after pulling changes from another machine
```

To change language servers for one project, use `:lsp enable` and `:lsp disable`, or add a `.nvim.lua` to the project to make it permanent:

```lua
vim.lsp.enable("ty", false)
vim.lsp.enable("pyright") -- uv add --dev pyright, then uv run nvim
```

When nvim finds a new `.nvim.lua`, press `v` to view it, run `:trust`, then `:restart`.

The Julia language server needs installing separately:

```bash
julia --project=~/.julia/environments/nvim-lspconfig -e 'using Pkg; Pkg.add("LanguageServer")'
```

## MacOS

Apple laptops are great, but for a while I found MacOS frustrating. These are my current settings to alleviate the pain:

- Disable the default keymap for ctrl-space (input switching) in settings, as this clashes with my tmux prefix.

- [Alt-Tab](https://alt-tab-macos.netlify.app/) and [rectangle](https://rectangleapp.com/) are both pretty useful to improve window management on MacOS. In rectangle, I like to map cmd-{up,down,left,right} to snap windows a bit like the super key in gnome.

- [Shortcat](https://shortcat.app/) is nice for being mouseless. I tend to use cmd+/ as the trigger.

- [Scroll reverser](https://pilotmoon.com/scrollreverser/) is for using natural scrolling with the trackpad but reverse scrolling with a mouse. Why this is not possible without an external app is crazy to me.
