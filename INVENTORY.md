# Live setup inventory (captured 2026-12-10)

## Shell
- zsh + oh-my-zsh (`~/.oh-my-zsh`, upstream clone; `custom/` holds only stock examples)
- Theme: none (`ZSH_THEME=""`). The prompt is starship, initialized *after* oh-my-zsh is
  sourced so nothing overrides it. Config: `~/.config/starship.toml`, stowed from the
  `starship/` package (starter config; values match starship's defaults).
- Plugins: `git`, `vi-mode` (vi keymap: `viins` is bound to `main`)
- Aliases (in `~/.zshrc`): `ll`, `lt`, `n`→nnn, `tf`→terraform. The repo's `zsh/.zsh_aliases/*` is not sourced by the live `.zshrc`.

## Fonts (~/Library/Fonts, brew cask `font-jetbrains-mono-nerd-font`)
- JetBrainsMono Nerd Font / Nerd Font Mono / Nerd Font Propo
- JetBrainsMonoNL Nerd Font / Nerd Font Mono / Nerd Font Propo
- WezTerm asks for `"JetBrains Mono"` + `"Symbols Nerd Font Mono"`, which resolve to
  WezTerm's *built-in* fonts, not the installed Nerd Font files.

## CLI tools in use that aren't in jcaffey/nix `home.nix`
- brew: awscli, cargo-binstall, cmake, direnv, exercism, gh, hashicorp/tap/terraform,
  jsdelivr/globalping/globalping, libpq, lld, meson, nasm, nnn, nvm, pdfly, rbenv,
  rust (brew formula; home.nix uses rustup), tectonic, typst
- brew casks: blackhole-2ch, session-manager-plugin, font-jetbrains-mono-nerd-font
- cargo: tree-sitter (CLI)
- other: Claude Code (`~/.local/bin/claude`), Docker Desktop (`~/.docker/bin`)

## Not present on this machine
- No global git config (`~/.gitconfig` / `~/.config/git/config`); `git/.gitconfig` in this repo isn't stowed
- No `~/.ssh/config`
- No `~/.vimrc` (`vim/` isn't stowed)

## Capture summary (2026-12-10)
"At capture" is the state before this branch; "Now" is after it. A *copy* is a plain file
that matches the repo today but can drift again, because it isn't a stow symlink.

| Item | Live location | At capture | Now | Notes |
|---|---|---|---|---|
| zshrc | `~/.zshrc` | drifted | copy, in sync | Captured; then switched to starship (theme off, init after oh-my-zsh) |
| zprofile | `~/.zprofile` | untracked | copy, in sync | Docker Desktop PATH, `brew shellenv`, `rbenv init` |
| zshenv | `~/.zshenv` | drifted | copy, in sync | Only sources `~/.cargo/env` |
| oh-my-zsh | `~/.oh-my-zsh` | untracked | untracked | Upstream clone; `custom/` has only stock examples |
| vi-mode | omz `vi-mode` plugin | in sync | in sync | Set in `.zshrc`; `main` keymap is `viins` |
| starship | `~/.config/starship.toml` | untracked (no file) | stowed symlink | Starter config matching defaults |
| nvim | `~/.config/nvim` | drifted | copy, in sync | NvChad layout (harpoon, oil, spectre, claudecode); replaced the old `nvim/` package |
| vim | none | not in use | not in use | `vim/` isn't stowed |
| tmux | `~/.tmux.conf`, `~/.tmux/` | symlink, uncommitted edits | stowed symlink | Committed: vi copy-mode, fish default-shell commented out |
| `~/bin` | `~/bin` | symlink, uncommitted edits | stowed symlink | Committed: `cheat` pipes to `glow` |
| wezterm | `~/.wezterm.lua` | drifted | copy, in sync | JetBrains Mono (built-in) + Symbols Nerd Font Mono, size 14, Catppuccin Mocha |
| git config | none | not in use | not in use | Repo's `git/.gitconfig` isn't stowed |
| ssh config | none | not in use | not in use | Keys and `known_hosts` only; nothing committed |

Secrets scrubbed: none found (`PASSWORD_STORE_DIR` is a path).

Follow-up: turn the copies into symlinks by moving the live files aside and running
`stow zsh wezterm nvim`.
