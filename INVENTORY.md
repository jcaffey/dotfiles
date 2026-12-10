# Live setup inventory (captured 2026-12-10)

## Shell
- zsh + oh-my-zsh (`~/.oh-my-zsh`, upstream clone; `custom/` holds only stock examples)
- Theme: `robbyrussell`. Note: `starship init zsh` runs *before* oh-my-zsh is sourced,
  so the theme overwrites `$PROMPT` and starship is effectively inactive. No `starship.toml`.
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
