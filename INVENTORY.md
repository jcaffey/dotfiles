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
