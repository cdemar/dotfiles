# dotfiles

My Mac terminal setup: **zsh**, **WezTerm**, and **Neovim**, with **Claude Code** in the pane next to the editor and **Obsidian** notes reachable from any project. Every config file is small enough to read top to bottom, and every line is there for a reason.

```
┌──────────────────────────────┬─────────────────────┐
│ Neovim                       │ Claude Code         │
│ (fuzzy find, LSP, git signs) │ (linked to Neovim)  │
│                              │                     │
└──────────────────────────────┴─────────────────────┘
          one WezTerm window · Cmd+Shift+d
```

## What's inside

| Folder or file | What it holds | Linked to |
|---|---|---|
| `zsh/` | `.zshrc` and Powerlevel10k prompt settings | `~/.zshrc`, `~/.p10k.zsh` |
| `wezterm/` | Terminal appearance, pane keys, workspaces | `~/.config/wezterm/` |
| `nvim/` | Neovim config: 16 plugins, no file tree | `~/.config/nvim/` |
| `ssh/` | SSH config that uses the 1Password SSH agent | `~/.ssh/config` |
| `Brewfile` | Essentials: everything these configs need | Installed by `make install` |
| `Brewfile.apps` | Personal apps | Installed by `make install-all` or `make apps` |
| `Makefile` | Shortcuts for install, link, update, status | Not linked |

