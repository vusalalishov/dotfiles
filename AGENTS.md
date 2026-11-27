# AGENTS.md

Personal dotfiles for macOS (primary) and Linux. Configs for shells, editors, terminals,
Kubernetes tooling, and a Nix/devbox-based package environment. This is a **config repo**,
not an application — there is no build or test suite. "Correctness" means: valid config
syntax, symlinks that resolve, and no leaked secrets.

Repo lives at `~/projects/dotfiles`. The live shell (`~/.zshrc`) sources directly from
`$HOME/projects/dotfiles/...` — see Install model below.

## Layout
```
shell/            shell config, sourced by ~/.zshrc / ~/.bashrc
  zsh/common.sh   zsh options + fzf helper functions (fd, fh, grr, gct, gp…)
  bash/           .bashrc, .bash_profile
  sh/aliases.sh   shared aliases (kubectl k*, git g*, ls, grep)
  env/            env vars — common.sh (shared) + osx.sh / linux.sh (per-OS)
  starship.toml   starship prompt config
nvim/             Neovim (lazy.nvim). HAS ITS OWN nvim/CLAUDE.md — read it first.
vim/              legacy vim (Vundle/pathogen); bundle/ + pack/ are vendored plugins
zed/              Zed editor: keymap.json, settings.json, tasks.json
helix/            Helix: config.toml, languages.toml
kitty/            kitty terminal config
k9s/              k9s TUI: config.yaml, aliases.yaml, views.yaml, skins/
git/              .gitconfig, .gitignore_global
nix/              devbox.json (the real package manifest) + flox/ & gcloud/ flakes
brew/Brewfile     macOS-only Homebrew packages (node, claude-code, rtk, acli, yamllint)
devbox.json       root devbox: stylua + lua (for editing this repo's Lua)
install/          symlink installer scripts
.ideavimrc .vimrc top-level editor rc files
pudb/ yamllint/   misc tool configs
```

## Install model (symlinks)
`install/install_bash.sh` symlinks files into `$HOME` (and sources `helix.sh`, which links
Helix config into `~/.config/helix`). These scripts reference `$HOME/.dotfiles` — a
**separate** location from this repo (`~/.dotfiles` holds private/work-only aliases that are
NOT in this repo). `install/install_zsh.sh` is intentionally empty: zsh is wired up manually
by `~/.zshrc`, which sources shell files straight out of `~/projects/dotfiles` and then
sources `~/.dotfiles/aliases.sh` + `~/.dotfiles/work.sh` for private config.

When adding a new config, wire it up the same way its neighbors are (symlink via an install
script, or a `source` line / `~/.config` symlink) — don't assume a file is picked up just by
existing here.

## Packages (devbox is the source of truth)
- **`nix/devbox.json`** is the primary package manifest (installed as the devbox *global*
  profile; `~/.zshrc` runs `devbox global shellenv`). This is where CLIs, LSP servers, k8s
  tooling, go/dart/rust toolchains, etc. live. Comments (`//`) are allowed — it's JSONC.
- **`brew/Brewfile`** is macOS-only and supplements devbox (GUI casks, node, claude-code).
- **`devbox.json`** (root) is a tiny project shell just for hacking on this repo (stylua, lua).
- Two path-flakes feed devbox: `nix/gcloud` (gcloud SDK + GKE auth plugin) and `nix/flox`.

## Secrets & pre-commit
- `.pre-commit-config.yaml` runs `detect-secrets` (baseline `.secrets.baseline`), `gitleaks`,
  and end-of-file-fixer. **Never commit credentials, tokens, or keys.** If detect-secrets
  flags a new false positive, update the baseline deliberately — don't disable the hook.
- `git/.gitconfig` sets a GPG signing key; commits here are expected to be signed.

## Conventions
- Shell: POSIX-ish `sh` in `shell/sh` and `shell/env/common.sh` (sourced by both bash & zsh);
  zsh-specific code stays in `shell/zsh/`, bash-specific in `shell/bash/`. Guard optional
  tools with the `_has <cmd>` helper (defined in `shell/sh/aliases.sh`).
- Per-OS env goes in `shell/env/osx.sh` vs `linux.sh`; shared env in `common.sh`.
- Lua is formatted with **stylua** (4-space indent). See `nvim/CLAUDE.md` for editor-side
  formatting/indent rules.
- Keep OS-specific logic behind an OS check rather than branching files where avoidable.

## Don't
- Don't edit vendored plugin code under `nvim/lazy/`, `vim/bundle/`, or `vim/pack/`.
- Don't hardcode `/Users/vusal.alishov` in new configs — prefer `$HOME` / XDG vars.
  (One such absolute path exists in `nix/devbox.json` for the local flox path-flake; that one
  is unavoidable for devbox's path resolution.)
- Don't put private/work-specific config here — that belongs in `~/.dotfiles` (not this repo).