Each folder is a [GNU Stow](https://www.gnu.org/software/stow/) package. Inside it, paths mirror the home folder, and Stow creates symlinks so the real files stay in this repo.

## Install on a new Mac

**Before cloning:** install [Homebrew](https://brew.sh), sign in to 1Password and turn on its SSH agent (Settings → Developer), and set your git name and email.

```bash
git clone git@github.com:cdemar/dotfiles.git ~/dotfiles
cd ~/dotfiles
# Stow won't overwrite existing files. Move any that exist out of the way:
mkdir -p ~/dotfiles-backup
for f in ~/.zshrc ~/.p10k.zsh ~/.ssh/config ~/.config/wezterm/wezterm.lua; do
  [ -e "$f" ] && [ ! -L "$f" ] && mv "$f" ~/dotfiles-backup/
done
make install-all               # or: make install   for essentials only
```

Then open WezTerm and run `nvim`. The first launch installs plugins, syntax parsers, and language servers; let it finish, then restart Neovim.

### Work laptop

Add this to `~/.zshenv`, which is not in the repo:

```bash
export NVIM_PROFILE=work
```

and install with `make install` instead of `make install-all`. The work profile swaps the personal web-development tooling for test-automation tooling (Python, TypeScript/React, YAML, Bash, SQL). See [Neovim profiles](#neovim-profiles).

## Make targets

| Command | Does |
|---|---|
| `make install` | Install `Brewfile`, then link every package |
| `make install-all` | Install `Brewfile` and `Brewfile.apps`, then link |
| `make apps` | Install `Brewfile.apps` only |
| `make link` / `make unlink` | Create / remove the symlinks (repo files are untouched) |
| `make sync` | `git pull`, then re-link |
| `make update` | Upgrade Homebrew software (Neovim plugins are updated by hand with `:Lazy sync`) |
| `make status` | Show outdated Homebrew software without changing anything |

## Shell

- **Prompt:** Powerlevel10k with instant prompt.
- **History:** 10,000 commands, shared across panes, no duplicates. `Ctrl-R` searches it with fzf.
- **Navigation:** `z part-of-name` jumps to a folder (zoxide). `Ctrl-T` fuzzy-finds files.
- **Node:** fnm switches Node versions per project.
- **Aliases:** `v` for `nvim`, `ls` for `eza`, `reload` to re-read `.zshrc`.
- **Secrets on demand:** `awsenv` loads AWS keys from 1Password into the current pane only. Nothing secret is stored in this repo or read at shell startup.

## WezTerm

Theme: Everforest Dark Hard, slightly transparent with blur. Inactive panes are dimmed so focus is always obvious.

| Keys | Action |
|---|---|
| `Cmd+Shift+d` | Neovim on the left, Claude Code on the right, in the current folder |
| `Cmd+Shift+n` | Switch to the notes workspace (`~/vault`) |
| `Cmd+Shift+s` | Pick a workspace |
| `Alt+s` / `Alt+v` | Split side by side / stacked |
| `Alt+z` | Zoom the current pane |
| `Cmd+h/j/k/l` | Move between panes |
| `Cmd+Shift+h/j/k/l` | Resize the current pane |
| `Cmd+t`, `Cmd+[`, `Cmd+]` | New tab, previous tab, next tab |
| `Cmd+w` | Close the current pane |

## Neovim

Requires Neovim 0.11.3 or newer. Theme: Tokyonight "night", recolored to a deep navy.

```
nvim/.config/nvim/
├── init.lua
├── after/ftplugin/markdown.lua
└── lua/cdemar/
    ├── core/          options, keymaps, autocmds (work with no plugins)
    ├── profile.lua    the only file that differs by machine
    ├── lazy.lua       plugin manager bootstrap
    └── plugins/       one file per ability
```

### Plugins

| Plugin | Job |
|---|---|
| lazy.nvim | Plugin manager; versions pinned in `lazy-lock.json` |
| tokyonight.nvim | Colors |
| snacks.nvim | Fuzzy finder, indent guides, notifications, lazygit popup. Replaces the file tree. |
| alpha-nvim | Start screen whose menu shows the real keymaps |
| nvim-treesitter | Syntax parsers |
| nvim-ts-autotag | Auto-close and rename HTML/JSX tags |
| mason.nvim + nvim-lspconfig | Install and configure language servers |
| blink.cmp | Completion |
| conform.nvim | Format on save (Prettier, Stylua, Ruff, shfmt) |
| gitsigns.nvim | Git changes in the gutter, stage or undo one change at a time |
| mini.nvim | Statusline, auto-pairs, surround, icons |
| which-key.nvim | Press `Space` and wait to see every keymap |
| todo-comments.nvim | Highlight and find `TODO`, `FIXME`, and similar |
| claudecode.nvim | Link to Claude Code: send selections, review its edits as diffs |
| obsidian.nvim | Obsidian notes from any project (loads only if `~/vault` exists) |

### Key maps

Leader is `Space`.

| Keys | Action |
|---|---|
| `<leader><space>` | Find anything |
| `<leader>ff` / `fr` / `fb` | Find files / recent / open buffers |
| `<leader>fs` / `fc` | Search project text / word under cursor |
| `<leader>ft` | Find TODO comments |
| `gd` / `gR` / `K` | Definition / references / hover docs |
| `grn` / `gra` | Rename symbol / code action |
| `]h` `[h`, `<leader>hp` / `hs` / `hr` | Next or previous change; preview / stage / undo it |
| `<leader>gg` | Lazygit |
| `<leader>as` (visual) / `<leader>ab` | Send selection / current file to Claude |
| `<leader>aa` / `<leader>ad` | Accept / reject Claude's proposed change |
| `<leader>of` / `os` / `on` | Find note / search notes / new note |

### Neovim profiles

`lua/cdemar/profile.lua` picks the language servers, parsers, and formatters for each machine, based on the `NVIM_PROFILE` environment variable (default `personal`).

| | `personal` | `work` |
|---|---|---|
| Focus | Websites: TypeScript, React, Tailwind, Python | Test automation on a TypeScript/React and Python/FastAPI/Postgres stack |
| Language servers | TypeScript, ESLint, Tailwind, HTML, CSS, JSON, Python, Lua | TypeScript, ESLint, Python, YAML, JSON, Bash, Lua |

To add a language, add its parser to `parsers` and a `server = "mason-package"` line to `servers`, then restart Neovim.

## Updating

| Task | Command |
|---|---|
| See what's outdated | `make status`, and `:Lazy check` in Neovim |
| Update Homebrew software | `make update` |
| Update Neovim plugins | `:Lazy sync`, use it for a day, then commit `lazy-lock.json` |
| Roll back a bad plugin update | `git checkout nvim/.config/nvim/lazy-lock.json`, then `:Lazy restore` |
| Diagnose Neovim | `:checkhealth` |

## Security

- No secrets live in this repo. AWS keys load on demand from 1Password; SSH keys stay in 1Password's agent.
- `ssh/.ssh/config` only points SSH at that agent, so it is safe to publish.
- `.gitignore` blocks SSH private keys, `known_hosts`, and `~/.ssh/config.local` (for any private `Host` entries) even if copied in by accident.
